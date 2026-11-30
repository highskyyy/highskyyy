# Phase A 本地标定清单（v1.1 / CRC `63883E1E`）

云端没有 ROM，无法断点。请在本机完成并把结果贴回（**不要上传 ROM**）。  
权威副本也在 Project store：`docs/calibration-checklist.md`。

## 必填 A.1

| ID | 内容 |
|----|------|
| H1 | 读 `$7E1058` 的 PC + 附近字节 |
| H2 | 写 `$7E1058` 的 PC（若有） |
| H3 | 战斗确认劫持点、被替换字节、返回点 |
| H4 | 该点 joypad 缓冲（X = 手柄字 bit6 / 高字节） |
| H5 | 战斗结束可清 `$40` 的点 |

旁证：PAR `CB044940` → `$CB0449=$40`（file `$0B0449`）。

## 必填 A.2

| ID | 内容 |
|----|------|
| R1 | 简易结果窗绘制入口 |
| R2 | 伤害相关 RAM |
| R3 | 攻/守槽或 HP 指针（公开槽 HP：`$7E19E5` / max `$7E1A65`） |
| R4 | 画数字例程 |

## 回报模板

```text
CRC: 63883E1E
H1_read_pc: C?????
H1_bytes: ?? ?? ...
H3_hook_pc: C?????
H3_stolen: ?? ?? ?? ??
H3_return: C?????
H4_joypad: 7E????
H5_end_pc: C?????
R1_draw_pc: C?????
R2_dmg_ram: 7E???? / 7E????
R3_atk_slot: ?
R3_def_slot: ?
R4_print_num: C?????
notes:
```
