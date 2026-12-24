.file "_F_080B2BC0.S"
.thumb
F_080B2BC0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    ldr	r0, =CardListData
    mov	sl, r0
    movs	r1, #5
    mov	r9, r1
    movs	r6, #29
    ldr	r0, =CardListScreen
    ldr	r2, =CardListScreen_unk_180C_0
    add	r1, r0, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #27
    lsr	r1, r1, #28
    add	r3, r0, #0
    cmp	r1, #1
    beq	.L_skip
    cmp	r1, #1
    blt	.L_skip_2
    cmp	r1, #3
    bgt	.L_skip_2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r6, #14
.L_skip_2:
    ldr	r0, =0x00001804
    add	r0, r0, r3
    ldrb	r1, [r0, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    mov	r9, r0
.L_skip_4:
    ldr	r0, =CardListHalf_unk_70C0_0
    add	r0, sl
    ldr	r0, [r0, #0]
    lsl	r2, r0, #12
    lsr	r0, r2, #24
    lsl	r0, r0, #1
    movs	r1, #150
    lsl	r1, r1, #5
    add	r1, sl
    add	r0, r1, r0
    ldrh	r0, [r0, #0]
    cmp	r9, r0
    bls	.L_skip_5
    lsr	r0, r2, #24
    lsl	r0, r0, #1
    add	r0, r1, r0
    ldrh	r0, [r0, #0]
    mov	r9, r0
.L_skip_5:
    movs	r1, #144
    lsl	r1, r1, #4
    add	r4, r3, r1
    movs	r5, #0
    movs	r2, #0
    str	r2, [sp, #0]
    lsl	r0, r6, #1
    mov	r8, r0
    movs	r0, #32
    sub	r0, r0, r6
    lsl	r7, r0, #1
.L_loop_3:
    cmp	r5, r9
    blt	.L_skip_6
    add	r0, r4, #0
    mov	r1, r8
    bl	CallsFastClearMemory
    add	r4, #64
    add	r0, r4, #0
    mov	r1, r8
    bl	CallsFastClearMemory
    add	r4, #64
    add	r2, r5, #1
    b	.L_skip_7
    .ltorg
.L_skip_6:
    ldr	r1, =CardListScreen + 0x1804
    ldr	r0, [r1, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    add	r0, r5, r0
    movs	r1, #6
    bl	__modsi3
    movs	r1, #58
    mul	r0, r1
    movs	r2, #161
    lsl	r2, r2, #1
    add	r1, r0, r2
    add	r2, r5, #1
    cmp	r6, #0
    beq	.L_skip_8
    add	r0, r6, #0
.L_loop:
    strh	r1, [r4, #0]
    add	r1, #1
    add	r4, #2
    sub	r0, #1
    cmp	r0, #0
    bne	.L_loop
.L_skip_8:
    add	r0, r1, #0
    add	r0, #29
    sub	r1, r0, r6
    add	r4, r4, r7
    cmp	r6, #0
    beq	.L_skip_9
    add	r0, r6, #0
.L_loop_2:
    strh	r1, [r4, #0]
    add	r1, #1
    add	r4, #2
    sub	r0, #1
    cmp	r0, #0
    bne	.L_loop_2
.L_skip_9:
    add	r4, r4, r7
.L_skip_7:
    add	r5, r2, #0
    cmp	r5, #4
    ble	.L_loop_3
    ldr	r0, =CardListHalf_unk_70C0_0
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
    bne	.L_skip_10
    ldr	r4, =CardListScreen + 0x800
    movs	r0, #128
    lsl	r0, r0, #2
    add	r4, r4, r0
    movs	r1, #219
    lsl	r1, r1, #1
    cmp	r6, #0
    beq	.L_skip_11
    add	r0, r6, #0
.L_loop_4:
    strh	r1, [r4, #0]
    add	r1, #1
    add	r4, #2
    sub	r0, #1
    cmp	r0, #0
    bne	.L_loop_4
.L_skip_11:
    add	r0, r1, #0
    add	r0, #29
    sub	r1, r0, r6
    movs	r0, #32
    sub	r0, r0, r6
    lsl	r0, r0, #1
    add	r4, r4, r0
    cmp	r6, #0
    beq	.L_skip_10
    add	r0, r6, #0
.L_loop_5:
    strh	r1, [r4, #0]
    add	r1, #1
    add	r4, #2
    sub	r0, #1
    cmp	r0, #0
    bne	.L_loop_5
.L_skip_10:
    movs	r0, #242
    lsl	r0, r0, #1
    add	r1, r2, r0
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r0, =CopyCardListMaps+1
    str	r0, [r1, #0]
.L_skip_3:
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
