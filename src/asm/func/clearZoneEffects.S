.file "clearZoneEffects.S"
.thumb
ClearZoneEffects:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r4, r0, #0
    add	r5, r1, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    ldr	r2, =DuelState
    add	r2, #32
    movs	r0, #15
    add	r1, r4, #0
    and	r1, r0
    lsl	r1, r1, #2
    movs	r0, #61
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =CardListData
    ldr	r1, =0x0000E19C
    bl	FastClearMemory
    sub	r0, r4, #1
    cmp	r0, #5
    bls	.L_skip
    b	.L_case_6
.L_skip:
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
    movs	r4, #0
    ldr	r3, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r1, r5, #0
    mul	r1, r0
    add	r2, r1, r3
    ldrh	r5, [r2, #30]
    lsl	r0, r5, #21
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_skip_2
    b	.L_case_6
.L_skip_2:
    add	r7, r3, #0
    add	r6, r1, #0
    add	r5, r2, #0
.L_loop:
    add	r0, r4, r6
    ldr	r2, =0x000029A4
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    bl	RemoveCardFromEffectRegister
    add	r4, #1
    ldrh	r3, [r5, #30]
    lsl	r0, r3, #21
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop
    b	.L_case_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    movs	r4, #0
    ldr	r3, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r1, r5, #0
    mul	r1, r0
    add	r2, r1, r3
    ldrh	r5, [r2, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_skip_3
    b	.L_case_6
.L_skip_3:
    add	r7, r3, #0
    add	r6, r1, #0
    add	r5, r2, #0
.L_loop_2:
    add	r0, r4, r6
    ldr	r2, =0x000028A4
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    bl	RemoveCardFromEffectRegister
    add	r4, #1
    ldrh	r3, [r5, #28]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop_2
    b	.L_case_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    movs	r4, #0
    ldr	r3, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r1, r5, #0
    mul	r1, r0
    add	r2, r1, r3
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r4, r0
    bge	.L_case_6
    add	r7, r3, #0
    add	r5, r2, #0
    sub	r6, r1, #1
.L_loop_3:
    ldr	r0, [r5, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    sub	r0, r0, r4
    add	r0, r0, r6
    ldr	r2, =0x00002924
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    bl	RemoveCardFromEffectRegister
    add	r4, #1
    ldr	r0, [r5, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop_3
    b	.L_case_6
    .ltorg
.L_case_4:
    movs	r4, #0
    ldr	r6, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r5, r0
    add	r2, r5, r6
    ldrb	r3, [r2, #31]
    lsr	r1, r3, #3
    add	r3, r2, #0
    add	r3, #32
    movs	r0, #3
    ldrb	r7, [r3, #0]
    and	r0, r7
    lsl	r0, r0, #5
    orr	r0, r1
    cmp	r4, r0
    bge	.L_case_6
    mov	r9, r6
    add	r6, r2, #0
    sub	r5, #1
    mov	r8, r5
    add	r5, r3, #0
    movs	r7, #3
.L_loop_4:
    ldrb	r0, [r6, #31]
    lsr	r1, r0, #3
    add	r0, r7, #0
    ldrb	r2, [r5, #0]
    and	r0, r2
    lsl	r0, r0, #5
    orr	r0, r1
    sub	r0, r0, r4
    add	r0, r8
    ldr	r1, =UnkRam_02024C74 - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    bl	RemoveCardFromEffectRegister
    add	r4, #1
    ldrb	r3, [r6, #31]
    lsr	r1, r3, #3
    add	r0, r7, #0
    ldrb	r2, [r5, #0]
    and	r0, r2
    lsl	r0, r0, #5
    orr	r0, r1
    cmp	r4, r0
    blt	.L_loop_4
    b	.L_case_6
    .ltorg
.L_case_5:
    movs	r4, #0
    ldr	r6, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r3, r5, #0
    mul	r3, r0
    add	r2, r3, r6
    ldrb	r5, [r2, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r7, [r2, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r4, r0
    bge	.L_case_6
    add	r7, r6, #0
    add	r6, r3, #0
    add	r5, r2, #0
.L_loop_5:
    add	r0, r4, r6
    ldr	r2, =0x00002824
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    bl	RemoveCardFromEffectRegister
    add	r4, #1
    ldrb	r3, [r5, #27]
    lsr	r1, r3, #7
    movs	r0, #63
    ldrb	r2, [r5, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r4, r0
    blt	.L_loop_5
.L_case_6:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
