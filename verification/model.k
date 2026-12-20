import std;
import ecosystem_catalog from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let id1s: const i64[4] = [0, 1, 2, 3];
    let st1s: const i64[4] = [0, 1, 2, 3];
    for i in 0..4 {
        for j in 0..4 {
            let ids: const i64[2] = [1, id1s[i]];
            let sts: const i64[2] = [1, st1s[j]];
            let exp = id1s[i] > 0 && id1s[i] != 1 && (st1s[j] == 1 || st1s[j] == 2);
            let r = ecosystem_catalog::load_entries(ids[..], sts[..], 2);
            let wact = if st1s[j] == 1 { 2 } else { 1 };
            let post = if exp { r.rc == 0 && r.total_entries == 2 && r.active_entries == wact } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
