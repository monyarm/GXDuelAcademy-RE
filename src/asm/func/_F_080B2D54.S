.file "_F_080B2D54.S"
.thumb
F_080B2D54:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    ldr	r0, =CardListData + 0x70C4
    mov	sl, r0
    movs	r1, #5
    mov	r9, r1
    movs	r5, #0
    movs	r6, #29
    ldr	r0, =0x000070C5
    add	r0, sl
    movs	r1, #120
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #8
    beq	.L_skip
    cmp	r1, #24
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =CardListScreen
    ldr	r2, =CardListScreen_unk_180C_0
    add	r1, r0, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #27
    lsr	r1, r1, #28
    add	r4, r0, #0
    cmp	r1, #1
    beq	.L_skip_3
    cmp	r1, #1
    bgt	.L_skip_4
    cmp	r1, #0
    bne	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    cmp	r1, #3
    beq	.L_skip_7
    b	.L_skip_6
.L_skip_3:
    movs	r5, #15
    movs	r6, #14
    b	.L_skip_6
.L_skip_7:
    movs	r5, #10
    movs	r6, #19
.L_skip_6:
    ldr	r0, =0x00001808
    add	r0, r0, r4
    ldrb	r2, [r0, #0]
    movs	r0, #1
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_8
    lsl	r0, r2, #27
    lsr	r0, r0, #28
    mov	r9, r0
.L_skip_8:
    ldr	r0, =0x000070C0
    add	r0, sl
    ldr	r0, [r0, #0]
    lsl	r3, r0, #12
    lsr	r0, r3, #24
    lsl	r0, r0, #1
    movs	r2, #150
    lsl	r2, r2, #5
    add	r2, sl
    add	r0, r2, r0
    ldrh	r0, [r0, #0]
    cmp	r9, r0
    bls	.L_skip_9
    lsr	r0, r3, #24
    lsl	r0, r0, #1
    add	r0, r2, r0
    ldrh	r0, [r0, #0]
    mov	r9, r0
.L_skip_9:
    movs	r1, #128
    lsl	r1, r1, #4
    add	r4, r4, r1
    lsl	r0, r5, #1
    movs	r1, #128
    lsl	r1, r1, #1
    add	r1, r0, r1
    add	r4, r1, r4
    movs	r5, #0
    str	r0, [sp, #0]
    lsl	r2, r6, #1
    mov	r8, r2
    movs	r0, #32
    sub	r0, r0, r6
    lsl	r7, r0, #1
.L_loop_3:
    cmp	r5, r9
    blt	.L_skip_10
    add	r0, r4, #0
    mov	r1, r8
    bl	CallsFastClearMemory
    add	r4, #64
    add	r0, r4, #0
    mov	r1, r8
    bl	CallsFastClearMemory
    add	r4, #64
    add	r2, r5, #1
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldr	r1, =CardListScreen + 0x1808
    ldr	r0, [r1, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    add	r0, r5, r0
    movs	r1, #6
    bl	__modsi3
    movs	r1, #58
    mul	r0, r1
    ldr	r2, =0x0000029E
    add	r1, r0, r2
    add	r2, r5, #1
    cmp	r6, #0
    beq	.L_skip_12
    add	r0, r6, #0
.L_loop:
    strh	r1, [r4, #0]
    add	r1, #1
    add	r4, #2
    sub	r0, #1
    cmp	r0, #0
    bne	.L_loop
.L_skip_12:
    add	r0, r1, #0
    add	r0, #29
    sub	r1, r0, r6
    add	r4, r4, r7
    cmp	r6, #0
    beq	.L_skip_13
    add	r0, r6, #0
.L_loop_2:
    strh	r1, [r4, #0]
    add	r1, #1
    add	r4, #2
    sub	r0, #1
    cmp	r0, #0
    bne	.L_loop_2
.L_skip_13:
    add	r4, r4, r7
.L_skip_11:
    add	r5, r2, #0
    cmp	r5, #4
    ble	.L_loop_3
    ldr	r0, =0x000070C0
    add	r0, sl
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    movs	r1, #150
    lsl	r1, r1, #5
    add	r1, sl
    add	r1, r1, r0
    ldrh	r0, [r1, #0]
    ldr	r2, =SysState
    cmp	r0, #0
    bne	.L_skip_14
    ldr	r4, =CardListScreen + 0x800
    movs	r0, #128
    lsl	r0, r0, #2
    ldr	r1, [sp, #0]
    add	r0, r1, r0
    add	r4, r0, r4
    ldr	r1, =0x00000312
    cmp	r6, #0
    beq	.L_skip_15
    add	r0, r6, #0
.L_loop_4:
    strh	r1, [r4, #0]
    add	r1, #1
    add	r4, #2
    sub	r0, #1
    cmp	r0, #0
    bne	.L_loop_4
.L_skip_15:
    add	r0, r1, #0
    add	r0, #29
    sub	r1, r0, r6
    movs	r0, #32
    sub	r0, r0, r6
    lsl	r0, r0, #1
    add	r4, r4, r0
    cmp	r6, #0
    beq	.L_skip_14
    add	r0, r6, #0
.L_loop_5:
    strh	r1, [r4, #0]
    add	r1, #1
    add	r4, #2
    sub	r0, #1
    cmp	r0, #0
    bne	.L_loop_5
.L_skip_14:
    movs	r0, #242
    lsl	r0, r0, #1
    add	r1, r2, r0
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r0, =CopyCardListMaps+1
    str	r0, [r1, #0]
.L_skip_2:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
