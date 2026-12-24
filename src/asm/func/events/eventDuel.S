.file "eventDuel.S"
.thumb
EventDuel:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r2, r0, #0
    ldrh	r0, [r2, #0]
    mov	sl, r0
    movs	r1, #0
    str	r1, [sp, #0]
    ldr	r3, =duel_id_pairs
    ldr	r1, =duel_id_pair_index
    lsl	r0, r0, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    lsl	r0, r1, #1
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsr	r4, r0, #12
    mov	r9, r4
    ldr	r4, =0x00000FFF
    mov	r8, r4
    and	r4, r0
    mov	r8, r4
    mov	r0, r9
    cmp	r0, #2
    bne	.L_skip
    mov	r5, sl
    b	.L_skip_2
    .ltorg
.L_skip:
    mov	r4, r9
    cmp	r4, #2
    bcc	.L_skip_2
    cmp	r4, #5
    bhi	.L_skip_2
    add	r0, r1, #1
    lsl	r0, r0, #1
    add	r0, r0, r3
    ldrh	r5, [r0, #0]
.L_skip_2:
    ldr	r0, =SysState
    ldr	r1, =SysState_duel_kind + 0x1
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #5
    cmp	r0, #2
    beq	.L_skip_3
    cmp	r0, #2
    bgt	.L_skip_4
    cmp	r0, #1
    beq	.L_skip_5
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    cmp	r0, #3
    beq	.L_skip_7
    b	.L_skip_6
.L_skip_5:
    ldrh	r4, [r2, #2]
    b	.L_skip_8
.L_skip_3:
    ldrh	r4, [r2, #4]
    b	.L_skip_8
.L_skip_7:
    ldrh	r4, [r2, #6]
    b	.L_skip_8
.L_skip_6:
    movs	r4, #0
.L_skip_8:
    ldr	r2, =RoomState
    movs	r3, #170
    lsl	r3, r3, #1
    add	r1, r2, r3
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    add	r7, r2, #0
    cmp	r0, #0
    bne	.L_skip_9
    movs	r2, #0
    movs	r1, #7
    add	r0, r7, #0
    add	r0, #34
.L_loop:
    strh	r2, [r0, #0]
    sub	r0, #2
    sub	r1, #1
    cmp	r1, #0
    bge	.L_loop
    movs	r0, #0
    strh	r0, [r7, #18]
    mov	r0, r9
    add	r1, r5, #0
    bl	StartDuel
    cmp	r0, #0
    bne	.L_skip_10
    movs	r0, #1
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldr	r2, =SysState
    movs	r1, #130
    lsl	r1, r1, #2
    add	r2, r2, r1
    movs	r0, #63
    mov	r1, r8
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFFC0F
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    bl	ClearScreenFade
    ldr	r0, =SaveData
    ldr	r1, =SaveData_room
    add	r6, r0, r1
    ldr	r5, =0x00000FFF
    add	r0, r5, #0
    ldrh	r2, [r6, #0]
    and	r0, r2
    cmp	r0, #25
    bne	.L_skip_12
    movs	r0, #69
    bl	SetFlag
.L_skip_12:
    add	r0, r5, #0
    ldrh	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #24
    bne	.L_skip_13
    movs	r0, #70
    bl	SetFlag
.L_skip_13:
    movs	r3, #0
    strh	r3, [r7, #16]
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r7, r0
    movs	r0, #2
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_9:
    ldrh	r0, [r7, #16]
    cmp	r0, #5
    bls	.L_skip_14
    b	.L_skip_15
.L_skip_14:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
.L_case:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	FadeOut
    cmp	r0, #1
    beq	.L_skip_16
    b	.L_skip_15
.L_skip_16:
    movs	r0, #0
    bl	RoomCleanupForMenu
    b	.L_skip_17
    .ltorg
.L_case_2:
    ldr	r4, =SysState
    movs	r3, #129
    lsl	r3, r3, #2
    add	r1, r4, r3
    ldr	r0, [r1, #0]
    cmp	r0, #0
    beq	.L_skip_18
    movs	r0, #0
    strh	r0, [r7, #18]
    ldr	r0, [r1, #0]
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_15
    ldr	r1, =SysState_duel_kind + 0x1
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsr	r4, r0, #5
    mov	r0, r9
    sub	r0, #3
    cmp	r0, #2
    bls	.L_skip_17
    mov	r2, sl
    cmp	r2, #SCRIPTED_DUEL
    beq	.L_skip_17
    cmp	r2, #CYBER_END_DUEL
    beq	.L_skip_17
    cmp	r2, #POWER_BOND_DUEL
    beq	.L_skip_17
    mov	r0, r8
    add	r1, r4, #0
    bl	CountDuelResult
    cmp	r4, #1
    bne	.L_skip_19
    mov	r3, r8
    cmp	r3, #1
    bne	.L_skip_20
    movs	r0, #9
    movs	r1, #1
    bl	AddToCounter
.L_skip_20:
    mov	r0, r8
    cmp	r0, #2
    bne	.L_skip_21
    movs	r0, #10
    movs	r1, #1
    bl	AddToCounter
.L_skip_21:
    mov	r1, r8
    cmp	r1, #3
    bne	.L_skip_22
    movs	r0, #11
    movs	r1, #1
    bl	AddToCounter
.L_skip_22:
    mov	r2, r8
    cmp	r2, #9
    bne	.L_skip_19
    movs	r0, #12
    movs	r1, #1
    bl	AddToCounter
.L_skip_19:
    mov	r3, r8
    cmp	r3, #6
    bne	.L_skip_17
    cmp	r4, #1
    bne	.L_skip_17
    movs	r0, #15
    movs	r1, #1
    bl	AddToCounter
    b	.L_skip_17
    .ltorg
.L_skip_18:
    ldrh	r0, [r7, #16]
    add	r0, #1
    strh	r0, [r7, #16]
    b	.L_skip_15
.L_case_3:
    bl	ClearRoomNpcs
    bl	F_0809BF84
    b	.L_skip_17
.L_case_4:
    add	r0, r4, #0
    movs	r1, #1
    bl	RoomMenuTransitionUpdate
    cmp	r0, #1
    bne	.L_skip_15
    bl	FadeScreenToBlack
    b	.L_skip_17
.L_case_5:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	FadeIn
    cmp	r0, #1
    bne	.L_skip_15
    movs	r4, #0
    str	r4, [sp, #0]
.L_skip_17:
    ldr	r1, =RoomState
    ldrh	r0, [r1, #16]
    add	r0, #1
    strh	r0, [r1, #16]
    b	.L_skip_15
    .ltorg
.L_case_6:
    cmp	r4, #0
    beq	.L_skip_23
    add	r0, r4, #0
    bl	GetEventScript
    ldr	r1, =RoomState
    str	r0, [r1, #12]
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_23:
    movs	r3, #1
    str	r3, [sp, #0]
.L_skip_15:
    ldr	r0, [sp, #0]
.L_skip_11:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
