.file "_F_0806B79C.S"
.thumb
F_0806B79C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    add	r1, r0, #0
    str	r2, [sp, #0]
    movs	r6, #0
    movs	r5, #0
    cmp	r6, r2
    bge	.L_skip
    ldr	r3, =Duelist
    ldr	r0, =DUELIST_SIZE
    add	r4, r1, #0
    mul	r4, r0
    add	r2, r4, r3
    ldrb	r0, [r2, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r7, [r2, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    bge	.L_skip
    mov	sl, r4
    add	r4, r2, #0
.L_loop_3:
    lsl	r0, r6, #1
    str	r0, [sp, #8]
    add	r1, r6, #1
    mov	r9, r1
    add	r5, #1
    mov	r8, r5
    ldr	r2, =TargetSelect + TargetSelect_answer
    add	r2, r0, r2
    str	r2, [sp, #4]
.L_loop_2:
    bl	Random
    ldrb	r3, [r4, #27]
    lsr	r2, r3, #7
    movs	r1, #63
    ldrb	r5, [r4, #28]
    and	r1, r5
    lsl	r1, r1, #1
    orr	r1, r2
    bl	__modsi3
    add	r0, sl
    ldr	r7, =Duelist + Duelist_hand
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    ldr	r1, [sp, #4]
    strh	r0, [r1, #0]
    movs	r1, #0
    movs	r2, #0
    cmp	r1, r6
    bge	.L_skip_2
    ldr	r0, =TargetSelect + TargetSelect_answer
    ldr	r3, [sp, #8]
    add	r0, r3, r0
    ldrh	r3, [r0, #0]
    ldr	r5, =Duelist
    ldr	r7, =TargetSelect - Duelist + TargetSelect_answer
    add	r0, r5, r7
.L_loop:
    ldrh	r5, [r0, #0]
    cmp	r3, r5
    bne	.L_skip_3
    movs	r1, #1
.L_skip_3:
    add	r0, #2
    add	r2, #1
    cmp	r2, r6
    bge	.L_skip_2
    cmp	r1, #0
    beq	.L_loop
.L_skip_2:
    cmp	r1, #0
    bne	.L_loop_2
    mov	r6, r9
    mov	r5, r8
    ldr	r7, [sp, #0]
    cmp	r5, r7
    bge	.L_skip
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r5, r0
    blt	.L_loop_3
.L_skip:
    bl	CleanupCardActions
    cmp	r6, #0
    ble	.L_skip_4
    ldr	r0, =Duelist
    ldr	r3, =TargetSelect - Duelist + TargetSelect_answer
    add	r4, r0, r3
    add	r5, r6, #0
.L_loop_4:
    ldrh	r0, [r4, #0]
    movs	r1, #1
    movs	r2, #255
    bl	SendCardToGraveyard
    add	r4, #2
    sub	r5, #1
    cmp	r5, #0
    bne	.L_loop_4
.L_skip_4:
    bl	ProcessCardActions
    movs	r0, #1
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
