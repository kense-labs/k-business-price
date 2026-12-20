# k-business-price

K1886 · 分级计价 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

两级累进阶梯计价引擎，按首档上限精确拆分首档与超档用量计算总价，拒绝负用量或非法档位配置。

## 架构与安装

根门面 [`business_price.k`](business_price.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import business_price;`：

```sh
k add kense-labs/k-business-price --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](business_price.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：不同用量跨越首档边界与非法配置共 16 组分级计价验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
