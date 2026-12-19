.file "_F_0801D4F4.S"
.thumb
F_0801D4F4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    ldr	r0, =UnkRam_020214E0
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #15
    ldr	r6, =PlayerDuelData
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    add	r2, r0, #0
    mul	r2, r7
    add	r2, r2, r6
    ldr	r0, =0x00002AA4
    add	r3, r2, r0
    movs	r4, #9
    neg	r4, r4
    add	r0, r4, #0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r5, #113
    neg	r5, r5
    and	r0, r5
    strb	r0, [r3, #0]
    ldr	r0, =0x00002AF0
    add	r2, r2, r0
    movs	r0, #5
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    and	r0, r4
    movs	r1, #17
    neg	r1, r1
    and	r0, r1
    sub	r1, #16
    and	r0, r1
    strb	r0, [r2, #0]
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #22
    lsr	r0, r1, #29
    cmp	r0, #0
    beq	.L_skip
    lsl	r0, r0, #4
    add	r1, r5, #0
    ldrb	r5, [r3, #0]
    and	r1, r5
    orr	r1, r0
    strb	r1, [r3, #0]
    ldr	r0, =0xFFFFFC7F
    ldrh	r1, [r3, #0]
    and	r0, r1
    strh	r0, [r3, #0]
.L_skip:
    movs	r2, #0
    mov	r8, r2
    mov	r9, r7
.L_loop_7:
    movs	r3, #1
    add	r3, r8
    mov	sl, r3
    movs	r0, #11
    mov	r1, r8
    mul	r1, r0
    ldr	r4, =PlayerDuelData
    ldr	r5, =TargetSelect - PlayerDuelData
    add	r0, r4, r5
    add	r5, r1, r0
    movs	r6, #4
.L_loop:
    ldrb	r4, [r5, #0]
    cmp	r4, #255
    beq	.L_skip_2
    add	r0, r4, #0
    movs	r1, #8
    bl	F_0800E194
    add	r0, r4, #0
    movs	r1, #12
    bl	F_0800E194
    add	r0, r4, #0
    movs	r1, #10
    bl	F_0800E194
    add	r0, r4, #0
    bl	F_0801D32C
.L_skip_2:
    add	r5, #1
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loop
    movs	r6, #5
    ldr	r7, =PlayerDuelData
    movs	r0, #11
    mov	r1, r8
    mul	r1, r0
    add	r0, r1, #0
    ldr	r2, =TargetSelect
    add	r0, r0, r2
    add	r5, r0, #5
.L_loop_2:
    ldrb	r4, [r5, #0]
    cmp	r4, #255
    beq	.L_skip_3
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r4, #7
    mov	r3, r9
    mul	r3, r1
    add	r1, r3, #0
    add	r0, r0, r1
    add	r0, r0, r7
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_4
    add	r0, r4, #0
    movs	r1, #30
    bl	F_0800E178
.L_skip_4:
    add	r0, r4, #0
    bl	F_0801D32C
.L_skip_3:
    add	r5, #1
    add	r6, #1
    cmp	r6, #10
    ble	.L_loop_2
    movs	r6, #0
    mov	r4, r9
    mov	r0, r8
    mul	r0, r4
    ldr	r5, =PlayerDuelData
    add	r0, r0, r5
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    add	r3, r5, #0
    cmp	r6, r0
    bge	.L_skip_5
    add	r7, r3, #0
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r4, r8
    mul	r4, r0
    add	r5, r4, r3
.L_loop_3:
    add	r0, r6, r4
    ldr	r2, =0x00002924
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip_6
    str	r3, [sp, #4]
    bl	F_0801D32C
    ldr	r3, [sp, #4]
.L_skip_6:
    add	r6, #1
    ldr	r0, [r5, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_3
.L_skip_5:
    movs	r6, #0
    mov	r4, r9
    mov	r0, r8
    mul	r0, r4
    add	r0, r0, r3
    ldrb	r5, [r0, #31]
    lsr	r2, r5, #3
    add	r0, #32
    movs	r1, #3
    ldrb	r0, [r0, #0]
    and	r1, r0
    lsl	r1, r1, #5
    orr	r1, r2
    cmp	r6, r1
    bge	.L_skip_7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r7, r8
    mul	r7, r0
    str	r7, [sp, #8]
    ldr	r0, =PlayerDuelData
    add	r4, r7, r0
    add	r2, r4, #0
    add	r2, #32
    add	r3, r0, #0
.L_loop_4:
    ldr	r1, [sp, #8]
    add	r0, r6, r1
    ldr	r5, =PlayerDuelData
    ldr	r7, =UnkRam_02024C74 - PlayerDuelData
    add	r1, r5, r7
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip_8
    str	r2, [sp, #0]
    str	r3, [sp, #4]
    bl	F_0801D32C
    ldr	r3, [sp, #4]
    ldr	r2, [sp, #0]
.L_skip_8:
    add	r6, #1
    ldrb	r0, [r4, #31]
    lsr	r1, r0, #3
    movs	r0, #3
    ldrb	r5, [r2, #0]
    and	r0, r5
    lsl	r0, r0, #5
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop_4
.L_skip_7:
    movs	r6, #0
    mov	r7, r9
    mov	r0, r8
    mul	r0, r7
    add	r0, r0, r3
    ldrb	r1, [r0, #27]
    lsr	r2, r1, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    cmp	r6, r1
    bge	.L_skip_9
    ldr	r7, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r5, r8
    mul	r5, r0
    add	r4, r5, r7
    add	r3, r7, #0
.L_loop_5:
    add	r0, r6, r5
    ldr	r2, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip_10
    str	r3, [sp, #4]
    bl	F_0801D32C
    ldr	r3, [sp, #4]
.L_skip_10:
    add	r6, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop_5
.L_skip_9:
    movs	r6, #0
    mov	r4, r9
    mov	r0, r8
    mul	r0, r4
    add	r0, r0, r3
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_skip_11
    ldr	r5, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r4, r8
    mul	r4, r0
    add	r7, r4, r5
    add	r3, r5, #0
.L_loop_6:
    add	r0, r6, r4
    ldr	r2, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip_12
    str	r3, [sp, #4]
    bl	F_0801D32C
    ldr	r3, [sp, #4]
.L_skip_12:
    add	r6, #1
    ldrh	r1, [r7, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_6
.L_skip_11:
    mov	r4, r9
    mov	r2, r8
    mul	r2, r4
    add	r2, r2, r3
    ldr	r5, =0x00002AA6
    add	r3, r2, r5
    movs	r7, #65
    neg	r7, r7
    add	r0, r7, #0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #127
    and	r0, r1
    strb	r0, [r3, #0]
    ldr	r4, =0x00002AA5
    add	r3, r2, r4
    movs	r5, #5
    neg	r5, r5
    add	r0, r5, #0
    ldrb	r7, [r3, #0]
    and	r0, r7
    sub	r1, #136
    and	r0, r1
    movs	r4, #17
    neg	r4, r4
    add	r1, r4, #0
    and	r0, r1
    strb	r0, [r3, #0]
    ldr	r5, =0x00002AEF
    add	r2, r2, r5
    movs	r0, #9
    neg	r0, r0
    ldrb	r7, [r2, #0]
    and	r0, r7
    strb	r0, [r2, #0]
    mov	r8, sl
    mov	r0, r8
    cmp	r0, #1
    bgt	.L_skip_13
    b	.L_loop_7
.L_skip_13:
    ldr	r1, =UnkRam_020214E0
    movs	r2, #145
    lsl	r2, r2, #4
    add	r1, r1, r2
    movs	r0, #33
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
