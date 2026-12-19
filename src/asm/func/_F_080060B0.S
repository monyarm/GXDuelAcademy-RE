.file "_F_080060B0.S"
.thumb
F_080060B0:
    push	{r4, r5, lr}
    ldr	r4, =SysState
    ldr	r0, =0x0000022A
    add	r5, r4, r0
    movs	r0, #255
    lsl	r0, r0, #2
    ldrh	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    bl	F_08009E90
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    bl	F_08022B6C
    bl	F_080061E8
    ldr	r2, =SysState_unk_20A
    add	r4, r4, r2
    ldrh	r0, [r4, #0]
    bl	F_0807A490
    ldrh	r0, [r4, #0]
    bl	F_0807A564
    bl	F_0807A378
    ldr	r1, =PlayerDuelData
    ldr	r0, =UnkRam_0202787E - PlayerDuelData
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    bl	F_080E6DE0
    bl	F_0801F4C0
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #0]
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
