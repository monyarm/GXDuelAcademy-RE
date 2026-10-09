.file "loadAreaName.S"
.thumb
LoadAreaName:
    sub	r0, #1
    cmp	r0, #24
    bhi	.L_skip
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_5
    .word .L_case_5
    .word .L_case_5
    .word .L_case_5
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
.L_case:
    ldr	r0, =location_area_0
    b	.L_return
    .ltorg
.L_case_2:
    ldr	r0, =location_area_1
    b	.L_return
    .ltorg
.L_case_3:
    ldr	r0, =location_area_2
    b	.L_return
    .ltorg
.L_case_4:
    ldr	r0, =location_area_3
    b	.L_return
    .ltorg
.L_case_5:
    ldr	r0, =location_area_4
    b	.L_return
    .ltorg
.L_case_6:
    ldr	r0, =location_area_5
    b	.L_return
    .ltorg
.L_case_7:
    ldr	r0, =location_area_6
    b	.L_return
    .ltorg
.L_case_8:
    ldr	r0, =location_area_7
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    bx	lr
