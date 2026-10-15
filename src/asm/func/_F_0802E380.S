.file "_F_0802E380.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    sub	sp, #128
    add	r6, r0, #0
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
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
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001631
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_2
    sub	r0, #4
    cmp	r1, r0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    ldr	r0, =0x00001634
    cmp	r1, r0
    beq	.L_skip
    b	.L_skip_4
    .ltorg
.L_skip_3:
    movs	r7, #10
    b	.L_skip_5
.L_skip:
    movs	r7, #2
.L_skip_5:
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r4, r0, r1
    ldrh	r2, [r4, #0]
    lsl	r0, r2, #22
    lsr	r0, r0, #24
    cmp	r0, #1
    beq	.L_skip_6
    cmp	r0, #1
    bgt	.L_skip_7
    cmp	r0, #0
    beq	.L_skip_8
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    cmp	r0, #2
    beq	.L_skip_9
    b	.L_skip_4
.L_skip_8:
    ldr	r1, =str_select_card_in_the_list_and_remove_6_d_7
    mov	r0, sp
    add	r2, r7, #0
    bl	F_080E1FF0
    mov	r0, sp
    bl	AskQuestion
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #0]
    movs	r0, #0
    b	.L_skip_10
    .ltorg
.L_skip_6:
    movs	r0, #6
    movs	r1, #0
    bl	ClearZoneEffects
    movs	r5, #0
    ldr	r4, =PlayerDuelData
.L_loop:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    add	r0, r5, r0
    ldr	r2, =0x00005610
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_11
    movs	r1, #127
    and	r1, r3
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_11
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r4
    add	r0, #59
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_11
    add	r0, r3, #0
    bl	RemoveCardFromEffectRegister
.L_skip_11:
    add	r5, #1
    cmp	r5, #9
    ble	.L_loop
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #9
    bl	InitEffectDialogue
    add	r2, r4, #0
    sub	r2, #36
    movs	r0, #63
    ldrb	r1, [r2, #31]
    and	r0, r1
    strb	r0, [r2, #31]
    sub	r4, #4
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    movs	r5, #0
    ldr	r0, =CardListParams
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #22
    cmp	r5, r0
    bge	.L_skip_12
    ldr	r0, =DuelState
    add	r4, r0, #0
    add	r4, #36
.L_loop_2:
    ldr	r0, [r4, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    ldrh	r2, [r4, #2]
    lsr	r1, r2, #5
    bl	F_08019718
    add	r4, #4
    add	r5, #1
    ldr	r0, =CardListParams
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #22
    cmp	r5, r0
    blt	.L_loop_2
.L_skip_12:
    ldr	r2, =EffectContext
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #0
    b	.L_skip_10
    .ltorg
.L_skip_4:
    movs	r0, #1
.L_skip_10:
    add	sp, #128
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{lr}
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #24
    movs	r1, #3
    bl	F_08019718
    movs	r0, #1
    pop	{r1}
    bx	r1
