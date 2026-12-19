.file "_F_080CCCEC.S"
.thumb
F_080CCCEC:
    push	{r4, lr}
    ldr	r2, =SysState
    ldr	r1, =SysState_unk_222_0
    add	r0, r2, r1
    movs	r1, #1
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip
    ldr	r3, =SysState_unk_21E
    add	r4, r2, r3
    ldrh	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip_2
    sub	r0, #1
    strh	r0, [r4, #0]
.L_skip_2:
    strh	r1, [r4, #0]
    ldr	r0, =UnkRam_0202C5D0
    bl	F_080E137C
    ldr	r0, =ScreenWork
    bl	F_080A7D64
    bl	FadeScreenToBlack
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =WeekDay - BaseMemoryAddr
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldrh	r4, [r4, #0]
    sub	r0, r0, r4
    ldr	r4, =UnkRam_03001808
    movs	r1, #0
    movs	r2, #0
    add	r3, r4, #0
    bl	F_080CBAEC
    sub	r4, #8
    strh	r0, [r4, #4]
    b	.L_skip_3
    .ltorg
.L_skip:
    movs	r3, #249
    lsl	r3, r3, #1
    add	r2, r2, r3
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r2, #0]
    and	r0, r1
    sub	r3, #242
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_3:
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
