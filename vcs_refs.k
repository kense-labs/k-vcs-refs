namespace vcs_refs;

import std;
import .internal.vcs_refs_core;

// kind: 1=branch, 2=tag
struct RefInfo {
    ok:   bool = false,
    rc:   i64  = 0,
    kind: i64  = 0,
}

inline fn refs_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_ref_format"; }
    if rc == 2 { return "unsupported_ref_namespace"; }
    return "unknown_error";
}

inline fn resolve_ref(ref_name: const u8[:]) -> RefInfo {
    if ref_name.len == 0 || ref_name.len > 128 {
        return RefInfo { ok: false, rc: 1, kind: 0 };
    }
    if vcs_refs_core::has_bad_seq(ref_name) {
        return RefInfo { ok: false, rc: 1, kind: 0 };
    }
    if starts_with(ref_name, "refs/heads/") && ref_name.len > 11 {
        return RefInfo { ok: true, rc: 0, kind: 1 };
    }
    if starts_with(ref_name, "refs/tags/") && ref_name.len > 10 {
        return RefInfo { ok: true, rc: 0, kind: 2 };
    }
    return RefInfo { ok: false, rc: 2, kind: 0 };
}
