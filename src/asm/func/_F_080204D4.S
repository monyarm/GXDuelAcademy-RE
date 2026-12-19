.file "_F_080204D4.S"
.thumb
F_080204D4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r4, r0, #0
    bl	F_08011228
    ldr	r1, =CARD_THE_SANCTUARY_IN_THE_SKY
    cmp	r0, r1
    bne	.L_return
    movs	r5, #0
    ldr	r3, =PlayerDuelData
    ldr	r2, [r4, #0]
    lsl	r2, r2, #11
    lsr	r1, r2, #24
    movs	r0, #127
    mov	r8, r0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r7, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    mov	ip, r3
    cmp	r0, #17
    bne	.L_skip
    movs	r5, #1
.L_skip:
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    ldrh	r0, [r4, #2]
    lsl	r2, r0, #19
    lsr	r1, r2, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r6
    add	r1, r1, r0
    add	r1, ip
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    cmp	r0, #17
    bne	.L_skip_2
    movs	r5, #1
.L_skip_2:
    cmp	r5, #0
    beq	.L_return
    movs	r1, #0
    ldr	r0, =PlayerDuelData
    add	r7, r4, #0
    add	r7, #32
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r2, r2, r0
    mov	r8, r2
.L_loop_2:
    add	r6, r1, #1
    movs	r0, #11
    mul	r0, r1
    mov	r2, r8
    add	r3, r0, r2
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r5, r7, r0
    movs	r4, #4
.L_loop:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_3
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, ip
    add	r0, r1, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #17
    bne	.L_skip_3
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_3
    movs	r0, #0
    str	r0, [r5, #0]
.L_skip_3:
    add	r3, #1
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop
    add	r1, r6, #0
    cmp	r1, #1
    ble	.L_loop_2
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
