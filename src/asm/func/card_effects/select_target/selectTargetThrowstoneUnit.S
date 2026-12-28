.file "selectTargetThrowstoneUnit.S"
.thumb
SelectTargetThrowstoneUnit:
.ifdef REGION_JP
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #260
    add	r7, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r4, r0, r1
    ldr	r0, [r4, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #1
    beq	.L_jp
    cmp	r0, #1
    bgt	.L_jp_2
    cmp	r0, #0
    beq	.L_jp_3
    b	.L_jp_4
    .ltorg
.L_jp_2:
    cmp	r0, #2
    bne	.L_jp_5
    b	.L_jp_6
.L_jp_5:
    b	.L_jp_4
.L_jp_3:
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r7, #8]
    and	r0, r2
    strb	r0, [r7, #8]
    ldr	r1, =str_select_5_s_7_monster_to_offer
    ldr	r3, =0x00003730
    add	r2, r1, r3
    mov	r0, sp
    bl	ReplaceStringInTemplate2
    mov	r0, sp
.L_jp_17:
    bl	AskQuestion
    ldr	r2, [r4, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =~EffectContext_select_target_step_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
    b	.L_jp_7
    .ltorg
.L_jp:
    movs	r0, #240
    bl	PickFieldLocation
    cmp	r0, #0
    bne	.L_jp_8
    b	.L_jp_7
.L_jp_8:
    ldr	r4, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_picked_location
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    mov	r9, r0
    cmp	r0, #255
    bne	.L_jp_9
    b	.L_jp_10
.L_jp_9:
    movs	r1, #127
    and	r1, r0
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    mov	r3, r9
    lsr	r2, r3, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r4
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #15
    beq	.L_jp_11
    b	.L_jp_10
.L_jp_11:
    ldrh	r0, [r7, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    mov	r0, r9
    movs	r1, #3
    bl	CanTributeCard
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_jp_12
    b	.L_jp_10
.L_jp_12:
    movs	r1, #0
    str	r1, [sp, #256]
.L_jp_16:
    movs	r2, #0
    mov	ip, r2
    movs	r0, #11
    ldr	r3, [sp, #256]
    mul	r0, r3
    ldr	r1, =TargetSelect
    add	r5, r0, r1
.L_jp_15:
    ldrb	r2, [r5, #0]
    cmp	r2, #255
    beq	.L_jp_13
    cmp	r2, r9
    beq	.L_jp_13
    movs	r3, #127
    mov	r8, r3
    add	r0, r2, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r6, #128
    lsr	r0, r2, #7
    ldr	r2, =DUELIST_SIZE
    mov	sl, r2
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r4, r1, r0
    ldr	r0, =Duelist
    add	r2, r4, r0
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    mov	r1, r8
    and	r1, r0
    cmp	r1, #0
    bne	.L_jp_13
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_jp_13
    ldr	r3, =Duelist
    add	r3, #44
    add	r3, r4, r3
    ldrh	r1, [r7, #0]
    lsl	r2, r1, #23
    lsr	r1, r2, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    add	r0, r6, #0
    and	r0, r2
    lsr	r0, r0, #7
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    ldr	r4, =Duelist
    add	r4, #40
    add	r1, r1, r4
    ldr	r2, [r3, #0]
    ldr	r0, [r1, #0]
    cmp	r2, r0
    bls	.L_jp_14
.L_jp_13:
    add	r5, #1
    movs	r3, #1
    add	ip, r3
    mov	r0, ip
    cmp	r0, #4
    ble	.L_jp_15
    ldr	r1, [sp, #256]
    add	r1, #1
    str	r1, [sp, #256]
    cmp	r1, #1
    ble	.L_jp_16
    b	.L_jp_10
    .ltorg
.L_jp_6:
    ldr	r0, =str_select_monster_to_destroy
    b	.L_jp_17
    .ltorg
.L_jp_4:
    ldr	r0, =0x00E000E0
    bl	PickFieldLocation
    cmp	r0, #0
    bne	.L_jp_18
    b	.L_jp_7
.L_jp_18:
    ldr	r5, =Duelist
    ldr	r2, =TargetSelect - Duelist + TargetSelect_picked_location
    add	r0, r5, r2
    ldrb	r4, [r0, #0]
    ldrh	r0, [r7, #0]
    lsl	r3, r0, #23
    lsr	r1, r3, #24
    movs	r2, #127
    mov	r9, r2
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r0, #128
    mov	r8, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r6, =DUELIST_SIZE
    mul	r0, r6
    add	r1, r1, r0
    add	r0, r5, #0
    add	r0, #40
    add	r1, r1, r0
    ldr	r2, [r1, #0]
    lsr	r3, r3, #24
    ldrb	r1, [r7, #11]
    cmp	r1, r3
    bne	.L_jp_19
    ldrb	r3, [r7, #10]
    lsl	r2, r3, #8
    ldrb	r0, [r7, #9]
    orr	r2, r0
.L_jp_19:
    add	r0, r4, #0
    mov	r1, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r4, #0
    mov	r3, r8
    and	r0, r3
    asr	r0, r0, #7
    mul	r0, r6
    add	r1, r1, r0
    add	r0, r5, #0
    add	r0, #44
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    cmp	r0, r2
    bhi	.L_jp_10
    add	r0, r7, #0
    add	r1, r4, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    beq	.L_jp_10
    movs	r0, #1
    b	.L_jp_20
    .ltorg
.L_jp_14:
    mov	r0, r9
    mov	r1, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, r9
    and	r0, r6
    asr	r0, r0, #7
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r1, [r1, #0]
    add	r0, r7, #0
    bl	AddEffectTargetU16
    add	r0, r7, #0
    mov	r1, r9
    bl	SelectEffectTarget
    ldrb	r3, [r7, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldrh	r7, [r7, #0]
    lsl	r3, r7, #23
    lsr	r2, r3, #24
    mov	r1, r8
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    and	r6, r3
    lsr	r1, r6, #7
    mov	r3, sl
    mul	r3, r1
    add	r1, r3, #0
    add	r2, r2, r1
    ldr	r1, =Duelist
    add	r2, r2, r1
    ldrh	r2, [r2, #36]
    lsl	r2, r2, #17
    lsr	r2, r2, #17
    mov	r1, r9
    bl	TributeCard
    ldr	r2, =EffectContext
    movs	r3, #248
    lsl	r3, r3, #3
    add	r2, r2, r3
    ldr	r3, [r2, #0]
    lsl	r1, r3, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =~EffectContext_select_target_step_MASK
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_jp_7
    .ltorg
.L_jp_10:
    movs	r0, #3
    bl	PlaySfx
.L_jp_7:
    movs	r0, #0
.L_jp_20:
    add	sp, #260
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
.else
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #272
    mov	r9, r0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #1
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r0, #1
    bgt	.L_skip_3
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_3:
    cmp	r0, #2
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_5
.L_skip_4:
    movs	r0, #16
    neg	r0, r0
    mov	r2, r9
    ldrb	r2, [r2, #8]
    and	r0, r2
    mov	r3, r9
    strb	r0, [r3, #8]
    movs	r0, #0
    str	r0, [sp, #260]
.L_loop_3:
    mov	r1, r9
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    ldr	r2, [sp, #260]
    add	r0, r2, r0
    ldr	r3, =Duelist
    ldr	r1, =TargetSelect - Duelist
    add	r4, r3, r1
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    mov	sl, r0
    cmp	r0, #255
    beq	.L_skip_8
    movs	r1, #127
    and	r1, r0
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    mov	r3, sl
    lsr	r2, r3, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    ldr	r1, =Duelist
    add	r0, r0, r1
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #15
    bne	.L_skip_8
    mov	r3, r9
    ldrh	r3, [r3, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    mov	r0, sl
    movs	r1, #3
    bl	CanTributeCard
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_8
    movs	r0, #0
    str	r0, [sp, #256]
    str	r4, [sp, #268]
.L_loop_2:
    movs	r1, #0
    mov	r8, r1
    movs	r0, #11
    ldr	r2, [sp, #256]
    mul	r0, r2
    ldr	r3, [sp, #268]
    add	r7, r0, r3
.L_loop:
    ldrb	r2, [r7, #0]
    cmp	r2, #255
    beq	.L_skip_9
    cmp	r2, sl
    beq	.L_skip_9
    movs	r6, #127
    add	r0, r2, #0
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r5, #128
    lsr	r0, r2, #7
    ldr	r2, =DUELIST_SIZE
    mov	ip, r2
    mov	r3, ip
    mul	r3, r0
    add	r0, r3, #0
    add	r4, r1, r0
    ldr	r0, =Duelist
    add	r2, r4, r0
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_9
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_9
    ldr	r3, =Duelist
    add	r3, #44
    add	r3, r4, r3
    mov	r1, r9
    ldrh	r1, [r1, #0]
    lsl	r2, r1, #23
    lsr	r1, r2, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    and	r5, r2
    lsr	r0, r5, #7
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    ldr	r0, =Duelist + Duelist_cards + 0x4
    add	r1, r1, r0
    ldr	r2, [r3, #0]
    ldr	r0, [r1, #0]
    cmp	r2, r0
    bhi	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    add	r7, #1
    movs	r1, #1
    add	r8, r1
    mov	r2, r8
    cmp	r2, #4
    ble	.L_loop
    ldr	r3, [sp, #256]
    add	r3, #1
    str	r3, [sp, #256]
    cmp	r3, #1
    ble	.L_loop_2
.L_skip_8:
    ldr	r0, [sp, #260]
    add	r0, #1
    str	r0, [sp, #260]
    cmp	r0, #4
    bgt	.L_skip_11
    b	.L_loop_3
.L_skip_11:
    movs	r0, #1
    b	.L_skip_12
    .ltorg
.L_skip_2:
    movs	r0, #240
    bl	PickFieldLocation
    cmp	r0, #0
    bne	.L_skip_13
    b	.L_skip_14
.L_skip_13:
    ldr	r4, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_picked_location
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    mov	sl, r0
    cmp	r0, #255
    bne	.L_skip_15
    b	.L_skip_16
.L_skip_15:
    movs	r1, #127
    and	r1, r0
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    mov	r3, sl
    lsr	r2, r3, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r4
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #15
    beq	.L_skip_17
    b	.L_skip_16
.L_skip_17:
    mov	r0, r9
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    mov	r0, sl
    movs	r1, #3
    bl	CanTributeCard
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_18
    b	.L_skip_16
.L_skip_18:
    movs	r1, #0
    str	r1, [sp, #256]
    ldr	r2, =Duelist
    ldr	r3, =TargetSelect - Duelist
    add	r2, r2, r3
    mov	ip, r2
.L_loop_5:
    movs	r0, #0
    mov	r8, r0
    movs	r0, #11
    ldr	r1, [sp, #256]
    mul	r0, r1
    mov	r2, ip
    add	r5, r0, r2
.L_loop_4:
    ldrb	r2, [r5, #0]
    cmp	r2, #255
    beq	.L_skip_19
    cmp	r2, sl
    beq	.L_skip_19
    movs	r7, #127
    add	r0, r2, #0
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r6, #128
    lsr	r0, r2, #7
    ldr	r3, =DUELIST_SIZE
    mul	r0, r3
    add	r4, r1, r0
    ldr	r0, =Duelist
    add	r2, r4, r0
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r7, #0
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_19
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_19
    ldr	r3, =Duelist
    add	r3, #44
    add	r3, r4, r3
    mov	r1, r9
    ldrh	r1, [r1, #0]
    lsl	r2, r1, #23
    lsr	r1, r2, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    add	r0, r6, #0
    and	r0, r2
    lsr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r4, =Duelist
    add	r4, #40
    add	r1, r1, r4
    ldr	r2, [r3, #0]
    ldr	r0, [r1, #0]
    cmp	r2, r0
    bhi	.L_skip_19
    b	.L_skip_20
.L_skip_19:
    add	r5, #1
    movs	r3, #1
    add	r8, r3
    mov	r0, r8
    cmp	r0, #4
    ble	.L_loop_4
    ldr	r1, [sp, #256]
    add	r1, #1
    str	r1, [sp, #256]
    cmp	r1, #1
    ble	.L_loop_5
    b	.L_skip_16
    .ltorg
.L_skip_7:
    movs	r2, #0
    str	r2, [sp, #256]
    ldr	r3, =Duelist
    mov	sl, r3
    mov	ip, sl
    movs	r0, #0
    str	r0, [sp, #264]
.L_loop_7:
    movs	r1, #0
    mov	r8, r1
    ldr	r0, =TargetSelect - Duelist
    add	r0, sl
    ldr	r2, [sp, #264]
    add	r7, r2, r0
.L_loop_6:
    ldrb	r2, [r7, #0]
    cmp	r2, #255
    beq	.L_skip_21
    movs	r6, #127
    add	r0, r2, #0
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r4, #128
    lsr	r0, r2, #7
    ldr	r3, =DUELIST_SIZE
    mul	r0, r3
    add	r5, r1, r0
    mov	r1, ip
    add	r0, r5, r1
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_21
    mov	r0, r9
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r0, r2, #24
    and	r4, r0
    lsr	r0, r4, #7
    mul	r0, r3
    add	r1, r1, r0
    mov	r0, sl
    add	r0, #40
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    lsr	r2, r2, #24
    mov	r3, r9
    ldrb	r3, [r3, #11]
    cmp	r3, r2
    bne	.L_skip_22
    mov	r0, r9
    ldrb	r0, [r0, #10]
    lsl	r1, r0, #8
    mov	r2, r9
    ldrb	r2, [r2, #9]
    orr	r1, r2
.L_skip_22:
    ldr	r3, =Duelist + Duelist_cards + 0x8
    add	r0, r5, r3
    ldr	r0, [r0, #0]
    cmp	r0, r1
    bhi	.L_skip_21
    b	.L_skip_23
.L_skip_21:
    add	r7, #1
    movs	r0, #1
    add	r8, r0
    mov	r1, r8
    cmp	r1, #4
    ble	.L_loop_6
    ldr	r2, [sp, #264]
    add	r2, #11
    str	r2, [sp, #264]
    ldr	r3, [sp, #256]
    add	r3, #1
    str	r3, [sp, #256]
    cmp	r3, #1
    ble	.L_loop_7
    b	.L_skip_12
    .ltorg
.L_skip_5:
    ldr	r0, =0x00E000E0
    bl	PickFieldLocation
    cmp	r0, #0
    bne	.L_skip_24
    b	.L_skip_14
.L_skip_24:
    ldr	r5, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_picked_location
    add	r0, r5, r1
    ldrb	r4, [r0, #0]
    mov	r2, r9
    ldrh	r2, [r2, #0]
    lsl	r3, r2, #23
    lsr	r1, r3, #24
    movs	r0, #127
    mov	r8, r0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r7, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r6, =DUELIST_SIZE
    mul	r0, r6
    add	r1, r1, r0
    add	r0, r5, #0
    add	r0, #40
    add	r1, r1, r0
    ldr	r2, [r1, #0]
    lsr	r3, r3, #24
    mov	r1, r9
    ldrb	r1, [r1, #11]
    cmp	r1, r3
    bne	.L_skip_25
    mov	r3, r9
    ldrb	r3, [r3, #10]
    lsl	r2, r3, #8
    mov	r0, r9
    ldrb	r0, [r0, #9]
    orr	r2, r0
.L_skip_25:
    add	r0, r4, #0
    mov	r1, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r4, #0
    and	r0, r7
    asr	r0, r0, #7
    mul	r0, r6
    add	r1, r1, r0
    add	r0, r5, #0
    add	r0, #44
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    cmp	r0, r2
    bhi	.L_skip_16
    mov	r0, r9
    add	r1, r4, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    beq	.L_skip_16
    movs	r0, #1
    b	.L_skip_12
    .ltorg
.L_skip_10:
    ldr	r1, =str_select_5_s_7_monster_to_offer
    ldr	r3, =0x00003562
    add	r2, r1, r3
    mov	r0, sp
    bl	ReplaceStringInTemplate2
    mov	r0, sp
.L_loop_9:
    bl	AskQuestion
    ldr	r2, =EffectContext
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
.L_loop_8:
    ldr	r3, [r2, #0]
    lsl	r1, r3, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =~EffectContext_select_target_step_MASK
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_skip_14
    .ltorg
.L_skip_20:
    mov	r0, sl
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, sl
    and	r0, r6
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r1, [r1, #0]
    mov	r0, r9
    bl	AddEffectTargetU16
    mov	r0, r9
    mov	r1, sl
    bl	SelectEffectTarget
    mov	r3, r9
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mov	r1, r9
    ldrh	r1, [r1, #0]
    lsl	r3, r1, #23
    lsr	r2, r3, #24
    add	r1, r7, #0
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    and	r6, r3
    lsr	r1, r6, #7
    ldr	r3, =DUELIST_SIZE
    mul	r1, r3
    add	r2, r2, r1
    ldr	r1, =Duelist
    add	r2, r2, r1
    ldrh	r2, [r2, #36]
    lsl	r2, r2, #17
    lsr	r2, r2, #17
    mov	r1, sl
    bl	TributeCard
    ldr	r2, =EffectContext
    movs	r3, #248
    lsl	r3, r3, #3
    add	r2, r2, r3
    b	.L_loop_8
    .ltorg
.L_skip_23:
    ldr	r0, =str_select_monster_to_destroy
    b	.L_loop_9
    .ltorg
.L_skip_16:
    movs	r0, #3
    bl	PlaySfx
.L_skip_14:
    movs	r0, #0
.L_skip_12:
    add	sp, #272
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
.endif
