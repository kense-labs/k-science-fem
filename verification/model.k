import std;
import math;
import science_fem from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let es = [0, 1, 3, 7];
    let ks = [0.0, 2.0, 5.0];
    for ei in 0..4 {
        let e = es[ei];
        for ki in 0..3 {
            let k = ks[ki];
            let res = science_fem::assemble(e, 2.0, k, 4.0);
            let exp = e >= 1 && e <= 7 && k > 0.0;
            var post = !exp && res.rc == 1;
            if exp {
                var row0_sum = 0.0;
                for c in 0..res.nodes { row0_sum += res.k_mat[c]; }
                post = res.rc == 0 && res.nodes == e + 1 && abs(res.load_sum - 8.0) < 1.0e-11 && abs(row0_sum) < 1.0e-11;
            }
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
