.file "selectTargetDestroyAndDamage.S"
.thumb
SelectTargetDestroyAndDamage:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r7, r0, #0
    movs	r0, #1
    ldrb	r1, [r7, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r4, #1
    neg	r4, r4
    movs	r6, #255
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r7, #8]
    and	r0, r1
    strb	r0, [r7, #8]
    movs	r5, #0
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, r8
    mov	ip, r1
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r0, r8
    mov	r9, r0
.L_loop:
    mov	r1, ip
    add	r0, r5, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_3
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    mov	r0, r8
    add	r0, #40
    add	r0, r1, r0
    ldr	r2, [r0, #0]
    add	r1, r8
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_3
    cmp	r4, r2
    bge	.L_skip_3
    mov	r1, r9
    ldr	r0, [r1, #0]
    cmp	r0, r2
    bls	.L_skip_3
    add	r6, r3, #0
    add	r4, r2, #0
.L_skip_3:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    cmp	r6, #255
    beq	.L_skip_4
    add	r0, r7, #0
    add	r1, r6, #0
    bl	F_08051680
    cmp	r0, #0
    bne	.L_skip_5
.L_skip_4:
    movs	r4, #1
    neg	r4, r4
    movs	r5, #0
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    ldr	r1, =UnkRam_0202786B - PlayerDuelData
    add	r1, r8
    mov	ip, r1
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r0, r8
    mov	r9, r0
.L_loop_2:
    mov	r1, ip
    add	r0, r5, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_6
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    mov	r0, r8
    add	r0, #40
    add	r0, r1, r0
    ldr	r2, [r0, #0]
    add	r1, r8
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_6
    cmp	r4, r2
    bge	.L_skip_6
    mov	r1, r9
    ldr	r0, [r1, #0]
    cmp	r0, r2
    bls	.L_skip_6
    add	r6, r3, #0
    add	r4, r2, #0
.L_skip_6:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_2
    cmp	r6, #255
    beq	.L_skip_7
    add	r0, r7, #0
    add	r1, r6, #0
    bl	F_08051680
    cmp	r0, #0
    bne	.L_skip_5
.L_skip_7:
    movs	r5, #0
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    mov	r9, r5
.L_loop_4:
    movs	r4, #0
    mov	r6, r9
.L_loop_3:
    add	r0, r4, r6
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, r8
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_8
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r8
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_8
    add	r0, r7, #0
    add	r1, r3, #0
    bl	F_08051680
    cmp	r0, #0
    bne	.L_skip_5
.L_skip_8:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop_3
    movs	r1, #11
    add	r9, r1
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop_4
.L_skip_5:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r3, r0, r1
    ldr	r2, [r3, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_9
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r7, #8]
    and	r0, r1
    strb	r0, [r7, #8]
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r7, [r7, #0]
    lsl	r2, r7, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_RING_OF_DESTRUCTION
    cmp	r1, r0
    beq	.L_skip_10
    add	r0, #209
    cmp	r1, r0
    bne	.L_skip_11
.L_skip_10:
    ldr	r0, =str_select_monster_to_destroy
    bl	AskQuestion
    b	.L_skip_12
    .ltorg
.L_skip_11:
    ldr	r0, =str_select_1_monster_as_a_target
    bl	AskQuestion
.L_skip_12:
    ldr	r2, =EffectContext
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
    ldr	r3, [r2, #0]
    lsl	r1, r3, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r1, [pc, #44]
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_14
    ldr	r0, =0x00E000E0
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_13
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r0, r7, #0
    bl	F_08051680
    cmp	r0, #0
    beq	.L_skip_13
    b	.L_skip_5
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip_14:
    ldr	r0, =0xFFFC03FF
    and	r2, r0
    str	r2, [r3, #0]
.L_skip_13:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
