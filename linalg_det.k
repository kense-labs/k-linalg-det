namespace linalg_det;

import std;
import math;
import .internal.linalg_det_core;

struct DetResult {
    ok:       bool = false,
    rc:       i64  = 0,
    value:    f64  = 0.0,
    singular: bool = false,
}

fn det_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid matrix order"; }
    return "input buffer length mismatch";
}

fn determinant(a: const f64[:], n: i64) -> DetResult {
    if n < 1 || n > 6 {
        return DetResult { ok: false, rc: 1, .. };
    }
    if a.len != n * n {
        return DetResult { ok: false, rc: 2, .. };
    }
    if n == 2 {
        let v = linalg_det_core::det2(a[0], a[1], a[2], a[3]);
        return DetResult { ok: true, rc: 0, value: v, singular: abs(v) < 1.0e-12 };
    }
    var m: f64[36] = [0.0; 36];
    for i in 0..(n * n) { m[i] = a[i]; }
    var sign = 1.0;
    for k in 0..n {
        var p = k;
        var best = abs(m[k * n + k]);
        for i in (k + 1)..n {
            let v = abs(m[i * n + k]);
            if v > best { best = v; p = i; }
        }
        if best < 1.0e-12 {
            return DetResult { ok: true, rc: 0, value: 0.0, singular: true };
        }
        if p != k {
            sign = -sign;
            for j in k..n {
                let t = m[k * n + j]; m[k * n + j] = m[p * n + j]; m[p * n + j] = t;
            }
        }
        for i in (k + 1)..n {
            let f = m[i * n + k] / m[k * n + k];
            for j in (k + 1)..n { m[i * n + j] -= f * m[k * n + j]; }
        }
    }
    var prod = sign;
    for i in 0..n { prod *= m[i * n + i]; }
    return DetResult { ok: true, rc: 0, value: prod, singular: abs(prod) < 1.0e-12 };
}
