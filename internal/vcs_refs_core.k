namespace vcs_refs_core;

import std;

inline fn has_bad_seq(s: const u8[:]) -> bool {
    if ends_with(s, ".lock") || ends_with(s, "/") { return true; }
    for i in 0..s.len {
        let b = s[i];
        if b <= 32 || b == 127 || b == 126 || b == 94 || b == 58 { return true; }
        if i + 1 < s.len && s[i] == 46 && s[i + 1] == 46 { return true; }
        if i + 1 < s.len && s[i] == 64 && s[i + 1] == 123 { return true; }
    }
    return false;
}
