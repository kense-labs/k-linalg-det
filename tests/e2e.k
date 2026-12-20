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

    let bad_len = linalg_det::determinant(a[..], 2);
    assert(!bad_len.ok && bad_len.rc == 2);
    assert(linalg_det::det_diagnostic(0) == "ok");
    assert(linalg_det::det_diagnostic(2) == "input buffer length mismatch");
    let s3 = [1.0, 2.0, 3.0, 2.0, 4.0, 6.0, 1.0, 1.0, 1.0];
    let rs3 = linalg_det::determinant(s3[..], 3);
    assert(rs3.ok && rs3.singular && abs(rs3.value) < 1.0e-12);
    let sw = [0.0, 1.0, 0.0, 1.0, 0.0, 0.0, 0.0, 0.0, 1.0];
    let rsw = linalg_det::determinant(sw[..], 3);
    assert(rsw.ok && !rsw.singular && abs(rsw.value + 1.0) < 1.0e-12);
    print("E2E OK");
}
