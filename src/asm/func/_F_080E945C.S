.file "_F_080E945C.S"
.thumb
F_080E945C:
    push	{r4, lr}
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    bl	BgResetOffsets
    ldr	r2, =SysState
    movs	r0, #249
    lsl	r0, r0, #1
    add	r3, r2, r0
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r3, #0]
    and	r0, r1
    movs	r4, #224
    lsl	r4, r4, #2
    add	r1, r4, #0
    orr	r0, r1
    strh	r0, [r3, #0]
    ldr	r0, =SysState_unk_202_0
    add	r2, r2, r0
    movs	r0, #2
    ldrb	r1, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
    bl	F_080E6DF4
    bl	F_080CD23C
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
