namespace science_fem;

import std;
import .internal.science_fem_core;

struct FemSystem {
    ok:       bool    = false,
    rc:       i64     = 0,
    nodes:    i64     = 0,
    k_mat:    f64[64] = [0.0; 64],
    f_vec:    f64[8]  = [0.0; 8],
    load_sum: f64     = 0.0,
}

inline fn fem_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid element count, stiffness, or domain length";
}

inline fn assemble(elems: i64, length: f64, stiffness: f64, load: f64) -> FemSystem {
    if elems < 1 || elems > 7 || stiffness <= 0.0 || length <= 0.0 {
        return FemSystem { ok: false, rc: 1, .. };
    }
    let n = elems + 1;
    let h = length / (elems * 1.0);
    let ke = science_fem_core::elem_ke(stiffness, h);
    let fe = 0.5 * load * h;
    var out = FemSystem { ok: true, rc: 0, nodes: n, .. };
    for e in 0..elems {
        let i = e;
        let j = e + 1;
        out.k_mat[i * n + i] += ke;
        out.k_mat[i * n + j] -= ke;
        out.k_mat[j * n + i] -= ke;
        out.k_mat[j * n + j] += ke;
        out.f_vec[i] += fe;
        out.f_vec[j] += fe;
    }
    for i in 0..n { out.load_sum += out.f_vec[i]; }
    return out;
}
