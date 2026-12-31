//! `web_mail_client::DBCS_OPEN_MESSAGE`: generated from the rules of web_mail_client. Nobody edits it.
//!
//! It reaches the mail server only through `pgc.observe_external`, the platform's door.

#[link(wasm_import_module = "pgc")]
unsafe extern "C" {
    /// The platform's door to the outside system.
    fn observe_external(at: u32, len: u32) -> u64;
}

/// What the workflow asks the outside system.
const ASKS: &str = "open";

/// Each answer of the door, and the outcome it ends with.
const ENDS: [(&str, &str); 5] = [("answered", "message_opened"), ("not_found", "no_such_message"), ("credentials_rejected", "password_refused"), ("unreachable", "no_answer"), ("timed_out", "no_answer")];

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
        let packed = unsafe { observe_external(query.as_ptr() as u32, query.len() as u32) };
        let answer = unsafe { std::slice::from_raw_parts((packed >> 32) as *const u8, (packed & 0xffff_ffff) as usize) };
        let answer = std::str::from_utf8(answer).expect("the answer is UTF-8");
        let rest = answer.strip_prefix(r#"{"outcome":""#).expect("the answer names its outcome first");
        let (word, rest) = rest.split_once('"').expect("the outcome closes");
        let outputs = rest.strip_prefix(r#","outputs":"#).and_then(|o| o.strip_suffix('}')).expect("the answer carries its outputs");
        let outputs = if word == "answered" { outputs } else { "{}" };
        format!(r#"{{"outcome":"{}","outputs":{outputs}}}"#, ends(word)).into_bytes()
    };
    let (at, n) = (reply.as_ptr() as u64, reply.len() as u64);
    std::mem::forget(reply);
    (at << 32) | n
}
