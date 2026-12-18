.file "_F_080D36AC.S"
.thumb
F_080D36AC:
    push	{r4, r5, lr}
    ldr	r4, =UnkRam_0203B630
    ldr	r1, =0x000017A7
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #1
    ldr	r0, =0x000017A8
    add	r1, r4, r0
    movs	r5, #1
    add	r0, r5, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #7
    orr	r0, r2
    cmp	r0, #0
    bne	.L_return
    bl	F_080D2E50
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_return
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #66
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    bl	F_080B88E8
    ldr	r0, =0x000017A4
    add	r2, r4, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #2
    orr	r0, r1
    str	r0, [r2, #0]
    movs	r0, #2
    bl	F_080E6D88
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_return
    ldr	r1, =0x000017A4
    add	r2, r4, r1
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #3
    orr	r0, r1
    str	r0, [r2, #0]
    movs	r0, #1
    bl	F_080E6D88
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
