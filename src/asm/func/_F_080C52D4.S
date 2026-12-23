.file "_F_080C52D4.S"
.thumb
F_080C52D4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    ldr	r1, =SaveData
    lsl	r0, r7, #3
    add	r0, r0, r7
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r2, =0x00004B08
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #25
    mov	sl, r0
    movs	r3, #0
    mov	r8, r3
    add	r2, r1, #0
    cmp	r8, sl
    bge	.L_skip
    movs	r0, #198
    add	r1, r7, #0
    mul	r1, r0
    mov	r9, r1
.L_loop:
    ldr	r3, =0x00003858
    add	r0, r2, r3
    add	r0, r9
    ldrh	r6, [r0, #0]
    add	r0, r6, #0
    bl	F_080C07CC
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    cmp	r5, #0
    beq	.L_skip_2
    add	r0, r7, #0
    add	r1, r6, #0
    bl	CountCardInMainDeck
    add	r4, r0, #0
    add	r0, r7, #0
    add	r1, r6, #0
    bl	CountCardInSideDeck
    add	r4, r4, r0
    lsl	r4, r4, #16
    lsr	r0, r4, #16
    cmp	r5, #2
    beq	.L_skip_3
    cmp	r5, #2
    bgt	.L_skip_4
    cmp	r5, #1
    beq	.L_skip_5
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    cmp	r5, #3
    beq	.L_skip_6
    b	.L_skip_2
.L_skip_3:
    cmp	r0, #1
    bls	.L_skip_2
.L_skip_5:
    movs	r0, #1
    b	.L_return
.L_skip_6:
    cmp	r0, #2
    bhi	.L_skip_5
.L_skip_2:
    movs	r0, #2
    add	r9, r0
    movs	r1, #1
    add	r8, r1
    ldr	r2, =SaveData
    cmp	r8, sl
    blt	.L_loop
.L_skip:
    lsl	r0, r7, #3
    add	r1, r0, r7
    lsl	r1, r1, #2
    add	r1, r1, r2
    ldr	r3, =0x00004B08
    add	r1, r1, r3
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #21
    lsr	r1, r1, #28
    mov	sl, r1
    movs	r1, #0
    mov	r8, r1
    mov	r9, r0
    cmp	r8, sl
    bge	.L_skip_7
    movs	r0, #198
    add	r4, r7, #0
    mul	r4, r0
.L_loop_2:
    ldr	r3, =UnkRam_02003E88 - SaveData
    add	r0, r2, r3
    add	r0, r4, r0
    ldrh	r6, [r0, #0]
    add	r0, r6, #0
    bl	F_080C07CC
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    cmp	r5, #0
    beq	.L_skip_8
    add	r0, r7, #0
    add	r1, r6, #0
    bl	CountCardInSideDeck
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r5, #2
    beq	.L_skip_9
    cmp	r5, #2
    bgt	.L_skip_10
    cmp	r5, #1
    beq	.L_skip_5
    b	.L_skip_8
    .ltorg
.L_skip_10:
    cmp	r5, #3
    beq	.L_skip_11
    b	.L_skip_8
.L_skip_9:
    cmp	r0, #1
    bls	.L_skip_8
    b	.L_skip_5
.L_skip_11:
    cmp	r0, #2
    bhi	.L_skip_5
.L_skip_8:
    add	r4, #2
    movs	r0, #1
    add	r8, r0
    ldr	r2, =SaveData
    cmp	r8, sl
    blt	.L_loop_2
.L_skip_7:
    mov	r1, r9
    add	r0, r1, r7
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r3, =0x00004B08
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #25
    mov	sl, r0
    movs	r0, #0
    mov	r8, r0
    cmp	r8, sl
    bge	.L_skip_12
    ldr	r1, =UnkRam_020044B8 - SaveData
    add	r0, r2, r1
    movs	r1, #198
    mul	r1, r7
    add	r4, r1, r0
.L_loop_3:
    ldrh	r6, [r4, #0]
    add	r0, r6, #0
    bl	F_080C07CC
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    cmp	r5, #0
    beq	.L_skip_13
    add	r0, r7, #0
    add	r1, r6, #0
    bl	CountCardInFusionDeck
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r5, #2
    beq	.L_skip_14
    cmp	r5, #2
    bgt	.L_skip_15
    cmp	r5, #1
    beq	.L_skip_5
    b	.L_skip_13
    .ltorg
.L_skip_15:
    cmp	r5, #3
    beq	.L_skip_16
    b	.L_skip_13
.L_skip_14:
    cmp	r0, #1
    bls	.L_skip_13
    b	.L_skip_5
.L_skip_16:
    cmp	r0, #2
    bls	.L_skip_13
    b	.L_skip_5
.L_skip_13:
    add	r4, #2
    movs	r2, #1
    add	r8, r2
    cmp	r8, sl
    blt	.L_loop_3
.L_skip_12:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
