import std;
import ecosystem_advisory from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let hi0s: const i64[2] = [5, 20];
    let vers: const i64[8] = [-1, 0, 10, 15, 20, 25, 50, 70];
    for hi in 0..2 {
        for vi in 0..8 {
            let lo: const i64[2] = [10, 50];
            let mx: const i64[2] = [hi0s[hi], 60];
            let exp = vers[vi] >= 0 && hi0s[hi] >= 10;
            let r = ecosystem_advisory::read_advisories(vers[vi], lo[..], mx[..], 2);
            var wh: i64 = 0;
            if exp {
                if vers[vi] >= 10 && vers[vi] <= 20 { wh += 1; }
                if vers[vi] >= 50 && vers[vi] <= 60 { wh += 1; }
            }
            let post = if exp { r.rc == 0 && r.affected_count == wh && r.vulnerable == (wh > 0) } else { r.rc == 1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
