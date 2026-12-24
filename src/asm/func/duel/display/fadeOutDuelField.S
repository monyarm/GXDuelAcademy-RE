.file "fadeOutDuelField.S"
.thumb
FadeOutDuelField:
    push	{lr}
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	FadeOut
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    ldr	r1, =DuelFieldState
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, =SysState
    movs	r1, #242
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r1, #0
    str	r1, [r0, #0]
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
