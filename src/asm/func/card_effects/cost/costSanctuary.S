.file "costSanctuary.S"
.thumb
CostSanctuary:
@ name: low confidence, shared by Archlord Zerato; Light of Judgment
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #128
    add	r6, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r4, r0, r1
    ldrh	r2, [r4, #0]
    lsl	r0, r2, #22
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =DuelState
    ldr	r1, [r1, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r2, r2, #24
    bl	F_08018518
    movs	r0, #1
    b	.L_skip_3
    .ltorg
.L_skip:
    ldr	r1, =str_select_5_s_7_monster_in_your_hand_to_dis
.ifdef REGION_JP
    ldr	r0, =0x00003F90
.else
    ldr	r0, =0x00003E8E
.endif
    add	r2, r1, r0
    mov	r0, sp
    bl	ReplaceStringInTemplate2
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
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #6
    movs	r1, #0
    bl	ClearZoneEffects
    movs	r5, #0
    ldr	r1, =Duelist
    mov	sl, r1
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mov	r9, r2
    mov	r1, r9
    mul	r1, r0
    add	r1, sl
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r5, r0
    bge	.L_skip_5
    mov	r8, sl
    mov	r7, r9
.L_loop:
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mul	r0, r7
    add	r0, r5, r0
    ldr	r1, =Duelist_hand
    add	r1, r8
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r4, #7
    mul	r1, r7
    add	r0, r0, r1
    add	r0, r8
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #20
    bhi	.L_skip_6
    add	r0, r4, #0
    movs	r1, #1
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_6
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_skip_6:
    add	r5, #1
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mov	r1, r9
    mul	r1, r0
    add	r1, sl
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r5, r0
    blt	.L_loop
.L_skip_5:
    ldr	r5, =EffectContext
    ldrh	r6, [r6, #0]
    lsr	r1, r6, #1
    movs	r2, #251
    lsl	r2, r2, #3
    add	r0, r5, r2
    strb	r1, [r0, #0]
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    movs	r1, #1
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
    movs	r2, #248
    lsl	r2, r2, #3
    add	r5, r5, r2
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #0]
.L_skip_4:
    movs	r0, #0
.L_skip_3:
    add	sp, #128
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
