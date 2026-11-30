; Phase A freecode landing zone.

if !use_rom_expand_4m != 0
    org !freespace_bus
else
    org !freespace_legacy
endif

print "freecode bank start ", pc

; ------------------------------------------------------------
; A.1  hold-X → ORA #$40 into $7E1058
; ------------------------------------------------------------
BattleConfirm_SetSkipIfX:
    php
    phb
    rep #$30
    pha
    phx
    phy

    if !wram_joypad1 != $000000
        lda.l !wram_joypad1
    else
        lda.l $004218
    endif
    bit.w #!joy_x_mask
    beq .done

    sep #$20
    lda.l !wram_debug_flags
    ora.b #!debug_skip_battle
    sta.l !wram_debug_flags

.done:
    rep #$30
    ply
    plx
    pla
    plb
    plp
    rtl


; ------------------------------------------------------------
; A.1  clear bit6 after battle
; ------------------------------------------------------------
BattleEnd_ClearSkip:
    php
    sep #$20
    pha
    lda.l !wram_debug_flags
    and.b #!debug_skip_mask
    sta.l !wram_debug_flags
    pla
    plp
    rtl


; ------------------------------------------------------------
; Hijack bodies — only when hooks enabled (need real return PCs)
; ------------------------------------------------------------
if !APPLY_HOOKS != 0

Confirm_Hijack:
    jsl BattleConfirm_SetSkipIfX
    ; PASTE H3_stolen opcodes here if hijack overwrote >4 bytes
    jml !hook_battle_confirm_return

End_Hijack:
    jsl BattleEnd_ClearSkip
    ; PASTE H5_stolen opcodes here if needed
    jml !hook_battle_end_return

endif


; ------------------------------------------------------------
; A.2  capture HP / damage-taken (needs R2/R3)
; ------------------------------------------------------------
ResultWindow_Capture:
    php
    rep #$30
    pha

    if !wram_atk_hp_ptr != $000000
        lda.l !wram_atk_hp_ptr
        sta.l !scratch_atk_hp
    endif
    if !wram_def_hp_ptr != $000000
        lda.l !wram_def_hp_ptr
        sta.l !scratch_def_hp
    endif
    if !wram_dmg_to_atk != $000000
        lda.l !wram_dmg_to_atk
        sta.l !scratch_atk_taken
    endif
    if !wram_dmg_to_def != $000000
        lda.l !wram_dmg_to_def
        sta.l !scratch_def_taken
    endif

    pla
    plp
    rtl


; ------------------------------------------------------------
; A.2  draw enhanced result (needs R1/R4)
; Spec: remaining HP + damage taken (not damage dealt).
; ------------------------------------------------------------
ResultWindow_Draw:
    jsl ResultWindow_Capture
    ; TODO(R1/R4): render scratch_* via !rtn_print_number / window routine
    rtl

print "freecode bank end ", pc
