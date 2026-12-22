.file "_F_08097558.S"
.thumb
.balign 4
F_08097558:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	r8, r0
    lsl	r1, r1, #24
    lsr	r7, r1, #24
    mov	ip, r7
    movs	r4, #0
    mov	sl, r4
    ldr	r5, .L_data_1
    ldrh	r1, [r5, #4]
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_2
    b	.L_loc_16
.L_loc_2:
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_3
    bl	F_08096E18
    movs	r0, #4
    ldrh	r1, [r5, #4]
    orr	r0, r1
    strh	r0, [r5, #4]
    b	.L_loc_23
    .hword 0x0000   @ pad
.L_data_1:
    .word DuelFieldState
.L_loc_3:
    ldr	r2, .L_data_2
    ldr	r0, .L_data_3
    movs	r1, #7
    ldrb	r0, [r0, #0]
    and	r1, r0
    neg	r1, r1
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r2, #8]
    and	r0, r3
    orr	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #8]
    ldr	r3, .L_data_4
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r0, [r1, #0]
    str	r0, [r2, #4]
    cmp	r7, #12
    beq	.L_loc_6
    cmp	r7, #12
    bgt	.L_loc_4
    cmp	r7, #11
    beq	.L_loc_5
    b	.L_loc_9
    .hword 0x0000
.L_data_2:
    .word TextState
.L_data_3:
    .word SaveData
.L_data_4:
    .word font_desc_glyphs
.L_loc_4:
    mov	r0, ip
    cmp	r0, #13
    beq	.L_loc_7
    cmp	r0, #14
    beq	.L_loc_8
    b	.L_loc_9
.L_loc_5:
    ldr	r1, .L_data_5
    mov	r9, r1
    ldr	r1, .L_data_6
    ldr	r0, .L_data_7
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r0, r0, r1
    ldrh	r0, [r0, #30]
    lsl	r0, r0, #21
    lsr	r6, r0, #25
    b	.L_loc_9
.L_data_5:
    .word str_fusion_deck_2
.L_data_6:
    .word Duelist
.L_data_7:
    .word DUELIST_SIZE
.L_loc_6:
    ldr	r3, .L_data_8
    mov	r9, r3
    ldr	r1, .L_data_9
    ldr	r0, .L_data_10
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r0, r0, r1
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r6, r0, #25
    b	.L_loc_9
.L_data_8:
    .word str_deck
.L_data_9:
    .word Duelist
.L_data_10:
    .word DUELIST_SIZE
.L_loc_7:
    ldr	r3, .L_data_11
    mov	r9, r3
    ldr	r1, .L_data_12
    ldr	r0, .L_data_13
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r0, r0, r1
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r6, r0, #25
    b	.L_loc_9
.L_data_11:
    .word str_graveyard
.L_data_12:
    .word Duelist
.L_data_13:
    .word DUELIST_SIZE
.L_loc_8:
    ldr	r3, .L_data_14
    mov	r9, r3
    ldr	r2, .L_data_15
    ldr	r0, .L_data_16
    mov	r1, r8
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r0, [r1, #31]
    lsr	r2, r0, #3
    add	r1, #32
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r6, r0, #5
    orr	r6, r2
.L_loc_9:
    mov	r0, r9
    bl	GetTextWidth
    add	r7, r0, #0
    add	r5, r6, #0
    mov	r1, sl
    cmp	r1, #0
    bne	.L_loc_13
.L_loc_10:
    ldr	r1, .L_data_17
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_11
    bl	F_080DE6C8
    b	.L_loc_12
.L_data_14:
    .word str_cards_removed_from_play
.L_data_15:
    .word Duelist
.L_data_16:
    .word DUELIST_SIZE
.L_data_17:
    .word SaveData
.L_loc_11:
    bl	F_080DE6B8
.L_loc_12:
    add	r4, r4, r0
    add	r0, r5, #0
    movs	r1, #10
    bl	__udivsi3
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    cmp	r5, #0
    bne	.L_loc_10
.L_loc_13:
    add	r0, r7, r4
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    mov	r8, r2
    lsr	r0, r0, #19
    add	r0, #1
    movs	r1, #2
    bl	F_080DEE70
    ldr	r5, .L_data_18
    movs	r0, #1
    movs	r1, #1
    add	r2, r5, #0
    mov	r3, r9
    bl	F_080E03B8
    movs	r0, #1
    movs	r1, #1
    movs	r2, #8
    mov	r3, r9
    bl	F_080E03B8
    mov	r3, sl
    cmp	r3, #0
    bne	.L_loc_15
    ldr	r1, .L_data_19
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_14
    bl	F_080DE6C8
    sub	r4, r4, r0
    add	r4, #1
    add	r4, r7, r4
    add	r0, r4, #0
    movs	r1, #1
    add	r2, r5, #0
    add	r3, r6, #0
    bl	F_080E089C
    add	r0, r4, #0
    movs	r1, #1
    movs	r2, #15
    add	r3, r6, #0
    bl	F_080E089C
    b	.L_loc_15
.L_data_18:
    .word 0x00002001
.L_data_19:
    .word SaveData
.L_loc_14:
    bl	F_080DE6B8
    sub	r4, r4, r0
    add	r4, #1
    add	r4, r7, r4
    add	r0, r4, #0
    movs	r1, #1
    add	r2, r5, #0
    add	r3, r6, #0
    bl	F_080E08DC
    add	r0, r4, #0
    movs	r1, #1
    movs	r2, #15
    add	r3, r6, #0
    bl	F_080E08DC
.L_loc_15:
    ldr	r0, .L_data_20
    movs	r1, #0
    bl	F_080E0EA4
    ldr	r2, .L_data_21
    mov	r0, r8
    strh	r0, [r2, #22]
    movs	r0, #2
    ldrh	r1, [r2, #4]
    orr	r0, r1
    ldr	r1, .L_data_22
    and	r0, r1
    strh	r0, [r2, #4]
    b	.L_loc_23
    .hword 0x0000
.L_data_20:
    .word 0x06012800
.L_data_21:
    .word DuelFieldState
.L_data_22:
    .word 0x0000FFFB
.L_loc_16:
    ldrh	r5, [r5, #22]
    mov	r8, r5
    movs	r0, #232
    sub	r0, r0, r5
    lsl	r0, r0, #24
    lsr	r6, r0, #24
    movs	r7, #160
    lsl	r7, r7, #1
    lsr	r0, r5, #5
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    cmp	r5, #0
    beq	.L_loc_18
    cmp	r5, #0
    beq	.L_loc_18
    add	r4, r5, #0
.L_loc_17:
    movs	r0, #145
    lsl	r0, r0, #16
    orr	r0, r6
    movs	r2, #128
    lsl	r2, r2, #7
    add	r1, r2, #0
    add	r2, r7, #0
    orr	r2, r1
    movs	r1, #129
    lsl	r1, r1, #7
    bl	AddOamEntry
    add	r0, r6, #0
    add	r0, #32
    lsl	r0, r0, #24
    lsr	r6, r0, #24
    add	r0, r7, #4
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loc_17
.L_loc_18:
    lsl	r0, r5, #5
    cmp	r8, r0
    blt	.L_loc_23
    mov	r3, r8
    sub	r0, r3, r0
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    mov	r8, r1
    lsr	r0, r0, #20
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    cmp	r5, #0
    beq	.L_loc_20
    cmp	r5, #0
    beq	.L_loc_20
    add	r4, r5, #0
.L_loc_19:
    movs	r0, #145
    lsl	r0, r0, #16
    orr	r0, r6
    movs	r2, #128
    lsl	r2, r2, #7
    add	r1, r2, #0
    add	r2, r7, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #64
    bl	AddOamEntry
    add	r0, r6, #0
    add	r0, #16
    lsl	r0, r0, #24
    lsr	r6, r0, #24
    add	r0, r7, #2
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loc_19
.L_loc_20:
    lsl	r0, r5, #4
    cmp	r8, r0
    blt	.L_loc_23
    mov	r3, r8
    sub	r0, r3, r0
    lsl	r0, r0, #16
    lsr	r1, r0, #19
    lsl	r1, r1, #24
    lsr	r5, r1, #24
    movs	r1, #224
    lsl	r1, r1, #11
    and	r1, r0
    cmp	r1, #0
    beq	.L_loc_21
    add	r0, r5, #1
    lsl	r0, r0, #24
    lsr	r5, r0, #24
.L_loc_21:
    cmp	r5, #0
    beq	.L_loc_23
    cmp	r5, #0
    ble	.L_loc_23
    add	r4, r5, #0
.L_loc_22:
    movs	r0, #145
    lsl	r0, r0, #16
    orr	r0, r6
    movs	r2, #128
    lsl	r2, r2, #7
    add	r1, r2, #0
    add	r2, r7, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #128
    lsl	r1, r1, #8
    bl	AddOamEntry
    add	r0, r6, #0
    add	r0, #8
    lsl	r0, r0, #24
    lsr	r6, r0, #24
    add	r0, r7, #1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loc_22
.L_loc_23:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
