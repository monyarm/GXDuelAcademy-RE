.file "_F_08071E94.S"
.thumb
.balign 4
F_08071E94:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r4, .L_data_1
    ldrb	r0, [r4, #1]
    cmp	r0, #1
    bne	.L_loc_2
    b	.L_loc_16
.L_loc_2:
    cmp	r0, #1
    bgt	.L_loc_3
    cmp	r0, #0
    beq	.L_loc_5
    b	.L_loc_26
    .hword 0x0000   @ pad
.L_data_1:
    .word UnkRam_02019EF0
.L_loc_3:
    cmp	r0, #2
    bne	.L_loc_4
    b	.L_loc_21
.L_loc_4:
    b	.L_loc_26
.L_loc_5:
    movs	r7, #0
    ldr	r0, .L_data_2
    mov	r8, r0
.L_loc_6:
    ldr	r0, .L_data_3
    add	r0, r8
    add	r0, r7, r0
    ldrb	r5, [r0, #0]
    cmp	r5, #255
    beq	.L_loc_15
    add	r0, r5, #0
    bl	F_08015A90
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_loc_15
    movs	r0, #127
    and	r0, r5
    lsl	r4, r0, #2
    add	r4, r4, r0
    lsl	r4, r4, #4
    lsr	r1, r5, #7
    ldr	r0, .L_data_4
    mul	r0, r1
    add	r4, r4, r0
    mov	r0, r8
    add	r0, #40
    add	r0, r4, r0
    ldr	r6, [r0, #0]
    bl	F_08076660
    add	r4, r8
    add	r0, r4, #0
    add	r0, #51
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_loc_14
    ldr	r0, .L_data_5
    ldrh	r0, [r0, #2]
    cmp	r0, r6
    bge	.L_loc_15
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_loc_7
    b	.L_loc_23
.L_loc_7:
    movs	r2, #1
    ldr	r1, .L_data_6
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r4, [r0, #0]
    movs	r0, #144
    lsl	r0, r0, #5
    cmp	r4, r0
    beq	.L_loc_12
    cmp	r4, r0
    bgt	.L_loc_9
    sub	r0, #61
    cmp	r4, r0
    beq	.L_loc_12
    cmp	r4, r0
    bgt	.L_loc_8
    sub	r0, #40
    b	.L_loc_10
    .hword 0x0000
.L_data_2:
    .word Duelist
.L_data_3:
    .word 0x0000561B
.L_data_4:
    .word DUELIST_SIZE
.L_data_5:
    .word UnkRam_0201A550
.L_data_6:
    .word card_number_to_id
.L_loc_8:
    ldr	r0, .L_data_7
    cmp	r4, r0
    beq	.L_loc_12
    add	r0, #29
    b	.L_loc_10
    .hword 0x0000   @ pad
.L_data_7:
    .word CARD_NEEDLE_WORM
.L_loc_9:
    ldr	r0, .L_data_8
    cmp	r4, r0
    beq	.L_loc_12
    cmp	r4, r0
    bgt	.L_loc_11
    sub	r0, #227
    cmp	r4, r0
    beq	.L_loc_12
    add	r0, #171
.L_loc_10:
    cmp	r4, r0
    beq	.L_loc_12
    b	.L_loc_13
.L_data_8:
    .word CARD_MORPHING_JAR_2
.L_loc_11:
    ldr	r0, .L_data_9
    cmp	r4, r0
    beq	.L_loc_12
    add	r0, #163
    cmp	r4, r0
    bne	.L_loc_13
.L_loc_12:
    movs	r2, #0
.L_loc_13:
    cmp	r2, #0
    beq	.L_loc_15
    movs	r0, #1
    add	r1, r5, #0
    bl	F_0806C578
    b	.L_loc_24
.L_data_9:
    .word CARD_KISEITAI
.L_loc_14:
    ldr	r0, .L_data_10
    ldrh	r0, [r0, #2]
    cmp	r0, r6
    bgt	.L_loc_23
.L_loc_15:
    add	r7, #1
    cmp	r7, #4
    ble	.L_loc_6
    b	.L_loc_20
.L_data_10:
    .word UnkRam_0201A550
.L_loc_16:
    movs	r7, #0
    ldr	r4, .L_data_11
    ldr	r6, .L_data_12
.L_loc_17:
    ldr	r1, .L_data_13
    add	r0, r4, r1
    add	r0, r7, r0
    ldrb	r5, [r0, #0]
    cmp	r5, #255
    beq	.L_loc_19
    movs	r0, #1
    add	r1, r5, #0
    bl	F_08079200
    cmp	r0, #0
    beq	.L_loc_19
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #7
    ldr	r0, .L_data_14
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r6
    ldrh	r1, [r0, #0]
    ldr	r0, .L_data_15
    cmp	r1, r0
    beq	.L_loc_18
    ldr	r0, .L_data_16
    cmp	r1, r0
    bne	.L_loc_19
.L_loc_18:
    movs	r0, #1
    add	r1, r5, #0
    bl	F_08031070
    cmp	r0, #0
    bne	.L_loc_25
.L_loc_19:
    add	r7, #1
    cmp	r7, #4
    ble	.L_loc_17
.L_loc_20:
    ldr	r1, .L_data_17
    ldrb	r0, [r1, #1]
    add	r0, #1
    strb	r0, [r1, #1]
    movs	r0, #0
    b	.L_loc_27
    .hword 0x0000
.L_data_11:
    .word Duelist
.L_data_12:
    .word card_number_to_id
.L_data_13:
    .word 0x0000561B
.L_data_14:
    .word DUELIST_SIZE
.L_data_15:
    .word CARD_BARREL_DRAGON
.L_data_16:
    .word CARD_BLOWBACK_DRAGON
.L_data_17:
    .word UnkRam_02019EF0
.L_loc_21:
    ldr	r2, .L_data_18
    ldr	r0, .L_data_19
    add	r3, r2, r0
    ldr	r0, [r3, #0]
    ldr	r1, .L_data_20
    and	r0, r1
    str	r0, [r3, #0]
    ldr	r1, .L_data_21
    add	r2, r2, r1
    ldr	r0, .L_data_22
    ldrh	r1, [r2, #0]
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    bl	F_08061E2C
    cmp	r0, #0
    bne	.L_loc_22
    movs	r0, #1
    b	.L_loc_27
.L_data_18:
    .word Duelist
.L_data_19:
    .word 0x00005630
.L_data_20:
    .word 0xFF807FFF
.L_data_21:
    .word 0x00005632
.L_data_22:
    .word 0xFFFF807F
.L_loc_22:
    movs	r0, #0
    movs	r1, #3
    movs	r2, #0
    bl	TriggerCardEffectEvent
    ldrb	r0, [r4, #1]
    add	r0, #1
    strb	r0, [r4, #1]
    movs	r0, #0
    b	.L_loc_27
.L_loc_23:
    movs	r0, #1
    add	r1, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	ChangeBattlePosition
.L_loc_24:
    add	r1, r5, #0
    movs	r0, #59
    movs	r2, #8
    bl	QueueActionParams
    movs	r0, #0
    b	.L_loc_27
.L_loc_25:
    ldr	r0, .L_data_23
    add	r1, r5, #0
    movs	r2, #1
    bl	QueueActionParams
    movs	r0, #6
    bl	F_080086EC
    ldr	r0, .L_data_24
    movs	r1, #130
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r4, r4, #26
    add	r0, r5, #0
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r4, #0
    movs	r1, #6
    movs	r3, #0
    bl	ShowEffectActivationDialogue
    ldr	r0, .L_data_25
    orr	r0, r5
    movs	r1, #0
    bl	TriggerCardEffectEventAtLocation
    movs	r0, #0
    b	.L_loc_27
.L_data_23:
    .word 0x00008001
.L_data_24:
    .word SysState
.L_data_25:
    .word 0x80600000
.L_loc_26:
    movs	r0, #1
    bl	F_08063D04
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_loc_27:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
