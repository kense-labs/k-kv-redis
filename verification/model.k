import std;
import kv_redis from "..";
import net;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 128 { let n = i % 8; let text = str("$", n, "\r\n", "1234567"[..n], if i < 64 { "\r\n" } else { "\r" });
        var b: u8[>..] = []; let code = kv_redis::parse_reply(text, i / 8 % 8, b);
        law(i, i < 64 && n <= i / 8, code == 1, if code == 1 { b.len == n } else { b.len == 0 }); }
}
