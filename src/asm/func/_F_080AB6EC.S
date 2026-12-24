.file "_F_080AB6EC.S"
.thumb
F_080AB6EC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #20
    mov	r9, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r1, [sp, #4]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	sl, r2
    movs	r0, #0
    str	r0, [sp, #12]
    movs	r1, #0
    str	r1, [sp, #8]
    cmp	r1, sl
    bge	.L_skip
    mov	r4, r9
    mov	r7, sl
.L_loop:
    ldr	r0, [r4, #0]
    lsl	r0, r0, #21
    lsr	r6, r0, #21
    add	r0, r6, #0
    bl	IsFusionMonster
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, [r4, #0]
    lsr	r0, r0, #11
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    ldr	r3, [sp, #12]
    add	r0, r3, r0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #12]
    b	.L_skip_3
.L_skip_2:
    ldr	r0, [r4, #0]
    lsr	r0, r0, #11
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    ldr	r1, [sp, #8]
    add	r0, r1, r0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #8]
.L_skip_3:
    add	r4, #4
    sub	r7, #1
    cmp	r7, #0
    bne	.L_loop
.L_skip:
    movs	r7, #0
    cmp	r7, sl
    bge	.L_skip_4
    ldr	r0, [sp, #0]
    add	r0, #1
    movs	r1, #1
    and	r0, r1
    lsl	r0, r0, #16
    mov	r8, r0
    mov	r2, r9
.L_loop_2:
    ldr	r1, [r2, #0]
    lsl	r0, r1, #13
    lsr	r5, r0, #24
    lsl	r1, r1, #21
    lsr	r6, r1, #21
    mov	r3, r8
    lsr	r0, r3, #16
    add	r1, r6, #0
    str	r2, [sp, #16]
    bl	GetCardLocationInList
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r2, [sp, #16]
    cmp	r4, r5
    bcc	.L_skip_5
    add	r2, #4
    add	r7, #1
    cmp	r7, sl
    blt	.L_loop_2
.L_skip_4:
    ldr	r0, =CardListData
    ldr	r1, =0x0000E189
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #28
    cmp	r0, #1
    bne	.L_skip_6
    ldr	r3, [sp, #0]
    cmp	r3, #1
    bne	.L_skip_7
    movs	r7, #0
    cmp	r7, sl
    bge	.L_skip_8
.L_loop_4:
    mov	r1, r9
    ldr	r0, [r1, #0]
    lsl	r0, r0, #21
    lsr	r6, r0, #21
    movs	r0, #1
    add	r1, r6, #0
    bl	GetCardLocationInList
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    movs	r0, #0
    add	r1, r6, #0
    bl	GetCardLocationInList
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    mov	r3, r9
    ldr	r0, [r3, #0]
    lsr	r0, r0, #11
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r0, r5, r0
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    add	r0, r6, #0
    bl	CountSameNameCards
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    cmp	r4, r5
    bcc	.L_skip_9
    movs	r4, #0
    cmp	r4, r8
    bge	.L_skip_10
.L_loop_3:
    add	r0, r6, #0
    add	r1, r4, #0
    bl	GetNthSameNameCard
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	GetCardLocationInList
    add	r0, r5, r0
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    add	r4, #1
    cmp	r4, r8
    blt	.L_loop_3
.L_skip_10:
    cmp	r5, #3
    bhi	.L_skip_11
    movs	r0, #4
    add	r9, r0
    add	r7, #1
    cmp	r7, sl
    blt	.L_loop_4
.L_skip_8:
    ldr	r2, =CardListData
    ldr	r3, =CardListData_unk_E194
    add	r1, r2, r3
    add	r3, #2
    add	r0, r2, r3
    ldrb	r0, [r0, #0]
    ldrb	r1, [r1, #0]
    add	r0, r0, r1
    ldr	r1, [sp, #12]
    add	r0, r0, r1
    cmp	r0, #98
    bgt	.L_skip_11
    ldr	r3, [sp, #4]
    cmp	r3, #0
    beq	.L_skip_7
    ldr	r1, =CardListData_unk_E195
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    ldr	r3, [sp, #8]
    add	r0, r0, r3
    cmp	r0, #14
    ble	.L_skip_7
    b	.L_skip_11
    .ltorg
.L_skip_5:
    movs	r0, #1
    b	.L_skip_12
.L_skip_9:
    movs	r0, #1
    b	.L_skip_12
.L_skip_11:
    movs	r0, #2
.L_skip_12:
    bl	ShowCardListMessage
.L_skip_6:
    movs	r0, #0
    b	.L_skip_13
.L_skip_7:
    movs	r0, #1
.L_skip_13:
    add	sp, #20
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
