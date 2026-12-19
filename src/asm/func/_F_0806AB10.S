.file "_F_0806AB10.S"
.thumb
F_0806AB10:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    mov	r8, r0
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005654
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip
    movs	r6, #0
    movs	r7, #0
    movs	r4, #0
    movs	r5, #1
.L_loop:
    bl	F_080E5740
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_2
    add	r7, #1
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r0, r5, #0
    lsl	r0, r4
    orr	r6, r0
.L_skip_3:
    add	r4, #1
    cmp	r4, #2
    ble	.L_loop
    movs	r0, #10
    mov	r2, r8
    cmp	r2, #0
    beq	.L_skip_4
    ldr	r0, =0x0000800A
.L_skip_4:
    lsl	r1, r6, #16
    lsr	r1, r1, #16
    bl	F_08022084
    ldr	r0, =PlayerDuelData
    ldr	r2, =UnkRam_020278A6 - PlayerDuelData
    add	r1, r0, r2
    strh	r7, [r1, #0]
    add	r2, #2
    add	r1, r0, r2
    strh	r6, [r1, #0]
    ldr	r1, =0x00005654
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
