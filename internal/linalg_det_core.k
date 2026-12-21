namespace linalg_det_core;

import std;
import math;

inline fn det2(a: f64, b: f64, c: f64, d: f64) -> f64 {
    return a * d - b * c;
}
