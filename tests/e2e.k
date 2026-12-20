import std;
import ecosystem_advisory from "..";

fn main() {
    let lo: const i64[2] = [10, 50];
    let hi: const i64[2] = [20, 60];
    let r = ecosystem_advisory::read_advisories(20, lo[..], hi[..], 2);
    assert(r.ok && r.vulnerable && r.affected_count == 1);

    let safe = ecosystem_advisory::read_advisories(30, lo[..], hi[..], 2);
    assert(safe.ok && !safe.vulnerable && safe.affected_count == 0);

    let bad = ecosystem_advisory::read_advisories(-1, lo[..], hi[..], 2);
    assert(!bad.ok && bad.rc == 1);
    assert(ecosystem_advisory::advisory_diagnostic(bad.rc) == "invalid_advisory_version_or_range");
    print("E2E OK");
}
