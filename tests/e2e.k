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
    print("E2E OK");
}
