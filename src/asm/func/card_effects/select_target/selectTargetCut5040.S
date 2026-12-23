.file "selectTargetCut5040.S"
.thumb
SelectTargetCut5040:
@ used only by cut card 5040 (Electromagnetic Bagworm); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, lr}
    sub	sp, #256
    add	r4, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r3, r0, r1
    ldr	r2, [r3, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_13
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #8]
    and	r0, r1
    strb	r0, [r4, #8]
    movs	r5, #0
    movs	r6, #1
.L_loop:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r6, r0
    add	r1, r5, #0
    bl	GetMonsterCardNumber
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r6, r0
    add	r1, r5, #0
    bl	IsMonsterFaceUp
    cmp	r0, #0
    beq	.L_skip_14
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r6, r0
    add	r1, r5, #0
    bl	GetMonsterCardNumber
    cmp	r0, #0
    beq	.L_skip_14
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r6, r0
    add	r1, r5, #0
    bl	F_08015A08
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #7
    beq	.L_skip_15
.L_skip_14:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    movs	r0, #1
    b	.L_skip_16
    .ltorg
.L_skip_13:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_17
    ldr	r0, =0xFFFC03FF
    and	r2, r0
    str	r2, [r3, #0]
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldr	r1, [pc, #48]
    .ifdef REGION_JP
    ldr	r0, =0x0000246A
    .else
    ldr	r0, =0x000024FA
    .endif
    add	r2, r1, r0
    mov	r0, sp
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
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
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_skip_18
    .hword 0x0000
.ifdef REGION_JP
    .word str_select_face_up_5_s_7_or_5_s_7_monster_on + 0x4E
.else
    .word str_select_face_up_5_s_7_or_5_s_7_monster_on + 0x38
.endif
    .ltorg
.L_skip_17:
    movs	r0, #224
    lsl	r0, r0, #16
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_18
    movs	r0, #3
    bl	PlaySfx
.L_skip_18:
    movs	r0, #0
.L_skip_16:
    add	sp, #256
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
