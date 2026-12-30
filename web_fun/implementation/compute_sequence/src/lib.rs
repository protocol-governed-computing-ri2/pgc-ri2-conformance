//! `web_fun::DBCS_COMPUTE_SEQUENCE`: generated from the rules of web_fun. Nobody edits it.
//!
//! It reaches the result log only through `pgc.mutate_external`, the platform's door, and gives the result back with a note where the rules have one.

#[link(wasm_import_module = "pgc")]
unsafe extern "C" {
    /// The platform's door to the outside system.
    fn mutate_external(at: u32, len: u32) -> u32;
}

/// Each answer of the door, the outcome it ends with, and what the caller also reads then.
const ENDS: [(&str, &str, &str); 4] = [("mutated", "saved", ""), ("unchanged", "saved", ""), ("not_mutated", "not_saved", "Result not saved."), ("unknown", "nobody_can_tell", "We can't tell whether the result was saved.")];

#[unsafe(no_mangle)]
pub extern "C" fn alloc(len: u32) -> u32 {
    let mut buf = Vec::<u8>::with_capacity(len as usize);
    let ptr = buf.as_mut_ptr();
    std::mem::forget(buf);
    ptr as u32
}

fn request<'a>(ptr: u32, len: u32) -> &'a str {
    let bytes = unsafe { std::slice::from_raw_parts(ptr as *const u8, len as usize) };
    std::str::from_utf8(bytes).expect("the request is UTF-8")
}

fn give(reply: String) -> u64 {
    let (at, n) = (reply.as_ptr() as u64, reply.len() as u64);
    std::mem::forget(reply);
    (at << 32) | n
}

#[unsafe(no_mangle)]
pub extern "C" fn run(ptr: u32, len: u32) -> u64 {
    let result = request(ptr, len);
    let status = unsafe { mutate_external(ptr, len) };
    let word = ["mutated", "not_mutated", "unknown", "unchanged"].get(status as usize).expect("the door gives a known status");
    let (_, outcome, note) = ENDS.iter().find(|(a, _, _)| a == word).expect("the rules say what each answer means");
    // the outputs stand in the order of their names
    let outputs = if note.is_empty() { result.to_string() } else { result.replacen(r#""sequence":"#, &format!(r#""note":"{note}","sequence":"#), 1) };
    give(format!(r#"{{"outcome":"{outcome}","outputs":{outputs}}}"#))
}
