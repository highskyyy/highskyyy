; Target: Dai-4-Ji Super Robot Taisen (J) (V1.1) — CRC32 63883E1E
; HiROM, FastROM, 3 MiB base (optional expand to 4 MiB)

!hirom
!fastrom

; --- Public WRAM (version-stable enough for notes) ---
!wram_debug_flags = $7E1058
!debug_skip_battle = $40

; --- Free space policy ---
; Community X/Y-skip patches used ~$CFF80 downward.
; Prefer expanded ROM high banks once 4 MiB expand is enabled.
!use_rom_expand_4m = 0
!freespace_bank = $F0          ; placeholder; set after expand
!freespace_offset = $8000

; --- Hooks (FILL AFTER M0 TRACE) ---
; Leave zeroed so assembling against a blank pad does not silently corrupt.
!hook_battle_confirm = $000000
!hook_battle_confirm_return = $000000
