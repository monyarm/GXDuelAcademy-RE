.thumb
result_banner_images:   @ by result, then {JP, EN}
    .word .L_result_failed, .L_result_succeeded
.L_result_failed:
    .word fx_result_failed, fx_result_failed + 0x1000
.L_result_succeeded:
    .word fx_result_succeeded, fx_result_succeeded + 0x1000
