.file "_F_08025538.S"
.thumb
F_08025538:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r0, =SysState
    mov	r8, r0
    movs	r6, #255
    lsl	r6, r6, #1
    add	r6, r8
    ldrh	r2, [r6, #0]
    lsl	r1, r2, #17
    lsr	r0, r1, #17
    cmp	r0, #59
    bls	.L_return
    ldr	r0, =PlayerDuelData
    ldr	r2, =UnkRam_0202787E - PlayerDuelData
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r5, r0, #31
    lsr	r0, r1, #17
    movs	r1, #60
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    movs	r7, #0
    bl	F_080253E4
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    sub	r5, r0, r5
.L_skip:
    ldr	r0, =0xFFFF8000
    ldrh	r1, [r6, #0]
    and	r0, r1
    strh	r0, [r6, #0]
    ldr	r0, =UnkRam_02019EE0
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r1, r0, #24
    cmp	r1, #3
    blt	.L_skip_2
    cmp	r1, #7
    ble	.L_skip_3
    cmp	r1, #8
    bne	.L_skip_2
    movs	r0, #130
    lsl	r0, r0, #2
    add	r0, r8
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_2
    movs	r7, #1
.L_skip_2:
    cmp	r7, #0
    beq	.L_skip_4
.L_skip_3:
    bl	CheckDuelPhaseValid
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, =PlayerDuelData
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r5
    add	r0, #4
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    cmp	r0, r4
    bls	.L_skip_6
    sub	r0, r0, r4
    str	r0, [r1, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r0, #0
    str	r0, [r1, #0]
    b	.L_skip_4
.L_skip_5:
    ldr	r0, =PlayerDuelData
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r5
    add	r0, #4
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    add	r0, r0, r4
    ldr	r2, =0x00008C9F
    cmp	r0, r2
    bhi	.L_skip_7
    str	r0, [r1, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    str	r2, [r1, #0]
.L_skip_4:
    ldr	r1, =SysState
    movs	r2, #130
    lsl	r2, r2, #2
    add	r1, r1, r2
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_return
    ldr	r2, =PlayerDuelData
    ldr	r0, =UnkRam_0202787E - PlayerDuelData
    add	r1, r2, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_return
    ldr	r0, =0x0000F004
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r5
    add	r2, #4
    add	r1, r1, r2
    ldr	r2, [r1, #0]
    add	r1, r5, #0
    bl	F_08026E9C
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
