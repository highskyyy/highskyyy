# 文档索引

完整可执行方案在 Project store（不随本仓库复制全文，避免双源漂移）：

- 方案：`/cursor/stores/bc-cc7f7d03-0f97-4e7b-99ef-d4b9758140d6/docs/srw4-battle-skip-plan.md`
- 调研笔记：`/cursor/stores/bc-cc7f7d03-0f97-4e7b-99ef-d4b9758140d6/internal/srw4-research-notes.md`

## 目标 ROM（公开资料）

| 版本 | CRC32 | 备注 |
|------|-------|------|
| v1.0 | `BE764D4C` | 含著名 MAP 兵器友伤经验 bug 等 |
| v1.1 | `63883E1E` | **默认目标**；HiROM 3 MiB，无 header |

## 关键公开线索

- WRAM `$7E1058`：`$40` = 战斗动画省略
- 社区空闲占用参考：总线址 `CFF80` 以下（本工程优先改用 4M 扩展区）
