import std;
import test_assert from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 64 { var a: i64[3] = [0; 3]; var b: i64[3] = [0; 3]; for j in 3 { a[j] = (i >> j) & 1; b[j] = (i >> (3 + j)) & 1; } var r = test_assert::Report { .. }; let ok = test_assert::sequence(r, "x", a[..], b[..]); law(i, i / 8 == i % 8, ok, r.total == 1 && r.failed == (if ok { 0 } else { 1 })); }
}
