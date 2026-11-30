; Battle-confirm hijack installer (Phase A.1).
; Fill !hook_* and !wram_joypad1 from calibration, then set !APPLY_HOOKS = 1.

if !APPLY_HOOKS != 0

assert !hook_battle_confirm != $000000, "calib H3: !hook_battle_confirm"
assert !hook_battle_confirm_return != $000000, "calib H3: !hook_battle_confirm_return"
assert !wram_joypad1 != $000000, "calib H4: !wram_joypad1"

; --- site: overwrite with long jump into freecode ---
org !hook_battle_confirm
    jml Confirm_Hijack

endif
