.file "_F_0807E6DC.S"
.thumb
F_0807E6DC:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    bl	F_08008CF4
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    movs	r7, #127
    add	r4, r6, #0
    and	r4, r7
    add	r0, r6, #0
.L_loop:
    bl	F_08008C6C
    add	r5, r0, #0
    cmp	r4, #10
    bgt	.L_skip
    cmp	r5, #255
    beq	.L_skip
    ldr	r3, =PlayerDuelData
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r4, #128
    add	r0, r5, #0
    and	r0, r4
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip
    add	r0, r5, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    add	r2, r6, #0
    and	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    ldr	r0, =OBJ_VRAM + 0x43C0
    lsl	r2, r2, #2
    movs	r1, #68
    sub	r1, r1, r2
    lsl	r1, r1, #5
    ldr	r2, =sprites_field_hands
    add	r1, r1, r2
    movs	r2, #16
    str	r2, [sp, #0]
    movs	r2, #2
    movs	r3, #4
    bl	F_080E3DA8
    ldr	r2, =field_positions_6
    ldr	r0, =DuelFieldState
    add	r3, r0, #0
    add	r3, #40
    add	r0, #41
    ldrb	r1, [r0, #0]
    sub	r1, #1
    lsl	r0, r1, #3
    add	r0, r0, r1
    ldrb	r3, [r3, #0]
    add	r0, r3, r0
    lsl	r0, r0, #3
    add	r1, r0, r2
    ldr	r5, [r1, #0]
    add	r2, #4
    add	r0, r0, r2
    ldr	r4, [r0, #0]
    add	r0, r5, #0
    sub	r0, #8
    sub	r4, #8
    lsl	r4, r4, #16
    orr	r0, r4
    ldr	r1, =0x00008080
    ldr	r6, =0x0000061E
    add	r2, r6, #0
    bl	F_080E2DF4
    add	r5, #8
    orr	r5, r4
    ldr	r1, =0x000080B0
    add	r0, r5, #0
    add	r2, r6, #0
    bl	F_080E2DF4
.L_skip:
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
