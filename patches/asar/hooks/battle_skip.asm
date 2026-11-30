; Battle-end clear-skip installer + skip-path notes (Phase A.1).

; Behavior target (community spec, self-implemented):
; - $7E1058 bit6 ($40) → stock skips formal battle scene
; - After fight, clear bit6 so next fight is opt-in again

if !APPLY_HOOKS != 0

assert !hook_battle_end != $000000, "calib H5: !hook_battle_end"
assert !hook_battle_end_return != $000000, "calib H5: !hook_battle_end_return"

org !hook_battle_end
    jml End_Hijack

endif
