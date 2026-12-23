.file "_F_080B2254.S"
.thumb
F_080B2254:
    push	{r4, r5, r6, lr}
    movs	r2, #1
    ldr	r3, =CardListScreen
    movs	r1, #193
    lsl	r1, r1, #5
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    lsl	r4, r0, #27
    ldr	r0, =CardListScreen_menu_entries
    add	r6, r3, r0
    movs	r5, #1
.L_loop:
    lsr	r0, r4, #27
    add	r1, r0, r2
    add	r0, r1, #0
    cmp	r1, #0
    bge	.L_skip
    add	r0, #15
.L_skip:
    asr	r0, r0, #4
    lsl	r0, r0, #4
    sub	r0, r1, r0
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    ldr	r0, [r6, #0]
    lsr	r0, r1
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r1, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r2, #1
    cmp	r2, #15
    ble	.L_loop
    movs	r1, #193
    lsl	r1, r1, #5
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
