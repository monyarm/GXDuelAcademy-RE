.file "_F_080728A4.S"
.thumb
F_080728A4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r1, =PlayerDuelData
    ldr	r2, =UnkRam_02024D73 - PlayerDuelData
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    movs	r7, #0
    cmp	r0, #0
    beq	.L_return
    movs	r0, #0
    mov	r8, r0
.L_loop_2:
    mov	r2, r8
    add	r0, r2, r1
    ldr	r1, =0x00002B2C
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #17
    lsr	r5, r0, #17
    movs	r0, #1
    add	r1, r5, #0
    bl	F_08072110
    add	r4, r0, #0
    add	r0, r5, #0
    bl	F_080C07CC
    movs	r6, #3
    cmp	r0, #2
    beq	.L_skip
    cmp	r0, #2
    bgt	.L_skip_2
    cmp	r0, #1
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #3
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    movs	r6, #0
    b	.L_skip_4
.L_skip:
    movs	r6, #1
    b	.L_skip_4
.L_skip_5:
    movs	r6, #2
.L_skip_4:
    cmp	r4, r6
    ble	.L_skip_6
.L_loop:
    add	r0, r5, #0
    bl	F_0807216C
    sub	r4, #1
    cmp	r4, r6
    bgt	.L_loop
    b	.L_skip_7
.L_skip_6:
    movs	r2, #80
    add	r8, r2
    add	r7, #1
.L_skip_7:
    ldr	r1, =PlayerDuelData
    ldr	r2, =UnkRam_02024D73 - PlayerDuelData
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #25
    cmp	r7, r0
    blt	.L_loop_2
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
