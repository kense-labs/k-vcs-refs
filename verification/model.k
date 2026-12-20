import std;
import vcs_refs from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for i in 0..16 {
        let s = if i == 0 { "refs/heads/main" }
            else if i == 1 { "refs/heads/feat/x" }
            else if i == 2 { "refs/tags/v1.0" }
            else if i == 3 { "refs/tags/rel-2" }
            else if i == 4 { "refs/heads/a..b" }
            else if i == 5 { "refs/heads/a@{0}" }
            else if i == 6 { "refs/heads/x.lock" }
            else if i == 7 { "refs/heads/a b" }
            else if i == 8 { "refs/heads/" }
            else if i == 9 { "refs/tags/" }
            else if i == 10 { "refs/other/x" }
            else if i == 11 { "" }
            else if i == 12 { "refs/heads/x~1" }
            else if i == 13 { "refs/heads/x^2" }
            else if i == 14 { "refs/tags/v0.1.0" }
            else { "refs/heads/dev" };
        let wk = if i <= 1 || i == 15 { 1 } else if i == 2 || i == 3 || i == 14 { 2 } else { 0 };
        let exp = wk > 0;
        let r = vcs_refs::resolve_ref(s);
        let post = if exp { r.rc == 0 && r.kind == wk } else { r.rc > 0 && r.kind == 0 };
        law(idx, exp, r.ok, post);
        idx += 1;
    }
}
