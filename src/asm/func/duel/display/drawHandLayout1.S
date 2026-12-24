.file "drawHandLayout1.S"
.thumb
DrawHandLayout1:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	r9, r0
    bl	GetCursorPlace
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #127
    add	r2, r0, #0
    and	r2, r1
    str	r2, [sp, #4]
    movs	r1, #128
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    str	r0, [sp, #8]
    ldr	r2, =Duelist
    ldr	r0, =DUELIST_SIZE
    mov	r1, r9
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r3, [r1, #27]
    lsr	r2, r3, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r5, r0, #1
    orr	r5, r2
    movs	r0, #1
    bl	IsHandRevealed
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #12]
    mov	r0, r9
    bl	ClampFirstHandCard
    cmp	r5, #10
    ble	.L_skip
    movs	r5, #10
.L_skip:
    mov	r4, r9
    cmp	r4, #0
    bne	.L_skip_2
    movs	r0, #77
    mov	r8, r0
    cmp	r5, #5
    bgt	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    movs	r1, #172
    mov	r8, r1
    movs	r2, #254
    lsl	r2, r2, #1
    str	r2, [sp, #0]
    cmp	r5, #5
    ble	.L_skip_4
.L_skip_3:
    sub	r1, r5, #1
    movs	r0, #95
    bl	__divsi3
    lsl	r0, r0, #24
    lsr	r6, r0, #24
    b	.L_skip_5
.L_skip_4:
    movs	r6, #24
.L_skip_5:
    movs	r7, #0
    cmp	r7, r5
    blt	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    ldr	r3, =DuelFieldState
    mov	sl, r3
.L_loop:
    movs	r1, #1
    mov	r4, r9
    and	r1, r4
    lsl	r1, r1, #7
    movs	r0, #15
    orr	r1, r0
    mov	r0, sl
    add	r0, #43
    add	r0, r9
    ldrb	r0, [r0, #0]
    add	r0, r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r0, r1
    bl	GetCardAtPlace
    bl	GetCardFrame
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    add	r1, r2, #0
    cmp	r4, #0
    bne	.L_skip_8
    mov	r0, sl
    add	r0, #42
    movs	r2, #126
    str	r2, [sp, #0]
    ldrb	r0, [r0, #0]
    cmp	r7, r0
    bne	.L_skip_9
    ldr	r3, =DuelFieldState + 0x29
    ldrb	r0, [r3, #0]
    cmp	r0, #0
    bne	.L_skip_9
    movs	r4, #122
    str	r4, [sp, #0]
.L_skip_9:
    ldr	r0, [sp, #0]
    sub	r0, #4
    lsl	r3, r0, #16
    mov	r0, r8
    orr	r3, r0
    ldr	r4, =0x00008080
    cmp	r1, #7
    beq	.L_skip_10
    movs	r0, #15
    and	r1, r0
    add	r0, r1, #1
    lsl	r0, r0, #12
    ldr	r2, =0x0000083A
    add	r1, r2, #0
    orr	r0, r1
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldr	r2, =0x0000083A
.L_skip_11:
    add	r0, r3, #0
    add	r1, r4, #0
    bl	AddOamEntry
    mov	r3, r8
    add	r0, r3, r6
    b	.L_skip_12
    .ltorg
.L_skip_8:
    ldr	r4, [sp, #12]
    cmp	r4, #0
    bne	.L_skip_13
    ldr	r0, [sp, #0]
    sub	r0, #12
    lsl	r3, r0, #16
    mov	r0, r8
    orr	r3, r0
    ldr	r4, =0x00008080
    cmp	r2, #7
    beq	.L_skip_14
    movs	r0, #15
    and	r0, r2
    add	r0, #1
    lsl	r0, r0, #12
    ldr	r2, =0x00000838
    add	r1, r2, #0
    orr	r0, r1
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    ldr	r2, =0x00000838
.L_skip_15:
    add	r0, r3, #0
    add	r1, r4, #0
    movs	r3, #128
    lsl	r3, r3, #6
    bl	AddFlippedOamEntry
    b	.L_skip_16
    .ltorg
.L_skip_13:
    ldr	r0, [sp, #0]
    sub	r0, #12
    lsl	r3, r0, #16
    mov	r4, r8
    orr	r3, r4
    ldr	r4, =0x00008080
    cmp	r1, #7
    beq	.L_skip_17
    movs	r0, #15
    and	r1, r0
    add	r0, r1, #1
    lsl	r0, r0, #12
    ldr	r2, =0x0000083A
    add	r1, r2, #0
    orr	r0, r1
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    b	.L_skip_18
    .ltorg
.L_skip_17:
    ldr	r2, =0x0000083A
.L_skip_18:
    add	r0, r3, #0
    add	r1, r4, #0
    movs	r3, #128
    lsl	r3, r3, #6
    bl	AddFlippedOamEntry
.L_skip_16:
    mov	r3, r8
    sub	r0, r3, r6
.L_skip_12:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    add	r7, #1
    cmp	r7, r5
    bge	.L_skip_7
    b	.L_loop
.L_skip_7:
    ldr	r2, =Duelist
    ldr	r0, =DUELIST_SIZE
    mov	r1, r9
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r4, [r1, #27]
    lsr	r2, r4, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #10
    bls	.L_skip_19
    ldr	r0, [sp, #4]
    cmp	r0, #15
    bne	.L_skip_19
    ldr	r1, [sp, #8]
    cmp	r1, r9
    bne	.L_skip_19
    ldr	r3, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r0, r3, r2
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #16
    lsr	r2, r1, #21
    movs	r0, #1
    and	r2, r0
    lsr	r7, r1, #20
    and	r7, r0
    movs	r1, #72
    mov	r4, r9
    cmp	r4, #0
    beq	.L_skip_20
    movs	r1, #78
.L_skip_20:
    movs	r0, #180
    mov	sl, r0
    mov	r4, r9
    cmp	r4, #0
    beq	.L_skip_21
    movs	r0, #185
    mov	sl, r0
.L_skip_21:
    cmp	r2, #0
    beq	.L_skip_22
    movs	r2, #253
    lsl	r2, r2, #1
    add	r0, r3, r2
    ldrh	r0, [r0, #0]
    lsr	r2, r0, #2
    movs	r0, #1
    and	r2, r0
.L_skip_22:
    cmp	r7, #0
    beq	.L_skip_23
    movs	r4, #253
    lsl	r4, r4, #1
    add	r0, r3, r4
    ldrh	r0, [r0, #0]
    lsr	r7, r0, #2
    movs	r0, #1
    and	r7, r0
.L_skip_23:
    movs	r4, #253
    lsl	r4, r4, #1
    add	r0, r3, r4
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #2
    mov	r8, r0
    movs	r0, #3
    mov	r3, r8
    and	r3, r0
    mov	r8, r3
    movs	r6, #0
    mov	r4, r9
    cmp	r4, #0
    bne	.L_skip_24
    movs	r6, #128
.L_skip_24:
    mov	r3, r8
    sub	r0, r1, r3
    lsl	r6, r6, #16
    orr	r0, r6
    movs	r1, #156
    lsl	r1, r1, #1
    add	r4, r1, #0
    add	r2, r2, r4
    movs	r3, #128
    lsl	r3, r3, #3
    add	r5, r3, #0
    orr	r2, r5
    movs	r1, #16
    bl	AddOamEntry
    mov	r0, sl
    add	r0, r8
    orr	r0, r6
    add	r4, r7, r4
    orr	r4, r5
    movs	r1, #0
    add	r2, r4, #0
    bl	AddOamEntry
.L_skip_19:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
