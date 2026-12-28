//! The platform supplies the intent key, receipt and local result log.
//! The egress reads only the last step's declared outputs, so return the
//! four result fields even when the file refused the write.
#[link(wasm_import_module = "pgc")]
unsafe extern "C" {
    fn mutate_external(ptr: u32, len: u32) -> u32;
}

#[unsafe(no_mangle)]
pub extern "C" fn alloc(len: u32) -> u32 {
    let buf = vec![0u8; len as usize].into_boxed_slice();
    Box::into_raw(buf) as *mut u8 as u32
}

/// # Safety
/// The host passes canonical JSON in a live buffer returned by alloc.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn run(ptr: u32, len: u32) -> u64 {
    // 0 written, 3 already there, 2 nobody can say, and 1 refused
    let answer = unsafe { mutate_external(ptr, len) };
    let input = unsafe { std::slice::from_raw_parts(ptr as *const u8, len as usize) };
    let entry = std::str::from_utf8(input).unwrap();
    let (outcome, fields) = if matches!(answer, 0 | 3) {
        ("appended", entry.to_owned())
    } else {
        let (outcome, note) = if answer == 2 {
            ("append_unknown", "We can't tell whether the result was saved.")
        } else {
            ("not_appended", "Result not saved.")
        };
        // Canonical key order places save_note between largest_value and sequence.
        let note = format!(r#","save_note":"{note}","sequence":"#);
        (outcome, entry.replacen(r#","sequence":"#, &note, 1))
    };
    let bytes = format!(r#"{{"outcome":"{outcome}","outputs":{fields}}}"#)
        .into_bytes()
        .into_boxed_slice();
    let len = bytes.len() as u64;
    ((Box::into_raw(bytes) as *mut u8 as u64) << 32) | len
}
