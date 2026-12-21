namespace distributed_replica;

import std;
import .internal.distributed_replica_core;

struct LagReport {
    ok:       bool = false,
    rc:       i64  = 0,
    lag:      i64  = 0,
    readable: bool = false,
}

inline fn replica_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid LSN (replica ahead of primary or negative)";
}

inline fn record_lag(primary_lsn: i64, replica_lsn: i64, max_lag: i64) -> LagReport {
    if primary_lsn < 0 || replica_lsn < 0 || max_lag < 0 || replica_lsn > primary_lsn {
        return LagReport { ok: false, rc: 1, lag: 0, readable: false };
    }
    let lag = distributed_replica_core::compute_lag(primary_lsn, replica_lsn);
    let fresh = lag <= max_lag;
    return LagReport { ok: true, rc: 0, lag: lag, readable: fresh };
}
