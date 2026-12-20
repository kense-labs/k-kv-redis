import std;
import kv_redis from "..";
import net;

fn main() {
    let l = net::listen_tcp("127.0.0.1", 0); assert(l > 0); defer net::close(l);
    let c = net::connect_tcp("127.0.0.1", net::local_port(l), 1000); let peer = net::accept(l, 1000);
    assert(c > 0 && peer > 0); defer net::close(peer); defer net::close(c);
    assert(net::set_timeout(c, 1000, 1000) && net::set_timeout(peer, 1000, 1000));

    var out: u8[>..] = []; for reply in ["$-1\r\n", "$0\r\n\r\n", "$1\r\nx\r\n"] {
        assert(net::write(peer, reply) == reply.len); let n = kv_redis::get_value(c, "key", 1, out);
        assert(n == (if reply[1] == '-' { 0 } else { 1 })); var req: u8[>..] = []; assert(net::read(peer, req, 64) > 0 && ends_with(req, "$3\r\nkey\r\n")); }
    assert(out[..] == "x");
    var flood = str("$"); for i in 40 { flood.push(49); }
    assert(net::write(peer, flood) == flood.len && kv_redis::get_value(c, "key", 1, out) == -1);
    print("E2E OK");
}
