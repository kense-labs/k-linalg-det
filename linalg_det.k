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

inline fn det_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid matrix order"; }
    return "input buffer length mismatch";
}

inline fn determinant(a: const f64[:], n: i64) -> DetResult {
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
    var m: f64[64] = [0.0; 64];
    for i in 0..a.len { m[i & 63] = a[i]; }
    var sign = 1.0;
    for k in 0..n {
        let kn = k * n;
        var p = k;
        var best = abs(m[(kn + k) & 63]);
        for i in (k + 1)..n {
            let v = abs(m[(i * n + k) & 63]);
            if v > best { best = v; p = i; }
        }
        if best < 1.0e-12 {
            return DetResult { ok: true, rc: 0, value: 0.0, singular: true };
        }
        if p != k {
            sign = -sign;
            let pn = p * n;
            for j in k..n {
                let t = m[(kn + j) & 63]; m[(kn + j) & 63] = m[(pn + j) & 63]; m[(pn + j) & 63] = t;
            }
        }
        let mkk = m[(kn + k) & 63];
        for i in (k + 1)..n {
            let in_off = i * n;
            let f = m[(in_off + k) & 63] / mkk;
            for j in (k + 1)..n { m[(in_off + j) & 63] -= f * m[(kn + j) & 63]; }
        }
    }
    var prod = sign;
    for i in 0..n { prod *= m[(i * n + i) & 63]; }
    return DetResult { ok: true, rc: 0, value: prod, singular: abs(prod) < 1.0e-12 };
}
