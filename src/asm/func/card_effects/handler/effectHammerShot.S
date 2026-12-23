.file "effectHammerShot.S"
.thumb
EffectHammerShot:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #264
    mov	r8, r0
    movs	r0, #8
    mov	r1, r8
    ldrb	r1, [r1, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldr	r6, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r6, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #120
    beq	.L_skip_5
    cmp	r0, #128
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_6:
    movs	r3, #1
    neg	r3, r3
    str	r3, [sp, #256]
    movs	r6, #0
    movs	r7, #0
    movs	r0, #0
    ldr	r1, =Duelist
    mov	sl, r1
.L_loop_3:
    movs	r5, #0
    add	r2, r0, #1
    mov	r9, r2
    movs	r1, #11
    add	r3, r0, #0
    mul	r3, r1
.L_loop_2:
    add	r0, r5, r3
    ldr	r1, =TargetSelect - Duelist
    add	r1, sl
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    mov	r0, r8
    add	r1, r4, #0
    str	r3, [sp, #260]
    bl	CanTargetFaceUpMonster
    ldr	r3, [sp, #260]
    cmp	r0, #0
    beq	.L_skip_7
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r2, =Duelist + Duelist_cards + 0x4
    add	r1, r1, r2
    ldr	r1, [r1, #0]
    cmp	r1, r7
    bne	.L_skip_8
    add	r6, #1
.L_skip_8:
    cmp	r1, r7
    ble	.L_skip_7
    add	r7, r1, #0
    str	r4, [sp, #256]
    movs	r6, #1
.L_skip_7:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_2
    mov	r0, r9
    cmp	r0, #1
    ble	.L_loop_3
    cmp	r6, #0
    beq	.L_skip_4
    cmp	r6, #1
    beq	.L_skip_9
    ldr	r1, =str_there_are_several_face_up_attack_positio
    mov	r0, sp
    add	r2, r7, #0
    bl	ReplaceNumberInTemplate
    mov	r0, sp
    bl	AskQuestion
    ldr	r0, =EffectContext
    movs	r3, #146
    lsl	r3, r3, #4
    add	r0, r0, r3
    strh	r7, [r0, #0]
.L_loop_4:
    movs	r0, #120
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    mov	r1, r8
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    mov	r3, r8
    ldrh	r3, [r3, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    ldr	r1, [sp, #256]
    bl	DestroyCard
    b	.L_skip_4
.L_skip_5:
    ldr	r0, =0x00F000F0
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_loop_4
    ldr	r5, =Duelist
    ldr	r1, =0x00005668
    add	r0, r5, r1
    ldrb	r4, [r0, #0]
    mov	r0, r8
    add	r1, r4, #0
    bl	CanTargetFaceUpMonster
    cmp	r0, #0
    beq	.L_skip_11
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r0, r5, #0
    add	r0, #40
    add	r1, r1, r0
    movs	r3, #146
    lsl	r3, r3, #4
    add	r2, r6, r3
    ldr	r0, [r1, #0]
    ldrh	r2, [r2, #0]
    cmp	r0, r2
    bne	.L_skip_11
    mov	r1, r8
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    mov	r3, r8
    ldrh	r3, [r3, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    add	r1, r4, #0
    bl	DestroyCard
    b	.L_skip_4
    .ltorg
.L_skip_11:
    movs	r0, #3
    bl	PlaySfx
    b	.L_loop_4
.L_skip_4:
    movs	r0, #0
.L_skip_10:
    add	sp, #264
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
