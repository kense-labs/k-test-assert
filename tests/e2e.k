import std;
import test_assert from "..";

fn main() {
    var r = test_assert::Report { .. }; let a: i64[2] = [5, 6]; let b: i64[2] = [5, 9]; assert(!test_assert::sequence(r, "data.items", a[..], b[..])); assert(test_assert::equal(r, "id", "x", "x")); assert(test_assert::report(r) == "1/2 failed data.items[1]: 6 != 9");
    assert(test_assert::sequence(r, "data.ok", a[..], a[..]));
    print("E2E OK");
}
