namespace async_latch;
import std;
import .internal.async_latch_core;

struct Latch {
    remaining: i64  = 1,
    open:      bool = false,
}

inline fn latch_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "latch already released";
}

inline fn count_down(l: Latch&, released_now: bool&) -> i64 {
    released_now = false;
    if l.remaining <= 0 { return 1; }
    l.remaining -= 1;
    if l.remaining == 0 {
        l.open = true;
        released_now = true;
    }
    return 0;
}

inline fn is_consistent(l: Latch&) -> bool {
    return async_latch_core::latch_consistent(l.remaining, l.open);
}
