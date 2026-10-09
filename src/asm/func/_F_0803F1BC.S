.file "_F_0803F1BC.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r5, #0
.L_loop_2:
    movs	r4, #0
    add	r6, r5, #1
.L_loop:
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_0800E874
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_0800E888
    cmp	r0, #0
    beq	.L_skip_3
    add	r0, r5, #0
    add	r1, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_0801A36C
    b	.L_skip_2
.L_skip_3:
    add	r0, r5, #0
    add	r1, r4, #0
    movs	r2, #1
    movs	r3, #1
    bl	F_0801A36C
.L_skip_2:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    add	r5, r6, #0
    cmp	r5, #1
    ble	.L_loop_2
    movs	r0, #1
    ldrb	r7, [r7, #0]
    and	r0, r7
    movs	r1, #50
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r1, =0x00008032
.L_skip_4:
    add	r0, r1, #0
    movs	r1, #1
    movs	r2, #0
    bl	DrawDialogueNumber
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
