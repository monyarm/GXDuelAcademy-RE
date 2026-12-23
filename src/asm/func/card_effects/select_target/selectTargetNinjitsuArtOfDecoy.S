.file "selectTargetNinjitsuArtOfDecoy.S"
.thumb
SelectTargetNinjitsuArtOfDecoy:
    push	{r4, r5, r6, lr}
    sub	sp, #256
    add	r5, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r6, r0, r1
    ldr	r2, [r6, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    ldr	r4, =str_select_5_s_7_as_a_target
.ifdef REGION_JP
    ldr	r0, =0x0000295A
.else
    ldr	r0, =0x000027DE
.endif
    add	r2, r4, r0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
.ifdef REGION_JP
    ldr	r1, =0x00000C14
.else
    ldr	r1, =0x00000B6C
.endif
    add	r4, r4, r1
    add	r0, r4, #0
    bl	AskQuestion
    ldr	r2, [r6, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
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
    str	r2, [r6, #0]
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
    add	r0, r5, #0
    add	r1, r4, #0
    bl	CanTargetNinjitsuArtOfDecoy
    cmp	r0, #0
    beq	.L_skip_4
    add	r0, r5, #0
    add	r1, r4, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    beq	.L_skip_4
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
    add	sp, #256
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
