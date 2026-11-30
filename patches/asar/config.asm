; SRW4 v1.1 — locked decisions
; CRC32 63883E1E | hold-X skip | no 3rd-party compat | no ROM in repo

hirom

; --- Build gates ---
; 0 = freecode-only syntax pad (no ROM hooks). 1 = full patch (needs calibrated PCs).
!APPLY_HOOKS = 0

; --- Public WRAM ---
!wram_debug_flags = $7E1058
!debug_skip_battle = $40
!debug_skip_mask = $BF          ; AND mask to clear bit6

; Joypad1 mirror — FILL from H4. SNES button word: X = bit 6 of high byte.
; Until calibrated, freecode can also accept "value in A already is buttons".
!wram_joypad1 = $000000         ; e.g. $7E0xxx once known
!joy_x_mask = $0040             ; bit6 within 16-bit joypad word (A+X high)

; --- Free space (no 3rd-party compat required; still prefer expand bank) ---
!use_rom_expand_4m = 1
!freespace_bus = $F08000        ; after 3MiB→4MiB pad ($F0:8000)

; Community note: older patches used below $CFF80. We prefer $F08000 when expanded.
!freespace_legacy = $CFF000

; --- Hooks (FILL from calibration H3/H5; bus addresses) ---
!hook_battle_confirm = $000000
!hook_battle_confirm_return = $000000
!hook_battle_confirm_stolen_len = 4

!hook_battle_end = $000000
!hook_battle_end_return = $000000
!hook_battle_end_stolen_len = 4

; Result window (Phase A.2 — FILL from R1/R4)
!hook_result_window = $000000
!rtn_print_number = $000000

; Candidate New Game permanent-skip site (PAR CB044940) — DO NOT use for UX
!par_newgame_skip_bus = $CB0449
