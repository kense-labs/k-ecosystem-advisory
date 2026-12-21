namespace ecosystem_advisory;

import std;
import .internal.ecosystem_advisory_core;

struct AdvisoryMatch {
    ok:             bool = false,
    rc:             i64  = 0,
    affected_count: i64  = 0,
    vulnerable:     bool = false,
}

inline fn advisory_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid_advisory_version_or_range";
}

inline fn read_advisories(installed_ver: i64, min_aff: const i64[:], max_aff: const i64[:], n: i64) -> AdvisoryMatch {
    if installed_ver < 0 || n <= 0 || n > min_aff.len || n > max_aff.len || !ecosystem_advisory_core::ranges_valid(min_aff, max_aff, n) {
        return AdvisoryMatch { ok: false, rc: 1, .. };
    }
    var hits: i64 = 0;
    for i in 0..n {
        if installed_ver >= min_aff[i] && installed_ver <= max_aff[i] { hits += 1; }
    }
    return AdvisoryMatch { ok: true, rc: 0, affected_count: hits, vulnerable: hits > 0 };
}
