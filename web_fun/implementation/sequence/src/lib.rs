//! `web_fun::DBCT_SEQUENCE`: generated from the rules of web_fun. Nobody edits this file. `work.rs` holds the work, which somebody wrote.
//!
//! The sequence is worked out from the start and the step budget.
//! It gives the start, the sequence and the largest value.
//! It ends in one of these ways: it reaches 1, a number comes twice, the step budget runs out, a number is too large.
//! The machine cannot read how, and the cases judge it: it begins with the start. An even number is followed by half of it, and an odd number by 3 times it plus 1. Each number after the start takes one step. Before a number joins, it looks for its endings in this order. A number above 9007199254740991 is too large, and never joins. A sequence that stays empty has no start and no largest value.

mod work;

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

/// How the work ended.
#[derive(Clone, Copy)]
pub enum Ending {
    /// it reaches 1
    ItReaches1,
    /// a number comes twice
    ANumberComesTwice,
    /// the step budget runs out
    TheStepBudgetRunsOut,
    /// a number is too large
    ANumberIsTooLarge,
}

/// What the work gives.
pub struct Gives {
    pub start: Option<u128>,
    pub sequence: Vec<u128>,
    pub largest_value: Option<u128>,
}

/// A number as the platform takes it. It carries none above 9007199254740991.
fn number(n: u128) -> String {
    assert!(n <= 9007199254740991, "the platform carries no number above 9007199254740991");
    n.to_string()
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
    let (ending, gives) = work::work(whole(&start), whole(&step_budget));
    // the outputs of each ending, in the order of their names
    let (end, shown): (&str, &[&str]) = match ending {
        Ending::ItReaches1 => ("it_reaches_1", &["largest_value", "sequence", "start", "step_budget"]),
        Ending::ANumberComesTwice => ("a_number_comes_twice", &["largest_value", "sequence", "start", "step_budget"]),
        Ending::TheStepBudgetRunsOut => ("the_step_budget_runs_out", &["largest_value", "note", "sequence", "start", "step_budget"]),
        Ending::ANumberIsTooLarge => ("a_number_is_too_large", &["largest_value", "sequence", "start", "step_budget"]),
    };
    let value = |name: &str| match name {
        "start" => gives.start.map(number),
        "step_budget" => Some(format!(r#""{step_budget}""#)),
        "sequence" => Some(format!("[{}]", gives.sequence.iter().map(|n| number(*n)).collect::<Vec<_>>().join(","))),
        "largest_value" => gives.largest_value.map(number),
        "note" => match ending {
            Ending::TheStepBudgetRunsOut => Some(format!(r#""The step budget of {step_budget} was reached.""#)),
            _ => None,
        },
        _ => None,
    };
    let outputs: Vec<String> = shown.iter().filter_map(|n| value(n).map(|v| format!(r#""{n}":{v}"#))).collect();
    give(format!(r#"{{"outcome":"{end}","outputs":{{{}}}}}"#, outputs.join(",")))
}
