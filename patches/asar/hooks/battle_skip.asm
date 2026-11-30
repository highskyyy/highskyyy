; Reuse / gate the stock path that honors !wram_debug_flags bit !debug_skip_battle ($40).
; After battle resolution, clear bit $40 so the next fight is opt-in again (community behavior).

; M1 goal: skip formal battle scene + readable HP/damage result.
; M2 may replace debug result window with map FX state machine (see map_fx.asm).
