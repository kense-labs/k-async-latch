# k-async-latch

K0160 · 倒计数门闩 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

单次倒计数门闩，随 count_down 单调递减至 0 并唯一一次打开门闩，归零后拒绝多余倒计数以防下溢与重复放行。

## 架构与安装

根门面 [`async_latch.k`](async_latch.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import async_latch;`：

```sh
k add kense-labs/k-async-latch --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](async_latch.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：剩余计数 0..5 下调用 count_down，验证归零释放标志、非负不变式与零态重复递减拒绝。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
