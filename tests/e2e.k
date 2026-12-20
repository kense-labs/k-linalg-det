import std;
import math;
import linalg_det from "..";

fn main() {
    let a = [1.0, 2.0, 3.0, 0.0, 4.0, 5.0, 1.0, 0.0, 6.0];
    let r = linalg_det::determinant(a[..], 3);
    assert(r.ok && !r.singular && abs(r.value - 22.0) < 1.0e-11);

    let bad = linalg_det::determinant(a[..], 0);
    assert(!bad.ok && bad.rc == 1);
    assert(linalg_det::det_diagnostic(bad.rc) == "invalid matrix order");

    let s = [2.0, 4.0, 1.0, 2.0];
    let rs = linalg_det::determinant(s[..], 2);
    assert(rs.ok && rs.singular && abs(rs.value) < 1.0e-12);
    print("E2E OK");
}
