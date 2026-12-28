.file "drawQuestionBoxColumn.S"
.thumb
DrawQuestionBoxColumn:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    ldr	r4, [sp, #48]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	sl, r1
    lsl	r2, r2, #24
    lsr	r5, r2, #24
    lsl	r3, r3, #24
    lsr	r0, r3, #24
    str	r0, [sp, #4]
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    mov	r8, r4
    lsr	r3, r3, #27
    str	r3, [sp, #8]
    movs	r4, #4
    movs	r6, #0
.L_loop_2:
    ldr	r0, [sp, #8]
    add	r1, r4, #0
    bl	__udivsi3
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	r9, r0
    cmp	r0, #0
    beq	.L_skip
    mov	r3, r9
.L_loop:
    cmp	r6, #0
    bne	.L_skip_2
    mov	r2, r8
    add	r6, r4, #0
    b	.L_skip_3
.L_skip_2:
    ldr	r1, [sp, #4]
    lsr	r0, r1, #3
    add	r6, r6, r4
    cmp	r6, r0
    bne	.L_skip_4
    ldr	r1, =DuelFieldState
    sub	r0, r4, #2
    ldrb	r1, [r1, #25]
    sub	r0, r1, r0
    lsl	r0, r0, #5
    add	r0, r8
    b	.L_skip_5
    .ltorg
.L_skip_4:
    mov	r0, r8
    add	r0, #32
.L_skip_5:
    lsl	r0, r0, #16
    lsr	r2, r0, #16
.L_skip_3:
    cmp	r4, #2
    beq	.L_skip_6
    cmp	r4, #2
    bgt	.L_skip_7
    cmp	r4, #1
    beq	.L_skip_8
    b	.L_skip_9
.L_skip_7:
    cmp	r4, #4
    bne	.L_skip_9
    cmp	r5, #2
    beq	.L_skip_10
    cmp	r5, #2
    bgt	.L_skip_11
    cmp	r5, #1
    beq	.L_skip_12
    b	.L_skip_9
.L_skip_11:
    cmp	r5, #4
    bne	.L_skip_9
    movs	r7, #128
    b	.L_skip_9
.L_skip_10:
    ldr	r7, =0x00008080
    b	.L_skip_9
    .ltorg
.L_skip_12:
    ldr	r7, =0x00008040
    b	.L_skip_9
    .ltorg
.L_skip_6:
    cmp	r5, #2
    beq	.L_skip_13
    cmp	r5, #2
    bgt	.L_skip_14
    cmp	r5, #1
    beq	.L_skip_15
    b	.L_skip_9
.L_skip_14:
    cmp	r5, #4
    bne	.L_skip_9
    movs	r7, #129
    lsl	r7, r7, #7
    b	.L_skip_9
.L_skip_13:
    movs	r7, #64
    b	.L_skip_9
.L_skip_15:
    movs	r7, #128
    lsl	r7, r7, #8
    b	.L_skip_9
.L_skip_8:
    cmp	r5, #2
    beq	.L_skip_16
    cmp	r5, #2
    bgt	.L_skip_17
    cmp	r5, #1
    beq	.L_skip_18
    b	.L_skip_9
.L_skip_17:
    cmp	r5, #4
    bne	.L_skip_9
    ldr	r7, =0x00004040
    b	.L_skip_9
    .ltorg
.L_skip_16:
    movs	r7, #128
    lsl	r7, r7, #7
    b	.L_skip_9
.L_skip_18:
    movs	r7, #0
.L_skip_9:
    mov	r1, sl
    lsl	r0, r1, #16
    ldr	r1, [sp, #0]
    orr	r0, r1
    lsl	r1, r7, #16
    lsr	r1, r1, #16
    str	r3, [sp, #12]
    bl	AddOamEntry
    lsl	r0, r4, #3
    add	r0, sl
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	sl, r0
    lsl	r0, r6, #24
    lsr	r6, r0, #24
    ldr	r3, [sp, #12]
    sub	r3, #1
    cmp	r3, #0
    bne	.L_loop
.L_skip:
    mov	r0, r9
    mul	r0, r4
    ldr	r1, [sp, #8]
    cmp	r1, r0
    ble	.L_skip_19
    sub	r0, r1, r0
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    str	r0, [sp, #8]
    lsr	r4, r4, #1
    cmp	r4, #0
    beq	.L_skip_19
    b	.L_loop_2
.L_skip_19:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
