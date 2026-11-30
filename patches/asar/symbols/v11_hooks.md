# v1.1 ROM hooks（标定表）

目标 CRC32：`63883E1E`（无 header）。  
填完后：写入 `config.asm`，设 `!APPLY_HOOKS = 1`，贴 stolen bytes 到 `free_space.asm` 的 hijack。

| ID | 符号 | 总线址 | 状态 |
|----|------|--------|------|
| H1 | 读 `$7E1058` PC | TBD | 空 |
| H2 | 写 `$7E1058` PC | TBD | 空 |
| H3 | `!hook_battle_confirm` / return | TBD | 空 |
| H4 | `!wram_joypad1` | TBD | 空 |
| H5 | `!hook_battle_end` / return | TBD | 空 |
| R1 | `!hook_result_window` | TBD | 空 |
| R2 | dmg RAM → `!wram_dmg_to_*` | TBD | 空 |
| R3 | HP ptr → `!wram_*_hp_ptr` | TBD | 空 |
| R4 | `!rtn_print_number` | TBD | 空 |

旁证（非 UX）：PAR `CB044940` → `$CB0449=$40`（file `$0B0449`）。

清单步骤：`docs/calibration-checklist.md`
