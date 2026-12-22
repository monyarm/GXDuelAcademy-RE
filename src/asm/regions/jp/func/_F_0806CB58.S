.file "_F_0806CB58.S"
.thumb
.balign 4
F_0806CB58:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r6, r0, #0
    str	r2, [sp, #0]
    lsl	r1, r1, #16
    lsr	r7, r1, #16
    ldr	r3, .L_data_1
    ldr	r2, .L_data_2
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    asr	r5, r0, #7
    ldr	r0, .L_data_3
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r2
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, .L_data_4
    cmp	r1, r0
    bne	.L_loc_2
    b	.L_loc_21
.L_loc_2:
    cmp	r1, r0
    bgt	.L_loc_9
    ldr	r0, .L_data_5
    cmp	r1, r0
    bne	.L_loc_3
    b	.L_loc_21
.L_loc_3:
    cmp	r1, r0
    bgt	.L_loc_6
    sub	r0, #207
    cmp	r1, r0
    ble	.L_loc_4
    b	.L_loc_23
.L_loc_4:
    sub	r0, #2
    cmp	r1, r0
    bge	.L_loc_5
    b	.L_loc_23
.L_loc_5:
    b	.L_loc_21
.L_data_1:
    .word card_number_to_id
.L_data_2:
    .word Duelist
.L_data_3:
    .word DUELIST_SIZE
.L_data_4:
    .word CARD_ORD_5518
.L_data_5:
    .word 0x000011EA
.L_loc_6:
    ldr	r0, .L_data_6
    cmp	r1, r0
    beq	.L_loc_13
    cmp	r1, r0
    bgt	.L_loc_7
    sub	r0, #12
    b	.L_loc_11
    .hword 0x0000   @ pad
.L_data_6:
    .word CARD_SATELLITE_CANNON
.L_loc_7:
    ldr	r0, .L_data_7
    cmp	r1, r0
    bne	.L_loc_8
    b	.L_loc_25
.L_loc_8:
    b	.L_loc_23
    .hword 0x0000   @ pad
.L_data_7:
    .word CARD_SLATE_WARRIOR
.L_loc_9:
    ldr	r0, .L_data_8
    cmp	r1, r0
    beq	.L_loc_13
    cmp	r1, r0
    bgt	.L_loc_10
    sub	r0, #226
    cmp	r1, r0
    beq	.L_loc_21
    add	r0, #175
    b	.L_loc_11
.L_data_8:
    .word CARD_BALLOON_LIZARD
.L_loc_10:
    ldr	r0, .L_data_9
    cmp	r1, r0
    beq	.L_loc_15
    cmp	r1, r0
    bgt	.L_loc_12
    sub	r0, #23
.L_loc_11:
    cmp	r1, r0
    beq	.L_loc_21
    b	.L_loc_23
    .hword 0x0000   @ pad
.L_data_9:
    .word CARD_BIG_CORE
.L_loc_12:
    ldr	r0, .L_data_10
    cmp	r1, r0
    beq	.L_loc_17
    b	.L_loc_23
.L_data_10:
    .word CARD_B_E_S_CRYSTAL_CORE
.L_loc_13:
    movs	r0, #128
    and	r0, r6
    movs	r2, #66
    cmp	r0, #0
    beq	.L_loc_14
    ldr	r2, .L_data_11
.L_loc_14:
    lsl	r1, r6, #16
    lsr	r1, r1, #16
    add	r0, r2, #0
    bl	QueueActionParam
    b	.L_loc_25
.L_data_11:
    .word 0x00008042
.L_loc_15:
    movs	r0, #63
    cmp	r5, #0
    beq	.L_loc_16
    ldr	r0, .L_data_12
.L_loc_16:
    lsl	r1, r6, #16
    lsr	r1, r1, #16
    b	.L_loc_20
    .hword 0x0000   @ pad
.L_data_12:
    .word 0x0000803F
.L_loc_17:
    movs	r1, #59
    cmp	r5, #0
    beq	.L_loc_18
    ldr	r1, .L_data_13
.L_loc_18:
    lsl	r0, r6, #16
    lsr	r4, r0, #16
    add	r0, r1, #0
    add	r1, r4, #0
    movs	r2, #14
    bl	QueueActionParams
    movs	r0, #63
    cmp	r5, #0
    beq	.L_loc_19
    ldr	r0, .L_data_14
.L_loc_19:
    add	r1, r4, #0
.L_loc_20:
    movs	r2, #3
    bl	QueueActionParams
    b	.L_loc_25
.L_data_13:
    .word 0x0000803B
.L_data_14:
    .word 0x0000803F
.L_loc_21:
    ldr	r4, .L_data_15
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r6, #0
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, .L_data_16
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    movs	r0, #59
    cmp	r3, #0
    beq	.L_loc_22
    ldr	r0, .L_data_17
.L_loc_22:
    lsl	r1, r6, #16
    lsr	r1, r1, #16
    movs	r2, #14
    bl	QueueActionParams
    b	.L_loc_25
.L_data_15:
    .word Duelist
.L_data_16:
    .word DUELIST_SIZE
.L_data_17:
    .word 0x0000803B
.L_loc_23:
    add	r0, r6, #0
    bl	F_08018794
    cmp	r0, #0
    bne	.L_loc_25
    movs	r0, #128
    and	r0, r6
    movs	r2, #60
    cmp	r0, #0
    beq	.L_loc_24
    ldr	r2, .L_data_18
.L_loc_24:
    lsl	r1, r6, #16
    lsr	r1, r1, #16
    add	r0, r2, #0
    movs	r2, #14
    bl	QueueActionParams
.L_loc_25:
    movs	r0, #16
    and	r0, r7
    cmp	r0, #0
    beq	.L_loc_28
    movs	r0, #128
    and	r0, r6
    asr	r0, r0, #7
    mov	r8, r0
    movs	r7, #5
    ldr	r0, .L_data_19
    mov	r9, r0
    ldr	r1, .L_data_20
    mov	sl, r1
.L_loc_26:
    movs	r0, #11
    mov	r1, r8
    mul	r1, r0
    add	r0, r1, #0
    add	r0, r7, r0
    ldr	r1, .L_data_21
    add	r1, r9
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_loc_27
    movs	r1, #127
    and	r1, r4
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_loc_27
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, .L_data_22
    mul	r1, r2
    add	r0, r0, r1
    mov	r1, r9
    add	r5, r0, r1
    add	r0, r5, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_loc_27
    add	r0, r4, #0
    movs	r1, #31
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_loc_27
    ldrh	r5, [r5, #36]
    lsl	r0, r5, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldr	r1, .L_data_23
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_loc_27
    mov	r1, r8
    lsl	r0, r1, #31
    movs	r1, #134
    lsl	r1, r1, #21
    orr	r4, r1
    orr	r0, r4
    lsl	r1, r6, #16
    lsr	r1, r1, #16
    bl	TriggerCardEffectEventAtLocation
.L_loc_27:
    add	r7, #1
    cmp	r7, #9
    ble	.L_loc_26
.L_loc_28:
    ldr	r2, .L_data_19
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    asr	r4, r0, #7
    ldr	r0, .L_data_22
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r2
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	IsUnionMonster
    cmp	r0, #0
    beq	.L_loc_30
    movs	r0, #59
    cmp	r4, #0
    beq	.L_loc_29
    ldr	r0, .L_data_24
.L_loc_29:
    lsl	r1, r6, #16
    lsr	r1, r1, #16
    movs	r2, #19
    bl	QueueActionParams
.L_loc_30:
    add	r0, r6, #0
    bl	CanFlipFaceDownAtLocation
    cmp	r0, #0
    beq	.L_loc_32
    ldr	r0, [sp, #0]
    cmp	r0, #2
    beq	.L_loc_32
    movs	r0, #128
    and	r0, r6
    movs	r2, #59
    cmp	r0, #0
    beq	.L_loc_31
    ldr	r2, .L_data_24
.L_loc_31:
    lsl	r1, r6, #16
    lsr	r1, r1, #16
    add	r0, r2, #0
    movs	r2, #19
    bl	QueueActionParams
.L_loc_32:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000
.L_data_18:
    .word 0x0000803C
.L_data_19:
    .word Duelist
.L_data_20:
    .word card_number_to_id
.L_data_21:
    .word 0x00005610
.L_data_22:
    .word DUELIST_SIZE
.L_data_23:
    .word CARD_CARD_OF_SAFE_RETURN
.L_data_24:
    .word 0x0000803B
