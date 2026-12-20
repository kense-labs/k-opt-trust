# k-opt-trust

K1680 · 信赖域算法 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

信赖域（Trust Region）步长接受与半径自适应更新器，依据实际/预测下降比 rho 按 Nocedal-Wright 规则缩放半径。

## 架构与安装

根门面 [`opt_trust.k`](opt_trust.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import opt_trust;`：

```sh
k add kense-labs/k-opt-trust --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](opt_trust.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：预测下降量、实际下降量与当前半径边界共 24 组状态，验证半径始终处于 (0, max_radius]。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
