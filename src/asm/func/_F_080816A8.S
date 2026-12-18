.file "_F_080816A8.S"
.thumb
F_080816A8:
    push	{r4, r5, r6, lr}
    sub	sp, #4
    bl	F_08008CF4
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    add	r0, r4, #0
    bl	F_08008C6C
    add	r5, r0, #0
    ldr	r0, =UnkRam_02028240
    ldrb	r0, [r0, #6]
    cmp	r0, #2
    beq	.L_skip
    cmp	r0, #2
    bgt	.L_skip_2
    cmp	r0, #1
    beq	.L_skip_3
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r0, #3
    beq	.L_skip_4
    b	.L_skip
.L_skip_3:
    movs	r1, #128
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip
.L_skip_4:
    movs	r1, #128
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
.L_skip:
    movs	r1, #127
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #10
    bhi	.L_skip_5
    cmp	r5, #255
    beq	.L_skip_5
    ldr	r3, =PlayerDuelData
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_5
    add	r0, r5, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, =OBJ_VRAM + 0x43C0
    ldr	r1, =sprites_field_hands_c + 0x800
    movs	r2, #16
    str	r2, [sp, #0]
    movs	r2, #2
    movs	r3, #4
    bl	F_080E3DA8
    ldr	r0, =DuelFieldState
    add	r1, r0, #0
    add	r1, #40
    add	r0, #41
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #8
    ldrb	r1, [r1, #0]
    orr	r0, r1
    bl	F_08080BE8
    add	r4, r0, #0
    lsl	r5, r4, #16
    lsr	r5, r5, #16
    lsr	r4, r4, #16
    add	r0, r5, #0
    sub	r0, #16
    sub	r4, #8
    lsl	r4, r4, #16
    orr	r0, r4
    ldr	r1, =0x00008080
    ldr	r6, =0x0000061E
    add	r2, r6, #0
    bl	F_080E2DF4
    orr	r4, r5
    ldr	r1, =0x000080B0
    add	r0, r4, #0
    add	r2, r6, #0
    bl	F_080E2DF4
.L_skip_5:
    add	sp, #4
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
