.file "_F_08000230.S"
.thumb
F_08000230:
    push	{r4, lr}
    ldr	r0, =SysState
    movs	r1, #236
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    cmp	r4, #0
    beq	.L_return
    movs	r0, #1
    ldrh	r2, [r4, #12]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #30
    lsr	r0, r0, #29
    ldr	r1, =REG_BG0CNT
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #12
    and	r0, r1
    lsl	r0, r0, #12
    ldrh	r2, [r4, #0]
    lsr	r1, r2, #2
    lsl	r1, r1, #5
    movs	r2, #192
    lsl	r2, r2, #19
    add	r1, r1, r2
    add	r0, r0, r1
    ldr	r1, =skip_arrows_ptrs
    ldr	r1, [r1, #0]
    movs	r2, #128
    bl	F_080E1CBC
    ldrb	r4, [r4, #2]
    lsl	r0, r4, #5
    movs	r1, #160
    lsl	r1, r1, #19
    add	r0, r0, r1
    ldr	r1, =skip_arrows_ptrs + 4
    ldr	r1, [r1, #0]
    movs	r2, #16
    bl	F_080E1CBC
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldrh	r1, [r4, #0]
    lsr	r0, r1, #2
    lsl	r0, r0, #5
    ldr	r2, =OBJ_VRAM
    add	r0, r0, r2
    ldr	r1, =skip_arrows_ptrs
    ldr	r1, [r1, #0]
    movs	r2, #2
    movs	r3, #2
    bl	LoadTiles2D
    ldrb	r4, [r4, #2]
    lsl	r0, r4, #5
    ldr	r1, =OBJ_PLTT
    add	r0, r0, r1
    ldr	r1, =skip_arrows_ptrs + 4
    ldr	r1, [r1, #0]
    movs	r2, #16
    bl	F_080E1CBC
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
