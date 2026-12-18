.file "_F_080EA5A4.S"
.thumb
F_080EA5A4:
    push	{r4, r5, lr}
    ldr	r5, =TimedDuelScreen
    ldrh	r0, [r5, #30]
    ldr	r2, =0x0000FFFF
    add	r1, r0, r2
    strh	r1, [r5, #30]
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #0
    beq	.L_skip
    ldrb	r1, [r5, #23]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    ldrh	r1, [r5, #30]
    ldr	r2, =ScreenWork
    bl	F_080C873C
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r3, =REG_IME
    strh	r4, [r3, #0]
    ldr	r2, =REG_IE
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFD
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    strh	r0, [r3, #0]
    ldr	r0, =REG_BG1HOFS
    movs	r2, #136
    lsl	r2, r2, #1
    add	r1, r2, #0
    strh	r1, [r0, #0]
    add	r0, #4
    strh	r1, [r0, #0]
    strh	r4, [r5, #30]
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
