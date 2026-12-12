namespace test_assert;

import std;

struct Report { total: i64 = 0, failed: i64 = 0, first: u8[..1024] = "" }
fn check(r: Report&, ok: bool, why: const u8[:]) -> bool {
    r.total += 1; if !ok { if r.failed == 0 { r.first = why[..min(1024, why.len)]; } r.failed += 1; } return ok;
}
fn equal(r: Report&, path: const u8[:], a: const u8[:], b: const u8[:]) -> bool { return check(r, a == b, str(path, ": ", a, " != ", b)); }
fn sequence(r: Report&, path: const u8[:], a: const i64[:], b: const i64[:]) -> bool {
    for i in min(a.len, b.len) { if a[i] != b[i] { return check(r, false, str(path, "[", i, "]: ", a[i], " != ", b[i])); } }
    return check(r, a.len == b.len, str(path, ".len: ", a.len, " != ", b.len));
}
fn report(r: Report&) -> u8[>..] { return str(r.failed, "/", r.total, " failed ", r.first); }
