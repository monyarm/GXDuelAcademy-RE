.file "selectTargetDragonSeeker.S"
.thumb
SelectTargetDragonSeeker:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #128
    mov	r8, r0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r2, r0, r1
    ldr	r3, [r2, #0]
    lsl	r0, r3, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #16
    neg	r0, r0
    mov	r3, r8
    ldrb	r3, [r3, #8]
    and	r0, r3
    mov	r1, r8
    strb	r0, [r1, #8]
    movs	r7, #0
    ldr	r3, =TargetSelect
    mov	sl, r3
    mov	r9, r2
.L_loop_2:
    movs	r6, #0
    movs	r0, #11
    mul	r0, r7
    mov	r1, sl
    add	r4, r0, r1
.L_loop:
    ldrb	r5, [r4, #0]
    cmp	r5, #255
    beq	.L_skip_2
    add	r1, r5, #0
    mov	r0, r8
    bl	CanTargetDragonSeeker
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #1
    mov	r2, r8
    ldrb	r2, [r2, #0]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r2, =str_select_5_s_7_monster_to_destroy
    mov	r0, sp
    add	r1, r2, #0
.ifdef REGION_JP
    ldr	r3, =0x00002C84
.else
    ldr	r3, =0x00002B62
.endif
    add	r2, r2, r3
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
    mov	r0, r9
    ldr	r2, [r0, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    mov	r1, r9
    str	r0, [r1, #0]
    b	.L_skip_4
    .ltorg
.L_skip_2:
    add	r4, #1
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop
    add	r7, #1
    cmp	r7, #1
    ble	.L_loop_2
    movs	r0, #1
    b	.L_skip_5
.L_skip:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r0, =0xFFFC03FF
    and	r3, r0
    str	r3, [r2, #0]
    b	.L_skip_4
    .ltorg
.L_skip_6:
    ldr	r0, [pc, #44]
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r1, r4, #0
    mov	r0, r8
    bl	CanTargetDragonSeeker
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_7
    mov	r0, r8
    add	r1, r4, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    beq	.L_skip_7
    movs	r0, #1
    b	.L_skip_5
    lsl	r0, r4, #3
    lsl	r0, r4, #3
    .ltorg
.L_skip_3:
    mov	r0, r8
    add	r1, r5, #0
    bl	SelectEffectTarget
    movs	r0, #1
    b	.L_skip_5
.L_skip_7:
    movs	r0, #3
    bl	PlaySfx
.L_skip_4:
    movs	r0, #0
.L_skip_5:
    add	sp, #128
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
