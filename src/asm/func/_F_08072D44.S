.file "_F_08072D44.S"
.thumb
F_08072D44:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    mov	r9, r0
    mov	r8, r2
    lsl	r1, r1, #16
    movs	r0, #2
    str	r0, [sp, #0]
    cmp	r1, #0
    beq	.L_skip
    movs	r2, #1
    str	r2, [sp, #0]
.L_skip:
    ldr	r0, =table_17D621C + 0x1B0
    bl	Adds4RegistersInStackAndReturns
    movs	r4, #255
    mov	sl, r4
    movs	r3, #1
    neg	r3, r3
    movs	r6, #0
    ldr	r0, [sp, #0]
    cmp	r6, r0
    bge	.L_skip_2
.L_loop_2:
    movs	r7, #0
    add	r5, r6, #1
    movs	r2, #11
    mul	r6, r2
.L_loop:
    add	r0, r7, r6
    ldr	r4, =PlayerDuelData
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_3
    cmp	r4, r8
    beq	.L_skip_3
    mov	r0, r9
    add	r1, r4, #0
    str	r3, [sp, #4]
    bl	F_080616B8
    ldr	r3, [sp, #4]
    cmp	r0, #0
    beq	.L_skip_3
    add	r0, r4, #0
    movs	r1, #10
    bl	F_0800E158
    lsl	r0, r0, #16
    ldr	r3, [sp, #4]
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r0, =UnkRam_02022278
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    cmp	r3, r1
    bge	.L_skip_3
    mov	sl, r4
    add	r3, r1, #0
.L_skip_3:
    add	r7, #1
    cmp	r7, #4
    ble	.L_loop
    add	r6, r5, #0
    ldr	r2, [sp, #0]
    cmp	r6, r2
    blt	.L_loop_2
.L_skip_2:
    mov	r4, sl
    cmp	r4, #255
    bne	.L_skip_4
    movs	r3, #1
    neg	r3, r3
    movs	r6, #0
    ldr	r0, [sp, #0]
    cmp	r6, r0
    bge	.L_skip_5
.L_loop_4:
    movs	r7, #0
    add	r5, r6, #1
    movs	r2, #11
    mul	r6, r2
.L_loop_3:
    add	r0, r7, r6
    ldr	r4, =PlayerDuelData
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_6
    cmp	r4, r8
    beq	.L_skip_6
    mov	r0, r9
    add	r1, r4, #0
    str	r3, [sp, #4]
    bl	F_080616B8
    ldr	r3, [sp, #4]
    cmp	r0, #0
    beq	.L_skip_6
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r0, =UnkRam_02022278
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    cmp	r3, r1
    bge	.L_skip_6
    mov	sl, r4
    add	r3, r1, #0
.L_skip_6:
    add	r7, #1
    cmp	r7, #4
    ble	.L_loop_3
    add	r6, r5, #0
    ldr	r2, [sp, #0]
    cmp	r6, r2
    blt	.L_loop_4
.L_skip_5:
    mov	r4, sl
    cmp	r4, #255
    beq	.L_skip_7
.L_skip_4:
    mov	r0, sl
    b	.L_skip_8
    .ltorg
.L_loop_5:
    add	r0, r4, #0
    b	.L_skip_8
.L_skip_7:
    movs	r6, #0
    ldr	r0, [sp, #0]
    cmp	r6, r0
    bge	.L_skip_9
    ldr	r2, =PlayerDuelData
    mov	sl, r2
.L_loop_7:
    movs	r7, #0
    movs	r0, #11
    add	r1, r6, #0
    mul	r1, r0
    ldr	r0, =TargetSelect - PlayerDuelData
    add	r0, sl
    add	r5, r1, r0
.L_loop_6:
    ldrb	r4, [r5, #0]
    cmp	r4, #255
    beq	.L_skip_10
    cmp	r4, r8
    beq	.L_skip_10
    mov	r0, r9
    add	r1, r4, #0
    bl	F_080616B8
    cmp	r0, #0
    bne	.L_loop_5
.L_skip_10:
    add	r5, #1
    add	r7, #1
    cmp	r7, #4
    ble	.L_loop_6
    add	r6, #1
    ldr	r4, [sp, #0]
    cmp	r6, r4
    blt	.L_loop_7
.L_skip_9:
    movs	r0, #255
.L_skip_8:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
