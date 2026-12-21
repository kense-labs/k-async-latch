namespace async_latch_core;
import std;

inline fn latch_consistent(rem: i64, open: bool) -> bool {
    return rem >= 0 && (open == (rem == 0));
}
