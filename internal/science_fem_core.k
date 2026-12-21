namespace science_fem_core;

import std;

inline fn elem_ke(stiffness: f64, h: f64) -> f64 {
    return stiffness / h;
}
