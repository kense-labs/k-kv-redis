# k-kv-redis

K0621 · 缓存客户端 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

独立 RESP2 连接的 GET，区分缺失、空值与协议错误，读取受预算限制。未实现批处理和持久化。

## 架构与安装

公开接口与实现位于 [`kv_redis.k`](kv_redis.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import kv_redis;`：

```sh
k add kense-labs/k-kv-redis --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](kv_redis.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：长度与预算各 0 至 7，以及截断结尾。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
