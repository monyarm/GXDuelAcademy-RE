.file "_F_08005F5C.S"
.thumb
F_08005F5C:
    push	{r4, r5, lr}
    ldr	r4, =SysState
    ldr	r0, =0x0000022A
    add	r5, r4, r0
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip
    bl	F_08009E90
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_skip:
    bl	F_08022B6C
    ldr	r2, =SysState_unk_20A
    add	r0, r4, r2
    ldrh	r0, [r0, #0]
    bl	F_0807A0AC
    bl	F_080061E8
    ldr	r0, =0x000001FF
    add	r1, r4, r0
    movs	r0, #127
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #255
    lsl	r0, r0, #1
    add	r1, r4, r0
    ldr	r0, =0xFFFF8000
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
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
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
