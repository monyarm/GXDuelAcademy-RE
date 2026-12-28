.file "runPackOpeningAnimation.S"
.thumb
RunPackOpeningAnimation:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    movs	r7, #1
    ldr	r0, =PackOpening
    movs	r1, #189
    lsl	r1, r1, #5
    add	r0, r0, r1
    ldrb	r6, [r0, #0]
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #4
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =ShopState
    add	r3, r1, #0
    add	r3, #118
    ldrb	r2, [r3, #0]
    lsl	r0, r2, #30
    lsr	r0, r0, #30
    cmp	r0, #2
    bgt	.L_skip_2
    cmp	r0, #1
    blt	.L_skip_2
    movs	r0, #3
    orr	r0, r2
    strb	r0, [r3, #0]
    b	.L_skip
    .ltorg
.L_skip_2:
    add	r0, r1, #0
    add	r0, #118
    movs	r1, #4
    neg	r1, r1
    ldrb	r3, [r0, #0]
    and	r1, r3
    movs	r2, #1
    orr	r1, r2
    strb	r1, [r0, #0]
.L_skip:
    bl	SlideShopWindow
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r0, =ShopState
    add	r0, #118
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    bl	PlaceShopWindow
.L_skip_3:
    bl	DrawBasketWindowArrow
    ldr	r2, =SysState
    movs	r0, #163
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r3, #1
    add	r0, r3, #0
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    movs	r7, #2
.L_skip_4:
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r2, r0
    sub	r0, #72
    ldrh	r1, [r1, #0]
    and	r0, r1
    ldr	r4, =PackOpening
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r1, =PackOpening_animation_state + 0x1
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #1
    ldr	r0, =PackOpening_unused_17A8_1
    add	r1, r4, r0
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #7
    orr	r0, r2
    cmp	r0, #0
    beq	.L_skip_6
    add	r0, r6, #0
    bl	GetNextPackInBasket
    movs	r1, #189
    lsl	r1, r1, #5
    add	r2, r4, r1
    movs	r1, #0
    strb	r0, [r2, #0]
    ldr	r3, =PackOpening_current_card
    add	r0, r4, r3
    strh	r1, [r0, #0]
    ldrb	r2, [r2, #0]
    cmp	r2, r6
    bhi	.L_skip_7
.L_loop_7:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_6:
    movs	r0, #PACK_COUNT - 1
    bl	GetNextPackInBasket
    movs	r2, #189
    lsl	r2, r2, #5
    add	r1, r4, r2
    strb	r0, [r1, #0]
    ldr	r1, =REG_BG1HOFS
    movs	r0, #80
    strh	r0, [r1, #0]
.L_skip_7:
    ldr	r2, =PackOpening
    ldr	r0, =PackOpening_animation_state + 0x1
    add	r3, r2, r0
    movs	r0, #1
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r3, #0]
    ldr	r3, =PackOpening_unused_17A8_1
    add	r1, r2, r3
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldr	r0, =PackOpening_animation_timer
    add	r1, r2, r0
    movs	r0, #0
    strh	r0, [r1, #0]
    add	r4, r2, #0
.L_skip_5:
    ldr	r1, =PackOpening_animation_state + 0x1
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #1
    ldr	r3, =PackOpening_unused_17A8_1
    add	r1, r4, r3
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #7
    orr	r0, r2
    cmp	r0, #5
    bls	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
.L_case:
    ldr	r0, =PackOpening_animation_timer
    add	r2, r4, r0
    ldrh	r3, [r2, #0]
    add	r1, r3, r7
    strh	r1, [r2, #0]
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    cmp	r0, #80
    bls	.L_skip_10
    movs	r0, #0
    strh	r0, [r2, #0]
    ldr	r0, =PackOpening_animation_state + 0x1
    add	r2, r4, r0
    movs	r0, #1
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =PackOpening_unused_17A8_1
    add	r1, r4, r2
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    movs	r0, #PACK_COUNT - 1
    bl	GetNextPackInBasket
    movs	r2, #189
    lsl	r2, r2, #5
    add	r1, r4, r2
    strb	r0, [r1, #0]
    ldr	r1, =REG_BG1HOFS
    movs	r0, #80
    b	.L_skip_11
    .ltorg
.L_skip_10:
    ldr	r0, =REG_BG1HOFS
    strh	r1, [r0, #0]
    b	.L_skip_9
    .ltorg
.L_case_2:
    ldr	r1, =REG_BG2HOFS
    movs	r0, #64
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r0, #220
    strh	r0, [r1, #0]
    ldr	r4, =PackOpening
    movs	r3, #189
    lsl	r3, r3, #5
    add	r0, r4, r3
    ldrb	r0, [r0, #0]
    bl	RenderCardPackLayoutType1
    movs	r1, #5
    movs	r6, #4
    ldr	r2, =PackOpening_glow_slots + 8
    add	r0, r4, r2
.L_loop:
    strh	r1, [r0, #0]
    sub	r0, #2
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loop
    movs	r1, #0
    ldr	r3, =PackOpening_animation_timer
    add	r0, r4, r3
    strh	r1, [r0, #0]
    ldr	r0, =PackOpening_animation_state + 0x1
    add	r2, r4, r0
    movs	r0, #1
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #4
.L_loop_5:
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =PackOpening_unused_17A8_1
    add	r1, r4, r2
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    b	.L_skip_9
    .ltorg
.L_case_3:
    ldr	r0, =PackOpening_animation_timer
    add	r5, r4, r0
    ldrh	r2, [r5, #0]
    add	r3, r7, r2
    strh	r3, [r5, #0]
    cmp	r2, #18
    bcs	.L_skip_12
    lsl	r1, r2, #2
    movs	r0, #144
    lsl	r0, r0, #2
    sub	r1, r0, r1
    add	r0, r1, #0
    cmp	r1, #0
    bge	.L_skip_13
    ldr	r2, =0x000001FF
    add	r0, r1, r2
.L_skip_13:
    asr	r0, r0, #9
    lsl	r0, r0, #9
    sub	r0, r1, r0
    ldr	r1, =REG_BG2HOFS
    b	.L_skip_11
    .ltorg
.L_skip_12:
    ldr	r1, =REG_BG2HOFS
    movs	r2, #252
    lsl	r2, r2, #1
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r0, r3, #0
    sub	r0, #18
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    cmp	r2, #18
    bcs	.L_skip_14
    lsl	r1, r2, #2
    movs	r0, #238
    lsl	r0, r0, #1
    sub	r1, r0, r1
    add	r0, r1, #0
    cmp	r1, #0
    bge	.L_skip_15
    add	r0, #255
.L_skip_15:
    asr	r0, r0, #8
    lsl	r0, r0, #8
    sub	r0, r1, r0
    ldr	r1, =REG_BG2VOFS
    b	.L_skip_11
    .ltorg
.L_skip_14:
    ldr	r1, =REG_BG2VOFS
    movs	r0, #140
    strh	r0, [r1, #0]
    movs	r0, #0
    strh	r0, [r5, #0]
    ldr	r3, =PackOpening_animation_state + 0x1
    add	r2, r4, r3
    movs	r0, #1
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #6
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =PackOpening_unused_17A8_1
    add	r1, r4, r2
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
.L_loop_6:
    movs	r0, #5
    bl	PlaySfx
    b	.L_skip_9
    .ltorg
.L_case_4:
    ldr	r0, =PackOpening_animation_timer
    add	r1, r4, r0
    ldrh	r2, [r1, #0]
    add	r0, r2, r7
    strh	r0, [r1, #0]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #16
    bhi	.L_skip_16
    b	.L_skip_17
.L_skip_16:
    ldr	r3, =PackOpening_glow_slots + 8
    add	r0, r4, r3
    ldrh	r5, [r0, #0]
    cmp	r5, #5
    bne	.L_skip_18
    ldr	r1, =PackOpening_glow_slots
    add	r0, r4, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #5
    beq	.L_skip_19
    add	r0, #1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    b	.L_skip_18
    .ltorg
.L_skip_19:
    movs	r5, #0
.L_skip_18:
    movs	r6, #4
    ldr	r0, =PackOpening
    ldr	r2, =PackOpening_glow_slots + 6
    add	r1, r0, r2
.L_loop_2:
    ldrh	r0, [r1, #0]
    strh	r0, [r1, #2]
    sub	r1, #2
    sub	r6, #1
    cmp	r6, #0
    bgt	.L_loop_2
    ldr	r3, =PackOpening_animation_timer
    add	r0, r4, r3
    movs	r1, #0
    strh	r1, [r0, #0]
    ldr	r0, =PackOpening_current_card
    add	r1, r4, r0
    ldrh	r6, [r1, #0]
    ldr	r2, =PackOpening_card_count
    add	r0, r4, r2
    ldrh	r0, [r0, #0]
    cmp	r6, r0
    bge	.L_skip_20
    mov	r9, r4
    lsl	r0, r5, #2
    add	r0, r0, r5
    lsl	r0, r0, #2
    mov	r8, r0
    add	r0, r0, r4
    add	r3, #24
    add	r7, r0, r3
    lsl	r0, r6, #2
    add	r2, r0, r4
    ldr	r0, =PackOpening_animation_state + 0x1
    add	r0, r0, r4
    mov	sl, r0
.L_loop_3:
    ldrb	r1, [r2, #0]
    lsl	r0, r1, #26
    movs	r1, #189
    lsl	r1, r1, #5
    add	r1, r9
    lsr	r0, r0, #26
    ldrb	r1, [r1, #0]
    cmp	r0, r1
    bne	.L_skip_21
    ldrh	r3, [r2, #0]
    lsl	r0, r3, #23
    lsr	r4, r0, #29
    ldr	r0, [r2, #0]
    lsl	r0, r0, #10
    lsr	r0, r0, #19
    add	r1, r5, #0
    bl	LoadSmallCardObj
    cmp	r4, #0
    bne	.L_skip_22
    movs	r0, #32
    ldrb	r1, [r7, #0]
    orr	r0, r1
    strb	r0, [r7, #0]
    b	.L_skip_23
    .ltorg
.L_skip_22:
    sub	r1, r4, #1
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r0, =PackOpening + PackOpening_glows
    add	r0, r8
    movs	r2, #1
    bl	ObjAnimeSetAnim
.L_skip_23:
    ldr	r0, =PackOpening_glow_slots
    add	r0, r9
    strh	r5, [r0, #0]
    movs	r0, #1
    mov	r2, sl
    ldrb	r2, [r2, #0]
    and	r0, r2
    movs	r1, #8
    orr	r0, r1
    mov	r3, sl
    strb	r0, [r3, #0]
    ldr	r1, =PackOpening_unused_17A8_1
    add	r1, r9
    movs	r2, #2
    neg	r2, r2
    add	r0, r2, #0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    movs	r0, #4
    movs	r1, #0
    movs	r2, #0
    bl	DrawFloatingPackCards
    ldr	r0, =PackOpening + PackOpening_current_card
    strh	r6, [r0, #0]
    b	.L_skip_9
    .ltorg
.L_skip_21:
    add	r2, #4
    add	r6, #1
    ldr	r1, =PackOpening_card_count
    add	r0, r4, r1
    ldrh	r0, [r0, #0]
    cmp	r6, r0
    blt	.L_loop_3
.L_skip_20:
    ldr	r4, =PackOpening
    ldr	r2, =PackOpening_card_count
    add	r0, r4, r2
    ldrh	r1, [r0, #0]
    ldr	r3, =PackOpening_current_card
    add	r0, r4, r3
    strh	r1, [r0, #0]
    ldr	r0, =PackOpening_glow_slots
    add	r5, r4, r0
    movs	r0, #5
    strh	r0, [r5, #0]
    movs	r0, #4
    movs	r1, #0
    movs	r2, #0
    bl	DrawFloatingPackCards
    movs	r6, #0
.L_loop_4:
    ldrh	r1, [r5, #0]
    cmp	r1, #5
    beq	.L_skip_24
    b	.L_skip_9
.L_skip_24:
    add	r5, #2
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop_4
    ldr	r3, =PackOpening_animation_state + 0x1
    add	r2, r4, r3
    movs	r0, #1
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #10
    b	.L_loop_5
    .ltorg
.L_skip_17:
    ldrh	r1, [r1, #0]
    movs	r0, #5
    movs	r2, #16
    bl	DrawFloatingPackCards
    b	.L_skip_9
.L_case_5:
    ldr	r0, =PackOpening_animation_timer
    add	r5, r4, r0
    ldrh	r0, [r5, #0]
    cmp	r0, #24
    bls	.L_skip_25
    movs	r0, #0
    strh	r0, [r5, #0]
    ldr	r2, =PackOpening_current_card
    add	r1, r4, r2
    ldrh	r0, [r1, #0]
    add	r0, #1
    strh	r0, [r1, #0]
    ldr	r3, =PackOpening_animation_state + 0x1
    add	r2, r4, r3
    movs	r0, #1
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #6
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =PackOpening_unused_17A8_1
    add	r1, r4, r2
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    movs	r0, #5
    movs	r1, #0
    movs	r2, #0
    bl	DrawFloatingPackCards
    b	.L_loop_6
    .ltorg
.L_skip_25:
    add	r0, r7, r0
    strh	r0, [r5, #0]
    movs	r0, #4
    movs	r1, #0
    movs	r2, #0
    bl	DrawFloatingPackCards
    ldrh	r5, [r5, #0]
    lsl	r0, r5, #6
    movs	r1, #24
    bl	__divsi3
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    cmp	r2, #64
    bls	.L_skip_26
    movs	r2, #64
.L_skip_26:
    ldr	r0, =sine_table
    movs	r3, #0
    ldrsh	r1, [r0, r3]
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #4
    movs	r1, #224
    lsl	r1, r1, #7
    sub	r1, r1, r0
    asr	r1, r1, #8
    add	r1, #8
    lsl	r0, r2, #16
    asr	r0, r0, #16
    sub	r1, r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r2, =PackOpening_glow_slots
    add	r0, r4, r2
    ldrh	r2, [r0, #0]
    movs	r0, #14
    bl	DrawOpenedPackCard
    b	.L_skip_9
    .ltorg
.L_case_6:
    add	r5, r4, #0
    ldr	r3, =PackOpening_animation_timer
    add	r1, r5, r3
    ldrh	r0, [r1, #0]
    cmp	r0, #4
    bls	.L_skip_27
    add	r0, r6, #0
    bl	GetNextPackInBasket
    movs	r1, #189
    lsl	r1, r1, #5
    add	r2, r5, r1
    movs	r1, #0
    strb	r0, [r2, #0]
    ldr	r3, =PackOpening_current_card
    add	r0, r5, r3
    strh	r1, [r0, #0]
    ldrb	r2, [r2, #0]
    cmp	r2, r6
    bhi	.L_skip_28
    b	.L_loop_7
.L_skip_28:
    ldr	r0, =PackOpening_animation_state + 0x1
    add	r2, r4, r0
    movs	r0, #1
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    b	.L_loop_5
    .ltorg
.L_skip_27:
    add	r0, r7, r0
    strh	r0, [r1, #0]
    movs	r0, #11
    ldrh	r1, [r1, #0]
    mul	r0, r1
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    cmp	r2, #44
    bls	.L_skip_29
    movs	r2, #44
.L_skip_29:
    ldr	r1, =REG_BG2VOFS
    movs	r0, #140
    sub	r0, r0, r2
.L_skip_11:
    strh	r0, [r1, #0]
.L_skip_9:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
