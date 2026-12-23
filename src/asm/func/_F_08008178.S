.file "_F_08008178.S"
.thumb
F_08008178:
    push	{r4, r5, lr}
    ldr	r0, =SysState
    ldr	r1, =SysState_duel
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #POWER_BOND_DUEL
    beq	.L_skip
    cmp	r0, #CYBER_END_DUEL
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    ldr	r4, =Duelist + DUELIST_SIZE + Duelist_life_points
    ldr	r5, =DUELIST_SIZE
    add	r0, r4, #0
    add	r1, r5, #0
    bl	FastClearMemory
    ldr	r0, =0xFFFFD4F8
    add	r4, r4, r0
    add	r0, r4, #0
    add	r1, r5, #0
    bl	FastClearMemory
    bl	F_08006EC4
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r4, =Duelist + DUELIST_SIZE + Duelist_life_points
    ldr	r5, =DUELIST_SIZE
    add	r0, r4, #0
    add	r1, r5, #0
    bl	FastClearMemory
    ldr	r1, =0xFFFFD4F8
    add	r4, r4, r1
    add	r0, r4, #0
    add	r1, r5, #0
    bl	FastClearMemory
    bl	F_08007484
.L_skip_3:
    ldr	r0, =SysState
    movs	r1, #186
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r2, #0
    movs	r1, #3
    strh	r1, [r0, #0]
    movs	r0, #128
    lsl	r0, r0, #19
    strh	r2, [r0, #0]
    ldr	r0, =VRAM + 0x4000
    movs	r1, #128
    lsl	r1, r1, #6
    bl	FastClearMemory
    movs	r0, #192
    lsl	r0, r0, #19
    movs	r1, #128
    lsl	r1, r1, #4
    bl	FastClearMemory
    ldr	r3, =VRAM + 0x200
    movs	r0, #16
    movs	r2, #127
.L_loop:
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    strh	r1, [r3, #0]
    add	r3, #2
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop
    bl	BgResetOffsets
    bl	ClearScreenFade
    ldr	r1, =REG_BG0CNT
    movs	r0, #5
    strh	r0, [r1, #0]
    movs	r4, #160
    lsl	r4, r4, #19
    ldr	r1, =ui_system_debug_font_pal
    add	r0, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    movs	r1, #0
    strh	r1, [r4, #0]
    ldr	r0, =DemoDuel
    strb	r1, [r0, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
