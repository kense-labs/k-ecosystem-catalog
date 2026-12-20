import std;
import ecosystem_catalog from "..";

fn main() {
    let ids: const i64[3] = [1981, 1982, 1983];
    let sts: const i64[3] = [1, 1, 2];
    let r = ecosystem_catalog::load_entries(ids[..], sts[..], 3);
    assert(r.ok && r.total_entries == 3 && r.active_entries == 2);

    let dup: const i64[2] = [1981, 1981];
    let bad = ecosystem_catalog::load_entries(dup[..], sts[..], 2);
    assert(!bad.ok && bad.rc == 3);
    assert(ecosystem_catalog::catalog_diagnostic(bad.rc) == "duplicate_catalog_library_id");

    let e1 = ecosystem_catalog::load_entries(ids[..], sts[..], 0);
    assert(!e1.ok && e1.rc == 1);
    let bad_st: const i64[3] = [9, 1, 2];
    let e2 = ecosystem_catalog::load_entries(ids[..], bad_st[..], 3);
    assert(!e2.ok && e2.rc == 2);
    assert(ecosystem_catalog::catalog_diagnostic(0) == "ok");
    assert(ecosystem_catalog::catalog_diagnostic(1) == "empty_catalog_input");
    assert(ecosystem_catalog::catalog_diagnostic(2) == "invalid_library_id_or_status");
    print("E2E OK");
}
