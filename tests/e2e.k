import std;
import math;
import science_fem from "..";

fn main() {
    let sys = science_fem::assemble(4, 2.0, 10.0, 3.0);
    assert(sys.ok && sys.nodes == 5 && abs(sys.load_sum - 6.0) < 1.0e-12);
    assert(abs(sys.k_mat[0] - 20.0) < 1.0e-12 && abs(sys.k_mat[1 * 5 + 1] - 40.0) < 1.0e-12);

    let bad = science_fem::assemble(0, 2.0, 10.0, 3.0);
    assert(!bad.ok && bad.rc == 1);
    assert(science_fem::fem_diagnostic(bad.rc) == "invalid element count, stiffness, or domain length");

    let sys2 = science_fem::assemble(7, 7.0, 1.0, 2.0);
    assert(sys2.ok && sys2.nodes == 8 && abs(sys2.load_sum - 14.0) < 1.0e-12);
    print("E2E OK");
}
