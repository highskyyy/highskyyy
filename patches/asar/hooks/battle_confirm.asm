; M1: sample controller at battle-confirm; if X held, request skip for this fight.
; Implementation TBD after !hook_battle_confirm is filled from emulator traces.

; Pseudocode:
;   LDA joypad
;   BIT #X
;   BEQ +
;   LDA !wram_debug_flags
;   ORA #!debug_skip_battle
;   STA !wram_debug_flags
; + return to original confirm path
