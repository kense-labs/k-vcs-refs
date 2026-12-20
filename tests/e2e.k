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
    print("E2E OK");
}
