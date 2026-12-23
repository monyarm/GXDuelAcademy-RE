.file "_F_080C94DC.S"
.thumb
F_080C94DC:
    push	{r4, r5, r6, lr}
    ldr	r4, =0xFFFFFDFC
    add	sp, r4
    ldr	r2, =TextState
    add	r1, r2, #0
    add	r1, #44
    movs	r0, #1
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    movs	r5, #0
    add	r6, r2, #0
.L_loop:
    movs	r0, #2
    ldrb	r1, [r6, #8]
    orr	r0, r1
    strb	r0, [r6, #8]
    movs	r0, #32
    movs	r1, #2
    bl	InitTextCanvas
    add	r4, r5, #1
    movs	r0, #1
    str	r0, [sp, #0]
    add	r0, sp, #4
    ldr	r1, =str_timed_duel_level_6_d_7
    add	r2, r4, #0
    movs	r3, #0
    bl	F_080E2048
    movs	r0, #24
    movs	r1, #3
    movs	r2, #15
    add	r3, sp, #4
    bl	DrawText
    movs	r0, #24
    movs	r1, #2
    movs	r2, #1
    add	r3, sp, #4
    bl	DrawText
    lsl	r0, r5, #11
    ldr	r2, =VRAM + 0x4B40
    add	r0, r0, r2
    movs	r1, #0
    bl	CopyTextToBg
    add	r5, r4, #0
    cmp	r5, #4
    ble	.L_loop
    ldr	r1, =TextState
    add	r1, #44
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    movs	r3, #129
    lsl	r3, r3, #2
    add	sp, r3
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
