import std;
import async_latch from "..";

fn main() {
    var l = async_latch::Latch { remaining: 2, open: false };
    var rel = false;
    // 01: count down 2 -> 1 -> 0 releases exactly on final arrival
    assert(async_latch::count_down(l, rel) == 0 && !rel && !l.open && l.remaining == 1);
    assert(async_latch::count_down(l, rel) == 0 && rel && l.open && l.remaining == 0);
    assert(async_latch::is_consistent(l));

    // 02: extra count_down after release rejected without underflow
    let rc_ex = async_latch::count_down(l, rel);
    assert(rc_ex == 1 && !rel && l.remaining == 0 && async_latch::latch_diagnostic(rc_ex) == "latch already released");

    // 03: single-party latch opens immediately on first count_down
    var l1 = async_latch::Latch { remaining: 1, open: false };
    assert(async_latch::count_down(l1, rel) == 0 && rel && l1.open);

    // 04: new_latch, count_down_by, is_open, remaining_count, reset
    var l2 = async_latch::new_latch(5);
    assert(!async_latch::is_open(l2) && async_latch::remaining_count(l2) == 5 && async_latch::is_consistent(l2));
    assert(async_latch::count_down_by(l2, 2, rel) == 0 && !rel && async_latch::remaining_count(l2) == 3);
    assert(async_latch::count_down_by(l2, 3, rel) == 0 && rel && async_latch::is_open(l2) && async_latch::remaining_count(l2) == 0);
    async_latch::reset(l2, 2);
    assert(!async_latch::is_open(l2) && async_latch::remaining_count(l2) == 2 && async_latch::is_consistent(l2));
    print("E2E OK");
}
