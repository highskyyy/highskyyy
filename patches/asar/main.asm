; SRW4 v1.1 battle-skip — Phase A entry
; Locked: CRC 63883E1E, hold-X, no 3rd-party compat, no ROM in git

incsrc "config.asm"
incsrc "symbols/v11_wram.asm"
incsrc "free_space.asm"
incsrc "hooks/battle_confirm.asm"
incsrc "hooks/battle_skip.asm"
incsrc "hooks/result_window.asm"
incsrc "hooks/map_fx.asm"
incsrc "hooks/hp_popup.asm"

if !APPLY_HOOKS != 0
    print "FULL HOOK BUILD"
else
    print "FREECODE-ONLY build (enable APPLY_HOOKS after calibration)"
endif
