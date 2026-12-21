import std;
import async_latch from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    for init_n in 0..5 {
        for calls in 1..5 {
            var l = async_latch::Latch { remaining: init_n, open: init_n == 0 };
            var rel_times: i64 = 0;
            var last_rc:   i64 = 0;
            for c in calls {
                var rel = false;
                last_rc = async_latch::count_down(l, rel);
                if rel { rel_times += 1; }
            }
            let want_last_ok = calls <= init_n;
            var ok = async_latch::is_consistent(l) && l.remaining >= 0;
            if init_n > 0 && calls >= init_n && rel_times != 1 { ok = false; }
            if (init_n == 0 || calls < init_n) && rel_times != 0 { ok = false; }
            law(k, want_last_ok, last_rc == 0, ok);
            k += 1;
        }
    }
    var lx = async_latch::new_latch(3);
    var relx = false;
    let ex_ok = !async_latch::is_open(lx) && async_latch::remaining_count(lx) == 3
        && async_latch::count_down_by(lx, 3, relx) == 0 && relx && async_latch::is_open(lx)
        && async_latch::is_consistent(lx);
    async_latch::reset(lx, 1);
    law(k, true, ex_ok, ex_ok && !async_latch::is_open(lx) && async_latch::remaining_count(lx) == 1);
}
