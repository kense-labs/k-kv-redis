namespace kv_redis;

import std;
import net;

inline fn parse_reply(s: const u8[:], limit: i64, out: u8[>..]&) -> i64 {
    if s.len == 0 { return -2; } if s[0] != '$' { return -1; }
    let size, body, ok = split_once(s[1..], "\r\n"); if !ok { return -2; }
    if size.len == 2 && size[0] == '-' && size[1] == '1' && body.len == 0 { return 0; }
    let n, valid = parse_int(size); if !valid || n < 0 || n > limit { return -1; }
    if body.len < n + 2 { return -2; }
    if body.len != n + 2 || body[n] != '\r' || body[n + 1] != '\n' { return -1; }
    out.append(body[..n]); return 1;
}
fn get_value(sock: i64, key: const u8[:], limit: i64, out: u8[>..]&) -> i64 {
    if limit < 0 || limit > 1048576 { return -1; }
    var req: u8[>..] = []; format(req, "*2\r\n$3\r\nGET\r\n$", key.len, "\r\n", key, "\r\n");
    if net::write(sock, req) != req.len { return -1; }
    var data: u8[>..] = []; while data.len <= limit + 32 { if net::read(sock, data, 4096) <= 0 { return -1; }
        let result = parse_reply(data, limit, out); if result != -2 { return result; } }
    return -1;
}
