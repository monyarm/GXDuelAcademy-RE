.file "_F_080DE75C.S"
.thumb
.balign 4
F_080DE75C:
    add	r2, r0, #0
    movs	r3, #0
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    bne	.L_loc_2
    b	.L_loc_10
.L_loc_2:
    movs	r0, #0
    ldrsb	r0, [r2, r0]
    cmp	r0, #0
    bge	.L_loc_3
    b	.L_loc_9
.L_loc_3:
    ldrb	r0, [r2, #0]
    sub	r0, #9
    cmp	r0, #55
    bhi	.L_loc_6
    lsl	r0, r0, #2
    ldr	r1, .L_data_1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_data_1:
    .word .L_data_2
.L_data_2:
    .word .L_loc_10
    .word .L_loc_10
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_10
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_10
    .word .L_loc_5
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_4
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_5
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_5
    .word .L_loc_5
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_6
    .word .L_loc_5
    .word .L_loc_4
.L_loc_4:
    add	r2, #1
    b	.L_loc_7
.L_loc_5:
    add	r3, #1
    b	.L_loc_10
.L_loc_6:
    add	r3, #1
.L_loc_7:
    add	r2, #1
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_loc_8
    b	.L_loc_2
.L_loc_8:
    b	.L_loc_10
.L_loc_9:
    cmp	r3, #0
    beq	.L_loc_11
    add	r0, r3, #0
    b	.L_loc_13
.L_loc_10:
    cmp	r3, #0
    beq	.L_loc_12
    add	r0, r3, #0
    b	.L_loc_13
.L_loc_11:
    movs	r0, #2
    b	.L_loc_13
.L_loc_12:
    movs	r0, #1
.L_loc_13:
    bx	lr
    .hword 0x0000
