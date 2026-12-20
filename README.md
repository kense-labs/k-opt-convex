# k-opt-convex

K1667 · 凸建模接口 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

严格遵循 DCP 凸性规则的凸优化问题构造器，累加正定二次项与线性项并即时求解全局极小值。

## 架构与安装

根门面 [`opt_convex.k`](opt_convex.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import opt_convex;`：

```sh
k add kense-labs/k-opt-convex --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](opt_convex.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：二次项系数符号与累加次数共 24 组状态，拒绝非凸负二次项。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
