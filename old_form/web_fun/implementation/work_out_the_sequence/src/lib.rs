//! CR_0.1 section 4. The host instantiates a fresh module per request.
use std::collections::BTreeSet;

const LIMIT: u64 = 9_007_199_254_740_991;
const TOO_LARGE: &str = "number_too_large";

fn compute(start: u64, budget: u64, planted: bool) -> (&'static str, Vec<u64>) {
    let mut numbers = Vec::new();
    let mut seen = BTreeSet::new();
    let mut current = start;
    let end = loop {
        if current > LIMIT {
            break TOO_LARGE;
        }
        numbers.push(current);
        if current == 1 {
            break "reaches_1";
        }
        if !seen.insert(current) {
            break "loop_detected";
        }
        if numbers.len() as u64 > budget {
            break "step_budget_runs_out";
        }
        // Even the largest candidate (3 * LIMIT + 1) fits in u64.
        current = if planted {
            start
        } else if current.is_multiple_of(2) {
            current / 2
        } else {
            current * 3 + 1
        };
    };
    (end, numbers)
}

fn reply(request: &str) -> String {
    // RI-2 sends canonical JSON after the two entry checks. Neither field can
    // contain an escape, a quote or a separator.
    let fields = request
        .strip_prefix(r#"{"start":""#)
        .unwrap()
        .strip_suffix(r#""}"#)
        .unwrap();
    let (start, budget) = fields.split_once(r#"","step_budget":""#).unwrap();
    let start = start.trim_matches(' ').parse().unwrap_or(LIMIT + 1);
    let budget = match budget.trim_matches(' ') {
        "" => "1000",
        digits => digits,
    };
    assert!(budget.bytes().all(|b| b.is_ascii_digit()));
    // Keep the exact decimal budget. Beyond u64 every possible distinct
    // sequence value would already have been visited before exhausting it.
    let (outcome, seq) = compute(
        start,
        budget.parse().unwrap_or(u64::MAX),
        cfg!(feature = "planted_loop"),
    );
    let start = seq.first().copied().unwrap_or(0);
    let peak = seq.iter().max().copied().unwrap_or(0);
    let values = seq.iter().map(u64::to_string).collect::<Vec<_>>().join(",");
    format!(
        r#"{{"outcome":"{outcome}","outputs":{{"largest_value":{peak},"sequence":[{values}],"start":{start},"step_budget":"{budget}"}}}}"#
    )
}

#[unsafe(no_mangle)]
pub extern "C" fn alloc(len: u32) -> u32 {
    let buf = vec![0u8; len as usize].into_boxed_slice();
    Box::into_raw(buf) as *mut u8 as u32
}

/// # Safety
/// The host passes a live input buffer returned by alloc with the same length.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn run(ptr: u32, len: u32) -> u64 {
    let input = unsafe { std::slice::from_raw_parts(ptr as *const u8, len as usize) };
    let bytes = reply(std::str::from_utf8(input).unwrap())
        .into_bytes()
        .into_boxed_slice();
    let len = bytes.len() as u64;
    ((Box::into_raw(bytes) as *mut u8 as u64) << 32) | len
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn stopping_order() {
        assert_eq!(compute(1, 1, false), ("reaches_1", vec![1]));
        assert_eq!(compute(2, 1, false), ("reaches_1", vec![2, 1]));
        assert_eq!(compute(7, 1, true), ("loop_detected", vec![7, 7]));
        assert_eq!(compute(LIMIT, 1, false), (TOO_LARGE, vec![LIMIT]));
        assert_eq!(compute(LIMIT + 1, 1, false), (TOO_LARGE, vec![]));
    }

    #[test]
    fn truncated_and_full() {
        let (outcome, v) = compute(27, 50, false);
        assert_eq!(outcome, "step_budget_runs_out");
        assert_eq!((v.len(), v[50], v[38]), (51, 566, 1780));
        let (_, v) = compute(27, 1000, false);
        assert_eq!((v.len(), v[111], v[77]), (112, 1, 9232));
    }

    #[test]
    fn unlimited_decimal_budget_and_oversized_start() {
        let result = reply(r#"{"start":" 1 ","step_budget":"100000000000000000000"}"#);
        assert!(result.contains(r#""step_budget":"100000000000000000000""#));
        assert!(
            reply(r#"{"start":"100000000000000000000","step_budget":""}"#)
                .contains(r#""sequence":[]"#)
        );
    }
}
