.file "_F_080B002C.S"
.thumb
F_080B002C:
    push	{r4, r5, r6, r7, lr}
    ldr	r5, =CardListScreen
    ldr	r0, =CardListScreen_scroll
    add	r1, r5, r0
    movs	r2, #1
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    add	r6, r5, #0
    cmp	r0, #0
    beq	.L_skip
    b	.L_return
.L_skip:
    ldr	r3, =CardListScreen_scroll + 0x4
    add	r1, r5, r3
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    b	.L_return
.L_skip_2:
    ldr	r0, =0x000018D8
    add	r4, r5, r0
    add	r0, r2, #0
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_return
.L_skip_3:
    ldrh	r2, [r4, #0]
    lsr	r1, r2, #7
    add	r1, #1
    lsl	r1, r1, #7
    movs	r0, #127
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #0]
    lsl	r2, r0, #16
    lsr	r1, r2, #23
    add	r3, #210
    add	r7, r5, r3
    ldrb	r3, [r7, #0]
    lsl	r0, r3, #3
    cmp	r1, r0
    blt	.L_skip_4
    ldr	r4, =VRAM + 0x140C
    movs	r2, #6
    movs	r3, #0
    add	r1, r4, #0
    add	r1, #52
    add	r0, r4, #0
    sub	r0, #12
.L_loop:
    strh	r3, [r0, #0]
    strh	r3, [r1, #0]
    add	r1, #2
    add	r0, #2
    sub	r2, #1
    cmp	r2, #0
    bgt	.L_loop
    movs	r2, #0
    movs	r0, #129
    lsl	r0, r0, #1
    add	r5, r0, #0
    add	r3, r4, #0
    add	r3, #64
    add	r1, r4, #0
.L_loop_2:
    add	r0, r2, #0
    add	r0, #194
    strh	r0, [r1, #0]
    add	r0, r2, r5
    strh	r0, [r3, #0]
    add	r3, #2
    add	r1, #2
    add	r2, #1
    cmp	r2, #24
    ble	.L_loop_2
    ldr	r2, =0x000018D8
    add	r1, r6, r2
    movs	r0, #127
    ldrh	r3, [r1, #0]
    and	r0, r3
    strh	r0, [r1, #0]
    movs	r2, #6
    movs	r3, #0
    movs	r4, #160
    lsl	r4, r4, #5
    add	r0, r6, r4
    movs	r5, #162
    lsl	r5, r5, #5
    add	r1, r6, r5
.L_loop_3:
    strh	r3, [r0, #0]
    strh	r3, [r1, #0]
    add	r0, #2
    add	r1, #2
    sub	r2, #1
    cmp	r2, #0
    bgt	.L_loop_3
    movs	r2, #0
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_bg_maps + 0x140C
    add	r3, r0, r1
    movs	r5, #129
    lsl	r5, r5, #1
    add	r4, r5, #0
    ldr	r5, =CardListScreen_bg_maps + 0x144C
    add	r1, r0, r5
.L_loop_4:
    add	r0, r2, #0
    add	r0, #194
    strh	r0, [r3, #0]
    add	r0, r2, r4
    strh	r0, [r1, #0]
    add	r3, #2
    add	r1, #2
    add	r2, #1
    cmp	r2, #24
    ble	.L_loop_4
    b	.L_return
    .ltorg
.L_skip_4:
    ldrb	r3, [r4, #0]
    lsl	r0, r3, #25
    lsr	r1, r2, #26
    lsr	r0, r0, #26
    cmp	r1, r0
    beq	.L_return
    lsl	r1, r1, #1
    movs	r0, #127
    neg	r0, r0
    and	r0, r3
    orr	r0, r1
    strb	r0, [r4, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #26
    add	r0, #25
    ldr	r1, =0x00000206
    add	r4, r0, r1
    movs	r1, #31
    and	r4, r1
    movs	r2, #128
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r4, r1
    ldrb	r1, [r7, #0]
    bl	__modsi3
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    lsl	r0, r4, #1
    movs	r1, #128
    lsl	r1, r1, #5
    add	r2, r5, r1
    add	r0, r0, r2
    add	r1, r3, #0
    add	r1, #194
    strh	r1, [r0, #0]
    add	r4, #32
    lsl	r4, r4, #1
    add	r4, r4, r2
    movs	r2, #129
    lsl	r2, r2, #1
    add	r0, r3, r2
    strh	r0, [r4, #0]
    ldr	r0, =SysState
    movs	r3, #242
    lsl	r3, r3, #1
    add	r1, r0, r3
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_return
    ldr	r0, =CopyCardListMaps+1
    str	r0, [r1, #0]
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
