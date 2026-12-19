.file "effectFiberJar.S"
.thumb
EffectFiberJar:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    add	r7, r0, #0
    movs	r0, #0
    str	r0, [sp, #0]
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #128
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    movs	r5, #0
.L_loop_4:
    cmp	r5, #0
    beq	.L_skip_5
    ldrb	r3, [r7, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    movs	r4, #1
    sub	r0, r4, r0
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
.L_skip_6:
    mov	r8, r0
    add	r5, #1
    str	r5, [sp, #4]
    movs	r0, #11
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    ldr	r3, =TargetSelect
    add	r5, r0, r3
    movs	r6, #10
.L_loop:
    ldrb	r4, [r5, #0]
    cmp	r4, #255
    beq	.L_skip_7
    lsr	r1, r4, #7
    movs	r0, #1
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0x00003008
    orr	r1, r0
    add	r0, r4, #0
    bl	F_080188AC
    ldrh	r1, [r7, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    cmp	r4, r0
    bne	.L_skip_7
    movs	r2, #1
    str	r2, [sp, #0]
.L_skip_7:
    add	r5, #1
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loop
    movs	r6, #0
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r3, r8
    mul	r3, r0
    ldr	r4, =PlayerDuelData
    add	r1, r3, r4
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    add	r1, r4, #0
    mov	r9, r1
    cmp	r6, r0
    bge	.L_skip_8
    mov	sl, r9
    add	r2, r3, #0
    add	r5, r2, r1
.L_loop_2:
    add	r0, r6, r2
    ldr	r1, =0x00002824
    add	r1, sl
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    lsr	r1, r4, #7
    movs	r3, #1
    and	r1, r3
    lsl	r1, r1, #15
    ldr	r0, =0x00003008
    orr	r1, r0
    add	r0, r4, #0
    str	r2, [sp, #8]
    bl	F_080188AC
    ldrh	r1, [r7, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    ldr	r2, [sp, #8]
    cmp	r4, r0
    bne	.L_skip_9
    movs	r3, #1
    str	r3, [sp, #0]
.L_skip_9:
    add	r6, #1
    ldrb	r4, [r5, #27]
    lsr	r1, r4, #7
    movs	r0, #63
    ldrb	r3, [r5, #28]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop_2
.L_skip_8:
    movs	r6, #0
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r1, r8
    mul	r1, r0
    mov	r4, r9
    add	r0, r1, r4
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_skip_10
    ldr	r3, =PlayerDuelData
    add	r5, r1, #0
    add	r2, r5, r3
.L_loop_3:
    add	r0, r6, r5
    ldr	r4, =UnkRam_02024B74 - PlayerDuelData
    add	r1, r3, r4
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    lsr	r1, r4, #7
    movs	r0, #1
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0x00003008
    orr	r1, r0
    add	r0, r4, #0
    str	r2, [sp, #8]
    str	r3, [sp, #12]
    bl	F_080188AC
    ldrh	r1, [r7, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    ldr	r2, [sp, #8]
    ldr	r3, [sp, #12]
    cmp	r4, r0
    bne	.L_skip_11
    movs	r4, #1
    str	r4, [sp, #0]
.L_skip_11:
    add	r6, #1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_3
.L_skip_10:
    ldr	r5, [sp, #4]
    cmp	r5, #1
    bgt	.L_skip_12
    b	.L_loop_4
.L_skip_12:
    ldr	r0, [sp, #0]
    cmp	r0, #0
    bne	.L_skip_13
    ldrh	r7, [r7, #0]
    lsl	r0, r7, #23
    lsr	r0, r0, #24
    ldr	r1, =0x00003008
    bl	F_080188AC
.L_skip_13:
    movs	r0, #127
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r5, #0
.L_loop_5:
    cmp	r5, #0
    beq	.L_skip_15
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r4, r1, r0
    b	.L_skip_16
.L_skip_15:
    ldrb	r2, [r7, #0]
    lsl	r0, r2, #31
    lsr	r4, r0, #31
.L_skip_16:
    movs	r0, #36
    cmp	r4, #0
    beq	.L_skip_17
    ldr	r0, =0x00008024
.L_skip_17:
    bl	F_080220D4
    add	r0, r4, #0
    movs	r1, #5
    bl	F_0801B28C
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop_5
.L_skip_2:
    movs	r0, #0
.L_skip_14:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
