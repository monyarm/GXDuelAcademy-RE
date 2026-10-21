.file "_F_08057A0C.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r7, r0, #0
    ldr	r6, =EffectContext
    movs	r0, #248
    lsl	r0, r0, #3
    add	r4, r6, r0
    ldr	r3, [r4, #0]
    lsl	r1, r3, #14
    lsr	r0, r1, #24
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    cmp	r0, #3
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_4
.L_skip_3:
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r7, #8]
    and	r0, r2
    strb	r0, [r7, #8]
    ldrb	r2, [r7, #0]
    movs	r5, #1
    add	r0, r5, #0
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_8
    b	.L_skip_4
.L_skip_8:
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r3
    orr	r0, r1
    str	r0, [r4, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    sub	r0, r5, r0
    bl	CountEmptyFieldSlots
    ldr	r4, =0x000007C2
    add	r2, r6, r4
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #2
    ldr	r3, =0xFFFFFC03
    add	r1, r3, #0
    ldrh	r6, [r2, #0]
    and	r1, r6
    orr	r1, r0
    strh	r1, [r2, #0]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    cmp	r0, #3
    bls	.L_skip
    and	r1, r3
    movs	r0, #12
    orr	r1, r0
    strh	r1, [r2, #0]
.L_skip:
    ldr	r1, =EffectContext
    ldr	r0, =0x000007C2
    add	r1, r1, r0
    movs	r0, #255
    lsl	r0, r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_9
    b	.L_skip_4
.L_skip_9:
    movs	r0, #15
    ldrb	r7, [r7, #8]
    and	r0, r7
    cmp	r0, #0
    bne	.L_skip_10
    ldr	r0, =str_will_you_make_your_opponent_s_monster_ca
    bl	AskYesOrNoQuestion
    b	.L_skip_11
    .ltorg
.L_skip_10:
    ldr	r0, =str_will_you_make_another_opponent_s_monster
    bl	AskYesOrNoQuestion
.L_skip_11:
    ldr	r2, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r2, r2, r1
    ldr	r3, [r2, #0]
    lsl	r1, r3, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r3
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, [pc, #44]
    ldr	r2, =0x00000816
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_13
    b	.L_skip_4
.L_skip_13:
    ldr	r0, =str_select_monster_card_zone_location_to_ren
    bl	AskQuestion
    ldr	r2, [r4, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
.L_loop:
    movs	r0, #0
    b	.L_return
    .hword 0x0000
    ldrb	r0, [r2, #3]
    lsl	r2, r0, #8
    .ltorg
.L_skip_7:
    .hword 0xF7B1
    .hword 0xFA56, 0x2800   @ @	<UNDEFINED> instruction: 0xfa562800
    beq	.L_loop
    ldr	r3, =PlayerDuelData
    ldr	r4, =0x00005666
    add	r0, r3, r4
    ldrh	r2, [r0, #0]
    movs	r1, #128
    add	r0, r2, #0
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r8, r0
    movs	r1, #127
    add	r0, r2, #0
    and	r0, r1
    lsr	r5, r2, #8
    movs	r6, #127
    mov	ip, r6
    and	r5, r6
    cmp	r0, #0
    beq	.L_skip_14
    b	.L_skip_15
.L_skip_14:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r2, #1
    sub	r0, r2, r0
    cmp	r8, r0
    bne	.L_skip_15
    movs	r0, #11
    mov	r4, r8
    mul	r4, r0
    add	r0, r4, #0
    add	r0, r5, r0
    ldr	r6, =0x00005610
    add	r1, r3, r6
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    bne	.L_skip_15
    ldr	r0, =0x00002B08
    mov	r1, r8
    mul	r1, r0
    add	r0, r1, #0
    add	r0, r0, r3
    ldr	r4, =0x00002AEA
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    asr	r0, r5
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_15
    movs	r4, #1
    ldrb	r6, [r7, #8]
    lsl	r3, r6, #28
    movs	r1, #0
    cmp	r3, #0
    beq	.L_skip_16
    mov	r0, r8
    and	r0, r4
    lsl	r2, r0, #7
    movs	r0, #9
    add	r0, r0, r7
    mov	r9, r0
    add	r0, r5, #0
    mov	r6, ip
    and	r0, r6
    orr	r2, r0
.L_loop_2:
    mov	r6, r9
    add	r0, r6, r1
    ldrb	r0, [r0, #0]
    cmp	r0, r2
    bne	.L_skip_17
    movs	r4, #0
.L_skip_17:
    add	r1, #1
    lsr	r0, r3, #28
    cmp	r1, r0
    bge	.L_skip_16
    cmp	r4, #0
    bne	.L_loop_2
.L_skip_16:
    cmp	r4, #0
    beq	.L_skip_15
    movs	r0, #1
    bl	F_080E6D88
    movs	r4, #1
    mov	r0, r8
    lsl	r6, r0, #7
    add	r1, r6, #0
    orr	r1, r5
    add	r0, r7, #0
    bl	F_08051650
    ldrb	r7, [r7, #0]
    and	r4, r7
    movs	r2, #7
    cmp	r4, #0
    beq	.L_skip_18
    ldr	r2, =0x00008007
.L_skip_18:
    lsl	r1, r6, #24
    lsr	r1, r1, #24
    lsl	r0, r5, #8
    orr	r1, r0
    add	r0, r2, #0
    bl	F_08022084
    ldr	r2, =EffectContext
    ldr	r1, =0x000007C2
    add	r4, r2, r1
    ldrh	r3, [r4, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    sub	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r3
    orr	r0, r1
    strh	r0, [r4, #0]
    movs	r4, #248
    lsl	r4, r4, #3
    add	r2, r2, r4
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFC03FF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #3
.L_skip_12:
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    movs	r0, #3
    bl	F_080E6D88
    b	.L_loop
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    sub	sp, #256
    add	r6, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r7, r0, r1
    ldr	r0, [r7, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_19
    cmp	r0, #1
    beq	.L_skip_20
    movs	r4, #0
    b	.L_skip_21
    .ltorg
.L_skip_19:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r6, #8]
    and	r0, r1
    strb	r0, [r6, #8]
    ldrb	r1, [r6, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_22
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
    ldrh	r1, [r6, #0]
    lsl	r3, r1, #23
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r1, #128
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =0x00002B08
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r5
    ldrh	r1, [r1, #0]
    movs	r2, #0
    bl	F_0805AEB0
    movs	r4, #0
.L_loop_3:
    add	r0, r4, #0
    bl	F_0800B86C
    add	r1, r0, #0
    add	r0, r6, #0
    bl	F_08051650
    add	r4, #1
    cmp	r4, #1
    ble	.L_loop_3
    b	.L_skip_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_22:
    ldr	r1, =str_select_6_d_7_cards_in_the_list_to_add_to
    mov	r0, sp
    movs	r2, #2
    bl	F_080E1FF0
    mov	r0, sp
    bl	AskQuestion
    b	.L_skip_24
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
    ldrh	r6, [r6, #0]
    lsl	r3, r6, #23
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r1, #128
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =0x00002B08
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r5
    ldrh	r1, [r1, #0]
    movs	r2, #0
    bl	F_0805AEB0
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    movs	r1, #2
    add	r2, r4, #0
    movs	r3, #1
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
.L_skip_24:
    ldr	r2, [r7, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r7, #0]
    movs	r0, #0
    b	.L_skip_25
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    ldr	r0, [pc, #32]
    lsl	r1, r4, #2
    add	r1, r1, r0
    ldr	r1, [r1, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    add	r0, r6, #0
    bl	F_08051650
    add	r4, #1
    cmp	r4, #1
    ble	.L_skip_21
.L_skip_23:
    movs	r0, #1
.L_skip_25:
    add	sp, #256
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    ldr	r7, [sp, #0]
    lsl	r1, r0, #8
