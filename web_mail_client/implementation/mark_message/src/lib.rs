//! `web_mail_client::DBCS_MARK_MESSAGE`: generated from the rules of web_mail_client. Nobody edits it.
//!
//! It reaches the mail server only through `pgc.mutate_external`, the platform's door.

#[link(wasm_import_module = "pgc")]
unsafe extern "C" {
    /// The platform's door to the outside system.
    fn mutate_external(at: u32, len: u32) -> u32;
}

/// What the workflow asks the outside system.
const ASKS: &str = "mark";

/// Each answer of the door, and the outcome it ends with.
const ENDS: [(&str, &str); 4] = [("mutated", "message_marked"), ("unchanged", "no_change"), ("not_mutated", "not_marked"), ("unknown", "outcome_unknown")];

#[unsafe(no_mangle)]
pub extern "C" fn alloc(len: u32) -> u32 {
    let mut buf = Vec::<u8>::with_capacity(len as usize);
    let ptr = buf.as_mut_ptr();
    std::mem::forget(buf);
    ptr as u32
}

fn ends(answer: &str) -> &'static str {
    ENDS.iter().find(|(a, _)| *a == answer).map(|(_, o)| *o).unwrap_or_else(|| panic!("the door answered `{answer}`, and no rule says what it means"))
}

#[unsafe(no_mangle)]
pub extern "C" fn run(ptr: u32, len: u32) -> u64 {
    let request = unsafe { std::slice::from_raw_parts(ptr as *const u8, len as usize) };
    let request = std::str::from_utf8(request).expect("the request is UTF-8");
    assert!(request.starts_with('{') && request.ends_with('}'), "the request is one JSON object");
    // "asks" sorts before "request", so the query stays canonical
    let query = format!(r#"{{"asks":"{ASKS}","request":{request}}}"#);
    let reply = {
        let status = unsafe { mutate_external(query.as_ptr() as u32, query.len() as u32) };
        let word = ["mutated", "not_mutated", "unknown", "unchanged"].get(status as usize).expect("the door gives a known status");
        format!(r#"{{"outcome":"{}","outputs":{{}}}}"#, ends(word)).into_bytes()
    };
    let (at, n) = (reply.as_ptr() as u64, reply.len() as u64);
    std::mem::forget(reply);
    (at << 32) | n
}
