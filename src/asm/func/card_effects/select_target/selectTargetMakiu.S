.file "selectTargetMakiu.S"
.thumb
SelectTargetMakiu:
    push	{r4, r5, r6, r7, lr}
    ldr	r4, =0xFFFFFE00
    add	sp, r4
    add	r6, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r7, r0, r1
    ldr	r2, [r7, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip
    ldr	r4, =str_select_face_up_5_s_7_or_5_s_7_monster_on
    ldr	r0, =CARD_SUMMONED_SKULL
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    add	r5, sp, #256
.ifdef REGION_JP
    ldr	r0, =0x00002518
.else
    ldr	r0, =0x0000259A
.endif
    add	r4, r4, r0
    add	r0, r5, #0
    mov	r1, sp
    add	r2, r4, #0
    bl	ReplaceStringInTemplate2
    add	r0, r5, #0
    bl	AskQuestion
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r6, #8]
    and	r0, r1
    strb	r0, [r6, #8]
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
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r1, [pc, #24]
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r0, =0xFFFC03FF
    and	r2, r0
    str	r2, [r7, #0]
    b	.L_skip_2
    .hword 0x0000
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip_3:
    movs	r0, #224
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r0, r6, #0
    add	r1, r4, #0
    bl	CanTargetMakiu
    cmp	r0, #0
    beq	.L_skip_4
    add	r0, r6, #0
    add	r1, r4, #0
    bl	SelectEffectTarget
    movs	r0, #1
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #3
    bl	PlaySfx
.L_skip_2:
    movs	r0, #0
.L_skip_5:
    movs	r3, #128
    lsl	r3, r3, #2
    add	sp, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
