; SRW4 battle-skip patch entry
; Does not ship a ROM. Apply only to a locally owned dump after M0 address fill-in.

incsrc "config.asm"
incsrc "symbols/v11_wram.asm"
incsrc "free_space.asm"
incsrc "hooks/battle_confirm.asm"
incsrc "hooks/battle_skip.asm"
incsrc "hooks/map_fx.asm"
incsrc "hooks/hp_popup.asm"

; Safety: refuse to assemble until battle-confirm hook is calibrated.
assert !hook_battle_confirm != $000000, "Set !hook_battle_confirm in config.asm after M0 tracing"
