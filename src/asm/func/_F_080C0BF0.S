.file "_F_080C0BF0.S"
.thumb
F_080C0BF0:
    push	{r4, r5, r6, r7, lr}
    ldr	r6, =CardListData
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_menu_entries
    add	r3, r1, r0
    movs	r0, #5
    str	r0, [r3, #0]
    movs	r2, #0
    ldr	r4, =CardListHalf_unk_70BE_0
    add	r0, r6, r4
    add	r7, r1, #0
    ldrh	r1, [r0, #0]
    cmp	r2, r1
    bge	.L_skip
    add	r4, r3, #0
    add	r5, r0, #0
    add	r3, r6, #0
    movs	r6, #2
.L_loop:
    ldr	r0, [r3, #0]
    lsl	r1, r0, #13
    lsr	r1, r1, #24
    lsl	r0, r0, #11
    lsr	r0, r0, #30
    cmp	r1, r0
    ble	.L_skip_2
    ldr	r0, [r4, #0]
    orr	r0, r6
    str	r0, [r4, #0]
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r3, #4
    add	r2, #1
    ldrh	r0, [r5, #0]
    cmp	r2, r0
    blt	.L_loop
.L_skip:
    ldr	r1, =0x0000181C
    add	r0, r7, r1
    movs	r2, #193
    lsl	r2, r2, #5
    add	r4, r7, r2
    ldrb	r3, [r4, #0]
    lsl	r1, r3, #27
    lsr	r1, r1, #27
    ldr	r3, [r0, #0]
    add	r0, r3, #0
    lsr	r0, r1
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
    movs	r2, #0
    add	r1, r4, #0
    movs	r6, #32
    neg	r6, r6
    movs	r4, #1
    movs	r5, #31
.L_loop_2:
    add	r0, r3, #0
    lsr	r0, r2
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_4
    and	r2, r5
    add	r0, r6, #0
    ldrb	r4, [r1, #0]
    and	r0, r4
    orr	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_3
    .ltorg
.L_skip_4:
    add	r2, #1
    cmp	r2, #2
    ble	.L_loop_2
.L_skip_3:
    bl	F_080C0B88
    ldr	r0, =CardListScreen
    movs	r1, #193
    lsl	r1, r1, #5
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    bl	F_080C0AA4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
