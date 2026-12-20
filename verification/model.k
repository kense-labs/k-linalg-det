import std;
import math;
import linalg_det from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ns = [0, 1, 2, 6];
    for ni in 0..4 {
        let n = ns[ni];
        for diag_v in 0..4 {
            let nn = if n < 1 { 1 } else { n };
            var a: f64[>..] = [];
            var exp_det = 1.0;
            for r in 0..nn {
                let dv = (diag_v * 1.0);
                exp_det *= dv;
                for c in 0..nn {
                    if r == c { a.push(dv); } else if c > r { a.push(1.0); } else { a.push(0.0); }
                }
            }
            let res = linalg_det::determinant(a[..], n);
            let exp = n >= 1 && n <= 6;
            let post = if exp {
                res.rc == 0 && abs(res.value - exp_det) < 1.0e-9 && res.singular == (diag_v == 0)
            } else {
                res.rc == 1
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
