.file "_F_0801CE1C.S"
.thumb
F_0801CE1C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #20
    ldr	r3, =ActionQueue
    ldrb	r7, [r3, #2]
    str	r7, [sp, #4]
    lsr	r0, r7, #7
    str	r0, [sp, #8]
    movs	r2, #127
    and	r2, r7
    ldrh	r1, [r3, #2]
    lsr	r1, r1, #8
    mov	r8, r1
    mov	r4, r8
    str	r4, [sp, #12]
    ldrh	r1, [r3, #4]
    movs	r0, #128
    lsl	r0, r0, #8
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #31
    mov	ip, r0
    movs	r0, #252
    lsl	r0, r0, #2
    and	r0, r1
    lsr	r5, r0, #4
    str	r5, [sp, #16]
    movs	r0, #4
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #18
    mov	sl, r0
    mov	r9, sl
    ldr	r1, =ActionQueue + ActionQueue_step
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #25
    lsr	r0, r0, #25
    cmp	r0, #1
    bne	.L_skip
    ldr	r1, =DuelState
    movs	r0, #16
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    movs	r2, #145
    lsl	r2, r2, #4
    add	r1, r3, r2
    movs	r0, #33
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r6, =Duelist
    movs	r0, #11
    mov	r1, ip
    mul	r1, r0
    add	r0, r1, #0
    add	r0, r5, r0
    ldr	r4, =TargetSelect - Duelist
    add	r1, r6, r4
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    bne	.L_skip_5
    strb	r7, [r0, #0]
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    ldr	r0, =DUELIST_SIZE
    ldr	r1, [sp, #8]
    mul	r0, r1
    add	r3, r3, r0
    add	r3, r3, r6
    ldr	r0, =0xFFFF8000
    ldrh	r2, [r3, #36]
    and	r0, r2
    mov	r1, r8
    orr	r0, r1
    strh	r0, [r3, #36]
    movs	r6, #1
    mov	r2, ip
    and	r6, r2
    lsl	r0, r6, #7
    movs	r1, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    and	r0, r4
    lsl	r0, r0, #12
    ldr	r1, [r3, #48]
    ldr	r2, =0xFFF00FFF
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #48]
    and	r5, r4
    lsl	r1, r5, #4
    ldr	r0, =0xFFFFF00F
    ldrh	r4, [r3, #50]
    and	r0, r4
    orr	r0, r1
    strh	r0, [r3, #50]
    add	r3, #51
    mov	r0, sl
    lsl	r1, r0, #5
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r3, #0]
    and	r0, r2
    orr	r0, r1
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r3, #0]
    add	r0, r7, #0
    movs	r1, #12
    bl	ClearCardFlagAt
    mov	r4, r8
    cmp	r4, #13
    bne	.L_skip_6
    add	r0, r7, #0
    movs	r1, #12
    bl	SetCardFlagAt
.L_skip_6:
    ldr	r0, [sp, #4]
    movs	r1, #8
    bl	SetCardFlagAt
    ldr	r0, [sp, #4]
    bl	RefreshCardStats
    movs	r1, #2
    neg	r1, r1
    ldr	r0, [sp, #0]
    and	r0, r1
    orr	r0, r6
    sub	r1, #253
    and	r0, r1
    ldr	r1, [sp, #16]
    lsl	r2, r1, #8
    ldr	r1, =0xFFFFC0FF
    and	r0, r1
    orr	r0, r2
    mov	r2, r9
    movs	r4, #1
    and	r2, r4
    lsl	r2, r2, #14
    ldr	r1, =0xFFFFBFFF
    and	r0, r1
    orr	r0, r2
    movs	r1, #128
    lsl	r1, r1, #8
    orr	r0, r1
    str	r0, [sp, #0]
    ldr	r0, [sp, #12]
    mov	r1, sp
    bl	ShowTokenPutDown
    ldr	r4, =ActionQueue + ActionQueue_step
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #25
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    movs	r0, #128
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    b	.L_skip_3
    .ltorg
.L_skip_5:
    movs	r0, #145
    lsl	r0, r0, #4
    add	r1, r3, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
.L_skip_4:
    strb	r0, [r1, #0]
.L_skip_3:
    add	sp, #20
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
