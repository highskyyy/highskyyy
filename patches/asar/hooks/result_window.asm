; Phase A.2 hook site — enabled after R1/R4 calibration.
; Until then, freecode ResultWindow_Draw/Capture exist for review.

if !APPLY_HOOKS != 0
    if !hook_result_window == $000000
        print "A.2: waiting on calib R1 (!hook_result_window)"
    endif
endif
