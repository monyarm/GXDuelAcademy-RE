.file "_F_080B3480.S"
.thumb
F_080B3480:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r4, =0xFFFFD474
    add	sp, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	sl, r0
    lsl	r1, r1, #16
    lsr	r7, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r0, #174
    lsl	r0, r0, #6
    add	r0, sp
    str	r2, [r0, #0]
    ldr	r0, =CARD_LIST_HALF_SIZE
    mov	r2, sl
    mul	r2, r0
    ldr	r1, =CardListData
    add	r3, r2, r1
    ldr	r4, =0x00002B84
    add	r4, sp
    str	r3, [r4, #0]
    ldr	r5, =0x000070C0
    add	r0, r3, r5
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    add	r0, r0, r2
    movs	r2, #150
    lsl	r2, r2, #5
    add	r1, r1, r2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =CardListScreen
    ldr	r3, =CardListScreen_draw_empty_text
    add	r0, r0, r3
    ldr	r1, [r0, #0]
    mov	r0, sl
    bl	CallFunctionBxR1
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r0, =CardListScreen
    mov	r4, sl
    lsl	r1, r4, #2
    add	r0, r1, r0
.L_loop:
    ldr	r5, =0x00001804
    add	r2, r0, r5
    ldrb	r3, [r2, #0]
    lsl	r0, r3, #31
    ldr	r4, =0x00002B88
    add	r4, sp
    str	r1, [r4, #0]
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #31
    neg	r0, r0
    and	r0, r3
    strb	r0, [r2, #0]
    b	.L_skip_2
    .ltorg
.L_skip_3:
    ldr	r0, [r2, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    sub	r0, r7, r0
    movs	r1, #5
    sub	r1, r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r9, r1
    mov	r5, sl
    cmp	r5, #1
    beq	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    movs	r6, #0
.L_loop_3:
    movs	r0, #58
    mov	r8, r0
.L_loop_2:
    add	r5, r7, r6
    add	r0, r5, #0
    movs	r1, #6
    bl	__modsi3
    add	r1, r0, #0
    lsl	r0, r1, #3
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r1
    lsl	r0, r0, #6
    mov	r2, sp
    add	r4, r2, r0
    cmp	r6, r9
    bge	.L_skip_6
    add	r0, r5, #1
    movs	r1, #6
    bl	__modsi3
    mov	r3, r8
    mul	r3, r0
    add	r0, r3, #0
    lsl	r0, r0, #5
    ldr	r5, =VRAM + 0xD3C0
    add	r1, r0, r5
    b	.L_skip_7
    .ltorg
.L_skip_6:
    mov	r0, r8
    mul	r0, r1
    lsl	r0, r0, #5
    ldr	r2, =VRAM + 0xD3C0
    add	r1, r0, r2
.L_skip_7:
    add	r0, r4, #0
    movs	r2, #232
    lsl	r2, r2, #3
    bl	CopyWords64
    add	r6, #1
    cmp	r6, #5
    ble	.L_loop_2
    ldr	r0, =CardListScreen
    ldr	r3, =0x00002B88
    add	r3, sp
    ldr	r3, [r3, #0]
    add	r0, r3, r0
    ldr	r4, =0x00001804
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    lsl	r1, r0, #14
    lsr	r0, r1, #20
    movs	r5, #174
    lsl	r5, r5, #6
    add	r5, sp
    ldr	r5, [r5, #0]
    cmp	r5, r0
    beq	.L_skip_8
    add	r7, r0, #0
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    lsr	r0, r1, #20
    add	r7, r0, #4
.L_skip_9:
    lsl	r2, r7, #1
    ldr	r1, =0x00002B84
    add	r1, sp
    ldr	r1, [r1, #0]
    ldr	r3, =0x000070C0
    add	r0, r1, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #5
    add	r2, r2, r0
    ldr	r3, =0x00002B84
    add	r3, sp
    ldr	r3, [r3, #0]
    ldr	r4, =0x000012E8
    add	r0, r3, r4
    add	r0, r0, r2
    ldr	r1, =CARD_LIST_HALF_SIZE
    mov	r2, sl
    mul	r2, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #2
    ldr	r1, =CardListData
    add	r0, r0, r1
    add	r5, r2, r0
    add	r0, r7, #0
    movs	r1, #6
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r0, #3
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #6
    mov	r0, sp
    add	r4, r0, r1
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_080B2FEC
    ldr	r4, =VRAM + 0xD3C0
    bl	PlaceSecondListNames
    b	.L_skip_10
    .ltorg
.L_skip_5:
    movs	r6, #0
    movs	r1, #58
    mov	r8, r1
.L_loop_4:
    add	r5, r7, r6
    add	r0, r5, #0
    movs	r1, #6
    bl	__modsi3
    add	r1, r0, #0
    lsl	r0, r1, #3
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r1
    lsl	r0, r0, #6
    mov	r2, sp
    add	r4, r2, r0
    cmp	r6, r9
    bge	.L_skip_11
    add	r0, r5, #1
    movs	r1, #6
    bl	__modsi3
    mov	r3, r8
    mul	r3, r0
    add	r0, r3, #0
    lsl	r0, r0, #5
    ldr	r5, =VRAM + 0xA840
    add	r1, r0, r5
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    mov	r0, r8
    mul	r0, r1
    lsl	r0, r0, #5
    ldr	r2, =VRAM + 0xA840
    add	r1, r0, r2
.L_skip_12:
    add	r0, r4, #0
    movs	r2, #232
    lsl	r2, r2, #3
    bl	CopyWords64
    add	r6, #1
    cmp	r6, #5
    ble	.L_loop_4
    ldr	r0, =CardListScreen
    ldr	r3, =0x00002B88
    add	r3, sp
    ldr	r3, [r3, #0]
    add	r0, r3, r0
    ldr	r4, =0x00001804
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    lsl	r1, r0, #14
    lsr	r0, r1, #20
    movs	r5, #174
    lsl	r5, r5, #6
    add	r5, sp
    ldr	r5, [r5, #0]
    cmp	r5, r0
    beq	.L_skip_13
    add	r7, r0, #0
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    lsr	r0, r1, #20
    add	r7, r0, #4
.L_skip_14:
    lsl	r2, r7, #1
    ldr	r1, =0x00002B84
    add	r1, sp
    ldr	r1, [r1, #0]
    ldr	r3, =0x000070C0
    add	r0, r1, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #5
    add	r2, r2, r0
    ldr	r3, =0x00002B84
    add	r3, sp
    ldr	r3, [r3, #0]
    ldr	r4, =0x000012E8
    add	r0, r3, r4
    add	r0, r0, r2
    ldr	r1, =CARD_LIST_HALF_SIZE
    mov	r2, sl
    mul	r2, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #2
    ldr	r1, =CardListData
    add	r0, r0, r1
    add	r5, r2, r0
    add	r0, r7, #0
    movs	r1, #6
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r0, #3
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #6
    mov	r0, sp
    add	r4, r0, r1
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_080B2FEC
    bl	PlaceFirstListNames
    ldr	r4, =VRAM + 0xA840
.L_skip_10:
    movs	r2, #174
    lsl	r2, r2, #6
    add	r0, r4, #0
    mov	r1, sp
    bl	CopyWords64
    bl	CopyCardListMaps
.L_skip_2:
    ldr	r3, =0x00002B8C
    add	sp, r3
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
