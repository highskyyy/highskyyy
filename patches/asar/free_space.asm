; New code landing zone. Prefer expanded 4 MiB banks over $CFF80.
; Addresses remain placeholders until ROM expand + mapping is fixed.

if !use_rom_expand_4m
    org ((!freespace_bank<<16)|!freespace_offset)
else
    ; Fallback note: do not collide with community $CFF80 region without audit.
    org $CFF000
endif

FreecodeStart:
    ; Labels for hooks to JSL into will live here after M1+.
    rtl
