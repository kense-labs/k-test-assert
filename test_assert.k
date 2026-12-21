namespace test_assert;

import std;

struct Report { total: i64 = 0, failed: i64 = 0, first: u8[..1024] = "" }
inline fn check(r: Report&, ok: bool, why: const u8[:]) -> bool {
    r.total += 1; if !ok { if r.failed == 0 { r.first = why[..min(1024, why.len)]; } r.failed += 1; } return ok;
}
inline fn equal(r: Report&, path: const u8[:], a: const u8[:], b: const u8[:]) -> bool { if a == b { r.total += 1; return true; } return check(r, false, str(path, ": ", a, " != ", b)); }
inline fn sequence(r: Report&, path: const u8[:], a: const i64[:], b: const i64[:]) -> bool {
    for i in min(a.len, b.len) { if a[i] != b[i] { return check(r, false, str(path, "[", i, "]: ", a[i], " != ", b[i])); } }
    if a.len == b.len { r.total += 1; return true; } return check(r, false, str(path, ".len: ", a.len, " != ", b.len));
}
inline fn report(r: Report&) -> u8[>..] { return str(r.failed, "/", r.total, " failed ", r.first); }
