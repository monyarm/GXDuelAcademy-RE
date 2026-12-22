.file "getFormatCodeArgLength.S"
.thumb
.balign 4
GetFormatCodeArgLength:
    ldrb	r1, [r0, #1]
    ldrb	r0, [r0, #0]
    cmp	r0, #36
    beq	.L_loc_2
    movs	r0, #0
    b	.L_loc_10
.L_loc_2:
    add	r0, r1, #0
    sub	r0, #36
    cmp	r0, #85
    bls	.L_loc_3
    b	.L_loc_9
.L_loc_3:
    lsl	r0, r0, #2
    ldr	r1, .L_data_1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_data_1:
    .word .L_data_2
.L_data_2:
    .word .L_loc_8
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_7
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_8
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_6
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_6
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_8
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_4
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_6
    .word .L_loc_5
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_6
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_6
    .word .L_loc_8
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_9
    .word .L_loc_7
.L_loc_4:
    movs	r0, #6
    b	.L_loc_10
.L_loc_5:
    movs	r0, #7
    b	.L_loc_10
.L_loc_6:
    movs	r0, #4
    b	.L_loc_10
.L_loc_7:
    movs	r0, #3
    b	.L_loc_10
.L_loc_8:
    movs	r0, #2
    b	.L_loc_10
.L_loc_9:
    movs	r0, #1
.L_loc_10:
    bx	lr
