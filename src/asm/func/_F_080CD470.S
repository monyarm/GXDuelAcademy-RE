.file "_F_080CD470.S"
.thumb
F_080CD470:
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    add	r6, r1, #0
    add	r4, r2, #0
    movs	r5, #0
    cmp	r4, #6
    bne	.L_skip
    ldr	r2, =0x0000027B
    movs	r0, #64
    movs	r1, #71
    bl	F_080CD768
    add	r3, r0, #0
    cmp	r3, #0
    bne	.L_skip_2
.L_skip:
    ldr	r1, =SaveData
    ldr	r2, =SaveData_dorm
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
    cmp	r0, #10
    bls	.L_skip_3
    sub	r0, r4, #5
    cmp	r0, #2
    bhi	.L_skip_3
.L_skip_2:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_loop:
    movs	r0, #1
    orr	r5, r0
    b	.L_skip_4
.L_skip_3:
    movs	r3, #1
    ldr	r2, =SaveData_unk_5B04
    add	r0, r1, r2
    ldr	r2, =0x00007FFF
    ldrh	r0, [r0, #0]
    and	r2, r0
    cmp	r3, r2
    bcs	.L_skip_4
    add	r4, r2, #0
    add	r2, r1, #0
    add	r2, #8
.L_loop_2:
    ldr	r1, =0x00004F04
    add	r0, r2, r1
    ldrh	r1, [r0, #0]
    add	r0, r7, #0
    add	r0, #64
    cmp	r1, r0
    bne	.L_skip_5
    ldr	r1, =0x00004F06
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #30
    cmp	r0, r6
    bne	.L_skip_5
    add	r1, #1
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #29
    cmp	r0, #0
    bne	.L_loop
.L_skip_5:
    add	r2, #8
    add	r3, #1
    cmp	r3, r4
    bcc	.L_loop_2
.L_skip_4:
    add	r0, r5, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
