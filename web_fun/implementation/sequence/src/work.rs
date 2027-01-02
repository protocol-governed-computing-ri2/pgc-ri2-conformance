//! The Collatz sequence of a start, within a step budget. Somebody wrote this file, and nothing generates it.
//! The definition of the sequence says what it must do, and the test cases judge it.

use crate::{Ending, Gives};
use std::collections::BTreeSet;

/// A number above this one is too large.
const LARGEST: u128 = 9007199254740991;

/// The number after `n`.
fn after(n: u128) -> u128 {
    if n.is_multiple_of(2) { n / 2 } else { n.saturating_mul(3).saturating_add(1) }
}

pub fn work(start: u128, step_budget: u128) -> (Ending, Gives) {
    let (mut numbers, mut seen, mut twice, mut next) = (Vec::new(), BTreeSet::new(), false, start);
    let ending = loop {
        // in the order of the definition
        if numbers.last() == Some(&1) {
            break Ending::ItReaches1;
        }
        if twice {
            break Ending::ANumberComesTwice;
        }
        if numbers.len() as u128 == step_budget.saturating_add(1) {
            break Ending::TheStepBudgetRunsOut;
        }
        if next > LARGEST {
            break Ending::ANumberIsTooLarge;
        }
        twice = !seen.insert(next);
        numbers.push(next);
        next = after(next);
    };
    (ending, Gives { start: numbers.first().copied(), largest_value: numbers.iter().max().copied(), sequence: numbers })
}
