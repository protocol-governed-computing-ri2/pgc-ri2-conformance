//! `web_fun::DBCT_SEQUENCE`: generated from the rules of web_fun. Nobody edits it.
//!
//! A Collatz step turns an even number into half of it and an odd number into 3 times it plus 1.
//! A sequence begins with the start, and each Collatz step adds the next number.
//! It ends at the first of these: it reaches 1, a number comes twice, the step budget runs out, a number is too large.

use std::collections::BTreeSet;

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

/// The number after `n`.
fn after(n: u128) -> u128 {
    if n.is_multiple_of(2) { n / 2 } else { n.saturating_mul(3).saturating_add(1) }
}

/// How the sequence ends, and its numbers.
fn grow(first: u128, budget: u128) -> (&'static str, Vec<u128>) {
    let (mut numbers, mut seen, mut twice, mut next) = (Vec::new(), BTreeSet::new(), false, first);
    loop {
        // in the order of the rule
        if numbers.last() == Some(&1) {
            return ("it_reaches_1", numbers);
        }
        if twice {
            return ("a_number_comes_twice", numbers);
        }
        if numbers.len() as u128 == budget.saturating_add(1) {
            return ("the_step_budget_runs_out", numbers);
        }
        if next > 9007199254740991 {
            return ("a_number_is_too_large", numbers);
        }
        twice = !seen.insert(next);
        numbers.push(next);
        next = after(next);
    }
}

/// What the caller gave, without the spaces around it. An entry that they left out takes its default.
fn entry(request: &str, name: &str, default: &str) -> String {
    let key = format!("\"{name}\":\"");
    let given = request.split_once(&key).map_or("", |(_, rest)| rest.split_once('"').expect("the entry closes").0).trim();
    if given.is_empty() { default.into() } else { given.into() }
}

#[unsafe(no_mangle)]
pub extern "C" fn run(ptr: u32, len: u32) -> u64 {
    // a check of the domain lets only whole numbers through, so no entry holds a quote or an escape
    let request = request(ptr, len);
    let start = entry(request, "start", "");
    let step_budget = entry(request, "step_budget", "1000");
    let whole = |text: &str| text.parse::<u128>().unwrap_or(u128::MAX);
    let (end, numbers) = grow(whole(&start), whole(&step_budget));
    let list = numbers.iter().map(u128::to_string).collect::<Vec<_>>().join(",");
    // the outputs of each ending, in the order of their names. An empty sequence has no first and no largest number
    let shown: &[&str] = match end {
        "it_reaches_1" => &["largest_value", "sequence", "start", "step_budget"],
        "a_number_comes_twice" => &["largest_value", "sequence", "start", "step_budget"],
        "the_step_budget_runs_out" => &["largest_value", "note", "sequence", "start", "step_budget"],
        "a_number_is_too_large" => &["largest_value", "sequence", "start", "step_budget"],
        _ => &[],
    };
    let value = |name: &str| match name {
        "sequence" => Some(format!("[{list}]")),
        "start" => numbers.first().map(u128::to_string),
        "largest_value" => numbers.iter().max().map(u128::to_string),
        "step_budget" => Some(format!(r#""{step_budget}""#)),
        "note" => match end {
            "the_step_budget_runs_out" => Some(format!(r#""The step budget of {step_budget} was reached.""#)),
            _ => None,
        },
        _ => None,
    };
    let outputs: Vec<String> = shown.iter().filter_map(|n| value(n).map(|v| format!(r#""{n}":{v}"#))).collect();
    give(format!(r#"{{"outcome":"{end}","outputs":{{{}}}}}"#, outputs.join(",")))
}
