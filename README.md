# highskyyy — SRW4 SFC 战斗跳过补丁

SFC《第4次スーパーロボット大戦》**v1.1**（CRC `63883E1E`）补丁工程。  
**不含 ROM。**

## 已锁定

- UX：按住 **X** + 确认 → 本场跳过（临时置 `$7E1058` bit `$40`，战后清除）
- Phase A：结果窗显示剩余 HP / 受到伤害  
- Phase B：地图动态攻受 + 飘字  
- 不兼容第三方补丁  

方案全文（Project store）：`docs/srw4-battle-skip-plan.md`  
标定清单：`docs/calibration-checklist.md`

## 当前状态

Phase A freecode（置位/清位/结果窗骨架）已写入 `patches/asar/`。  
**ROM hook PC 未标定** → `!APPLY_HOOKS = 0`。请按标定清单本机断点后回填。

## 本地命令

```bash
scripts/check_crc.sh roms/srw4_v11.sfc
scripts/assemble_freecode.sh          # 无 ROM 语法检查（需 asar）
# 标定并 APPLY_HOOKS=1 后：
scripts/build.sh roms/srw4_v11.sfc
scripts/make_bps.sh roms/srw4_v11.sfc build/patched.sfc
```
