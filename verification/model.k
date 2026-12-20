import std;
import distributed_replica from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for rlsn in 0..7 {
        for mlag in 0..4 {
            let plsn: i64 = 5;
            let exp = rlsn <= plsn;
            let wlag = plsn - rlsn;
            let wfresh = exp && wlag <= mlag;
            let r = distributed_replica::record_lag(plsn, rlsn, mlag);
            let post = if exp { r.rc == 0 && r.lag == wlag && r.readable == wfresh } else { r.rc > 0 && !r.readable };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
