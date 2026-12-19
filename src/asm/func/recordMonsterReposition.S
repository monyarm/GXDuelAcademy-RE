.file "recordMonsterReposition.S"
.thumb
RecordMonsterReposition:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #20
    add	r6, r0, #0
    add	r5, r2, #0
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    str	r3, [sp, #16]
    movs	r2, #255
    add	r0, sp, #12
    strb	r2, [r0, #0]
    ldr	r4, =MonsterRecord
    strb	r1, [r4, #2]
    movs	r7, #127
    add	r0, r1, #0
    and	r0, r7
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    mov	ip, r0
    and	r1, r0
    asr	r1, r1, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	sl, r0
    mov	r0, sl
    mul	r0, r1
    add	r2, r2, r0
    ldr	r1, =PlayerDuelData
    add	r2, r2, r1
    ldrh	r1, [r2, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    strh	r0, [r4, #0]
    movs	r0, #1
    mov	r8, r0
    add	r0, r6, #0
    mov	r1, r8
    and	r0, r1
    movs	r1, #2
    neg	r1, r1
    mov	r9, r1
    mov	r3, r9
    ldrb	r1, [r4, #3]
    and	r3, r1
    orr	r3, r0
    strb	r3, [r4, #3]
    ldrh	r2, [r2, #50]
    lsl	r1, r2, #20
    lsr	r1, r1, #24
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    ldrh	r2, [r4, #4]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #4]
    ldr	r0, =0x00FFFFFF
    cmp	r5, r0
    bne	.L_skip
    add	r0, r6, #0
    movs	r1, #0
    bl	F_08011074
    add	r2, r0, #0
    and	r2, r7
    lsl	r2, r2, #1
    movs	r3, #1
    add	r1, r3, #0
    ldrb	r7, [r4, #3]
    and	r1, r7
    orr	r1, r2
    strb	r1, [r4, #3]
    lsr	r0, r0, #7
    and	r0, r3
    mov	r1, r8
    and	r0, r1
    mov	r1, r9
    ldrb	r2, [r4, #4]
    and	r1, r2
    orr	r1, r0
    strb	r1, [r4, #4]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    lsl	r1, r5, #24
    lsr	r1, r1, #24
    add	r2, r1, #0
    mov	r0, ip
    and	r2, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    and	r1, r7
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    mov	r1, sl
    mul	r1, r2
    add	r0, r0, r1
    ldr	r1, =PlayerDuelData
    add	r0, r0, r1
    ldrh	r0, [r0, #50]
    lsl	r1, r0, #20
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r0, r0, #1
    movs	r2, #1
    and	r3, r2
    orr	r3, r0
    strb	r3, [r4, #3]
    lsr	r1, r1, #7
    and	r1, r2
    mov	r2, r8
    and	r1, r2
    mov	r0, r9
    ldrb	r7, [r4, #4]
    and	r0, r7
    orr	r0, r1
    strb	r0, [r4, #4]
.L_skip_2:
    ldr	r3, =MonsterRecord
    lsl	r2, r5, #11
    ldr	r0, [r3, #4]
    ldr	r1, =MonsterRecord_unk_4_0_MASK
    and	r0, r1
    orr	r0, r2
    str	r0, [r3, #4]
    lsr	r1, r5, #21
    movs	r0, #15
    and	r1, r0
    sub	r0, #31
    ldrb	r2, [r3, #8]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #8]
    add	r4, r3, #0
    ldr	r7, [sp, #16]
    cmp	r7, #0
    beq	.L_skip_3
    movs	r0, #2
    ldrb	r1, [r4, #5]
    orr	r0, r1
    movs	r1, #5
    neg	r1, r1
    and	r0, r1
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r4, #5]
    and	r0, r2
    movs	r1, #4
    orr	r0, r1
.L_skip_4:
    strb	r0, [r4, #5]
    add	r2, r4, #0
    add	r2, #94
    movs	r0, #61
    neg	r0, r0
    ldrb	r7, [r2, #0]
    and	r0, r7
    movs	r1, #4
    orr	r0, r1
    strb	r0, [r2, #0]
    add	r5, r4, #0
    add	r5, #92
    movs	r0, #2
    strh	r0, [r5, #0]
    ldrh	r0, [r4, #0]
    bl	F_080DCDC0
    cmp	r0, #2
    bgt	.L_skip_5
    cmp	r0, #1
    blt	.L_skip_5
    movs	r0, #1
    ldrh	r1, [r5, #0]
    orr	r0, r1
    strh	r0, [r5, #0]
    movs	r0, #2
    ldrb	r2, [r4, #5]
    orr	r0, r2
    strb	r0, [r4, #5]
    b	.L_skip_6
.L_skip_5:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r6
    add	r2, r0, r1
    ldr	r7, =0x00002AA5
    add	r3, r2, r7
    ldrb	r1, [r3, #0]
    lsl	r0, r1, #29
    cmp	r0, #0
    bge	.L_skip_7
    ldr	r0, [r2, #0]
    movs	r4, #250
    lsl	r4, r4, #1
    cmp	r0, r4
    bls	.L_skip_8
    ldr	r0, =0x000012F3
    movs	r2, #1
    sub	r1, r2, r6
    lsl	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r3, =0x00000421
    movs	r1, #135
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    add	r1, sp, #12
    str	r1, [sp, #8]
    movs	r1, #255
    bl	F_08010A30
    cmp	r0, #0
    beq	.L_skip_8
    add	r0, sp, #12
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip_6
    movs	r2, #87
    cmp	r6, #0
    beq	.L_skip_9
    ldr	r2, =0x00008057
.L_skip_9:
    add	r0, sp, #12
    ldrb	r1, [r0, #0]
    add	r0, r2, #0
    movs	r2, #1
    bl	DrawDialogueNumber
    add	r0, r6, #0
    add	r1, r4, #0
    bl	F_0801ABD0
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #4
    orr	r0, r1
    strb	r0, [r3, #0]
.L_skip_6:
    add	r0, r6, #0
    bl	F_08061574
    bl	ProcessMonsterRecord
.L_skip_8:
    add	sp, #20
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
