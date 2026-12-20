# k-linalg-det

K1614 · 行列式 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

带部分主元交换符号追踪的高斯消元行列式计算器，精确识别奇异阵（det=0）与非法维度。

## 架构与安装

根门面 [`linalg_det.k`](linalg_det.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import linalg_det;`：

```sh
k add kense-labs/k-linalg-det --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](linalg_det.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：阶数 0..6、上三角与奇异矩阵共 32 组状态，对照独立对角乘积参考值。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
