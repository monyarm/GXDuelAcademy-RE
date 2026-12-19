.file "_F_08010DE4.S"
.thumb
F_08010DE4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r7, r0, #0
    movs	r0, #0
    mov	sl, r0
    ldr	r1, =PlayerDuelData
    mov	r8, r1
.L_loop_3:
    movs	r2, #0
    mov	r9, r2
.L_loop_2:
    movs	r0, #11
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r0, r9
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, r8
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    cmp	r5, r7
    beq	.L_skip
    movs	r1, #127
    add	r4, r7, #0
    and	r4, r1
    add	r0, r4, #0
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip_2
    add	r3, r5, #0
    and	r3, r1
    add	r0, r3, #0
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip
    lsl	r1, r4, #2
    add	r1, r1, r4
    lsl	r1, r1, #4
    add	r0, r7, #0
    movs	r2, #128
    and	r0, r2
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r2, r1, #17
    lsl	r0, r3, #2
    add	r0, r0, r3
    lsl	r0, r0, #4
    movs	r3, #128
    and	r5, r3
    asr	r1, r5, #7
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r0, r0, r1
    add	r0, r8
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    cmp	r2, r0
    bne	.L_skip
.L_loop:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r2, r5, #0
    and	r2, r1
    lsl	r0, r2, #2
    add	r0, r0, r2
    lsl	r0, r0, #4
    movs	r3, #128
    lsr	r1, r5, #7
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r6
    add	r0, r0, r1
    mov	r1, r8
    add	r5, r0, r1
    add	r0, r5, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    add	r0, r2, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip
    lsl	r0, r4, #2
    add	r0, r0, r4
    lsl	r0, r0, #4
    and	r3, r7
    asr	r1, r3, #7
    mul	r1, r6
    add	r0, r0, r1
    add	r0, r8
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #17
    ldrh	r5, [r5, #36]
    lsl	r1, r5, #17
    lsr	r1, r1, #17
    bl	F_080DD6D0
    cmp	r0, #0
    bne	.L_loop
.L_skip:
    movs	r2, #1
    add	r9, r2
    mov	r3, r9
    cmp	r3, #4
    ble	.L_loop_2
    add	sl, r2
    mov	r0, sl
    cmp	r0, #1
    ble	.L_loop_3
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
