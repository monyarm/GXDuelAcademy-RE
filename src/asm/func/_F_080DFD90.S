.file "_F_080DFD90.S"
.thumb
    push	{r4, lr}
    add	r4, r1, #0
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    beq	.L_skip
    lsl	r0, r1, #24
    lsr	r0, r0, #24
    add	r1, r4, #0
    bl	F_080DFB58
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r0, r1, #0
    add	r1, r4, #0
    bl	F_080DFB34
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
