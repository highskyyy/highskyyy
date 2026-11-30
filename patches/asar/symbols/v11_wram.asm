; Public WRAM — SRW4 SFC (cheat/analysis sites). Extend during calibration.

!wram_stage_id        = $7E1000
!wram_scenario        = $7E1001
!wram_total_turns     = $7E1053
!wram_money           = $7E1055
!wram_debug_flags     = $7E1058

!wram_atk_weapon      = $7E0EAC
!wram_ctr_weapon      = $7E0EAE
!wram_battle_exp      = $7E0EDA
!wram_battle_gold     = $7E0EDC
!wram_atk_hit         = $7E0F25
!wram_ctr_hit         = $7E0F2D

; Map unit block (stride +2). Current HP / max HP for slot 0:
!wram_unit0_cur_hp    = $7E19E5
!wram_unit0_max_hp    = $7E1A65
!wram_unit_stride     = $0002

; Patch scratch (pick low unused; recalibrate if collide)
!scratch_base         = $7E00F0
!scratch_atk_hp       = $7E00F0
!scratch_atk_mhp      = $7E00F2
!scratch_def_hp       = $7E00F4
!scratch_def_mhp      = $7E00F6
!scratch_atk_taken    = $7E00F8
!scratch_def_taken    = $7E00FA

; Phase A.2 FILL from R2/R3 (0 = unset)
!wram_dmg_to_atk      = $000000
!wram_dmg_to_def      = $000000
!wram_atk_hp_ptr      = $000000
!wram_def_hp_ptr      = $000000
