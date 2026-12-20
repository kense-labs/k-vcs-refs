import std;
import vcs_refs from "..";

fn main() {
    let b = vcs_refs::resolve_ref("refs/heads/main");
    assert(b.ok && b.kind == 1);
    let t = vcs_refs::resolve_ref("refs/tags/v0.1.0");
    assert(t.ok && t.kind == 2);

    let bad = vcs_refs::resolve_ref("refs/heads/a..b");
    assert(!bad.ok && bad.rc == 1);
    assert(vcs_refs::refs_diagnostic(bad.rc) == "invalid_ref_format");
    assert(vcs_refs::refs_diagnostic(2) == "unsupported_ref_namespace");
    assert(vcs_refs::refs_diagnostic(99) == "unknown_error");
    let e1 = vcs_refs::resolve_ref("");
    assert(!e1.ok && e1.rc == 1);
    let e2 = vcs_refs::resolve_ref("refs/notes/commits");
    assert(!e2.ok && e2.rc == 2);
    print("E2E OK");
}
