.file "_F_080CE474.S"
.thumb
F_080CE474:
    push	{r4, r5, r6, lr}
    movs	r6, #0
    ldr	r1, =SaveData
    lsl	r0, r0, #3
    add	r0, r0, r1
    ldr	r2, =0x00004F0A
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    lsr	r2, r0, #1
    movs	r0, #247
    lsl	r0, r0, #1
    add	r5, r1, #0
    cmp	r2, r0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r2, r0
    bhi	.L_skip_3
    sub	r0, #144
    cmp	r2, r0
    beq	.L_skip_4
    add	r0, #103
    cmp	r2, r0
    beq	.L_skip_2
    b	.L_skip_5
    .ltorg
.L_skip_3:
    ldr	r0, =0x0000033E
    cmp	r2, r0
    beq	.L_skip_2
    cmp	r2, r0
    bhi	.L_skip_6
    sub	r0, #115
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, =0x00000476
.L_skip_7:
    cmp	r2, r0
    beq	.L_skip_8
    b	.L_skip_5
    .ltorg
.L_skip_4:
    movs	r0, #12
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_5
    bl	Random
    ldr	r1, =0x0000FFFF
    and	r1, r0
    add	r0, r1, #0
    movs	r1, #100
    bl	Mod
    cmp	r0, #9
    bhi	.L_skip_5
    ldr	r2, =SysState
    ldr	r0, =SysState_unk_212
    add	r1, r2, r0
    ldr	r0, =0x000003F1
    strh	r0, [r1, #0]
    ldr	r1, =0x0000384C
    add	r3, r5, r1
    ldr	r0, =~SaveData_room_MASK
    ldrh	r1, [r3, #0]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    strh	r0, [r3, #0]
    ldr	r0, =SysState_written_exam_correct
    add	r2, r2, r0
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =~SysState_timed_duel_score_MASK
    ldrh	r1, [r2, #0]
    and	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r2, =0x00004D64
    add	r1, r5, r2
    movs	r4, #4
    add	r0, r4, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
    movs	r0, #13
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r0, =0x00004DD0
    add	r1, r5, r0
    add	r0, r4, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r2, =0x00004D34
    add	r1, r5, r2
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_5
.L_skip_9:
    movs	r0, #54
    bl	ClearFlag
    b	.L_skip_10
    .ltorg
.L_skip_2:
    ldr	r0, =0x00004D34
    add	r1, r5, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_5
.L_skip_10:
    movs	r6, #1
.L_skip_5:
    add	r0, r6, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
