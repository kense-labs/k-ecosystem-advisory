namespace ecosystem_advisory_core;

import std;

inline fn ranges_valid(lo: const i64[:], hi: const i64[:], n: i64) -> bool {
    for i in 0..n {
        if lo[i] < 0 || hi[i] < lo[i] { return false; }
    }
    return true;
}
