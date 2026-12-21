# 倒计数门闩接口草案

建议导入名为 `async_latch`。以下为讨论用伪签名，未承诺 K ABI。

```text
new_latch(count: i64) -> Latch
count_down(l: Latch&, released_now: bool&) -> i64
count_down_by(l: Latch&, n: i64, released_now: bool&) -> i64
is_open(l: Latch&) -> bool
remaining_count(l: Latch&) -> i64
is_consistent(l: Latch&) -> bool
reset(l: Latch&, count: i64)
latch_diagnostic(rc: i64) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 任务与调度事件，首个夹具使用「为倒计数门闩构造最小有效任务与调度事件，调用 count_down。对照组覆盖一个已完成任务和两个等待任务」 |
| 成功 | 返回完成或取消结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。取消竞争后不得重复通知 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
