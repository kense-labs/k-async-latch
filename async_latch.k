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

inline fn new_latch(count: i64) -> Latch {
    if count <= 0 { return Latch { remaining: 0, open: true }; }
    return Latch { remaining: count, open: false };
}

inline fn count_down_by(l: Latch&, n: i64, released_now: bool&) -> i64 {
    released_now = false;
    if n <= 0 || l.remaining <= 0 { return 1; }
    if n >= l.remaining {
        l.remaining = 0;
        l.open = true;
        released_now = true;
    } else {
        l.remaining -= n;
    }
    return 0;
}

inline fn is_open(l: Latch&) -> bool { return l.open; }
inline fn remaining_count(l: Latch&) -> i64 { return l.remaining; }

inline fn reset(l: Latch&, count: i64) {
    if count <= 0 {
        l.remaining = 0;
        l.open = true;
    } else {
        l.remaining = count;
        l.open = false;
    }
}
