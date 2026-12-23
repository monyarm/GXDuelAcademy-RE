.file "effectWidespreadRuin.S"
.thumb
EffectWidespreadRuin:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #256
    mov	r8, r0
    movs	r0, #8
    mov	r1, r8
    ldrb	r1, [r1, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r2, =EffectContext
    ldr	r3, =EffectContext_handler_step
    add	r0, r2, r3
    ldrb	r0, [r0, #0]
    cmp	r0, #120
    beq	.L_skip_3
    cmp	r0, #128
    beq	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    movs	r6, #1
    neg	r6, r6
    movs	r5, #255
    mov	r9, r5
    movs	r5, #0
    movs	r4, #0
    ldr	r0, =Duelist
    mov	ip, r0
    mov	r1, r8
    ldrb	r7, [r1, #0]
    lsl	r2, r7, #31
    mov	sl, r2
.L_loop:
    mov	r3, sl
    lsr	r1, r3, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #11
    mul	r0, r1
    add	r0, r4, r0
    ldr	r1, =TargetSelect
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_5
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    mov	r0, ip
    add	r0, #40
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    cmp	r1, r6
    bne	.L_skip_6
    add	r5, #1
.L_skip_6:
    cmp	r1, r6
    ble	.L_skip_5
    add	r6, r1, #0
    mov	r9, r3
    movs	r5, #1
.L_skip_5:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    mov	r2, r9
    cmp	r2, #255
    bne	.L_skip_7
    b	.L_skip_2
.L_skip_7:
    cmp	r5, #1
    beq	.L_skip_8
    movs	r0, #1
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_9
.L_skip_8:
    lsl	r0, r7, #31
    lsr	r0, r0, #31
    mov	r3, r8
    ldrh	r3, [r3, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    mov	r1, r9
    bl	DestroyCard
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r1, =str_there_are_several_face_up_attack_positio
    mov	r0, sp
    add	r2, r6, #0
    bl	ReplaceNumberInTemplate
    mov	r0, sp
    bl	AskQuestion
    ldr	r0, =EffectContext
    movs	r5, #146
    lsl	r5, r5, #4
    add	r1, r0, r5
    strh	r6, [r1, #0]
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    movs	r1, #120
    strb	r1, [r0, #0]
.L_loop_2:
    movs	r0, #120
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    mov	r2, r8
    ldrb	r2, [r2, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    movs	r3, #1
    mov	sl, r3
    sub	r1, r3, r1
    lsl	r1, r1, #4
    movs	r0, #240
    lsl	r0, r1
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_loop_2
    ldr	r5, =Duelist
    mov	r9, r5
    ldr	r0, =0x00005668
    add	r0, r9
    ldrb	r4, [r0, #0]
    movs	r3, #127
    add	r0, r4, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r7, r1, r0
    add	r1, r7, r5
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r2, r0, #31
    lsr	r0, r0, #24
    and	r3, r0
    add	r1, #51
    ldrb	r0, [r1, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #31
    lsl	r0, r0, #26
    lsr	r0, r0, #31
    mov	ip, r0
    mov	r0, r8
    ldrb	r6, [r0, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    mov	r5, sl
    sub	r0, r5, r0
    cmp	r2, r0
    bne	.L_skip_11
    cmp	r3, #0
    bne	.L_skip_11
    cmp	r1, #0
    beq	.L_skip_11
    mov	r0, ip
    cmp	r0, #0
    bne	.L_skip_11
    mov	r0, r9
    add	r0, #40
    add	r0, r7, r0
    ldr	r2, =EffectContext
    movs	r3, #146
    lsl	r3, r3, #4
    add	r1, r2, r3
    ldr	r0, [r0, #0]
    ldrh	r1, [r1, #0]
    cmp	r0, r1
    bne	.L_skip_11
    mov	r0, sl
    and	r0, r6
    movs	r1, #1
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r1, =0x00008001
.L_skip_12:
    add	r0, r1, #0
    add	r1, r4, #0
    movs	r2, #1
    bl	QueueActionParams
    mov	r5, r8
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    mov	r1, r8
    ldrh	r1, [r1, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    add	r1, r4, #0
    bl	DestroyCard
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    movs	r0, #3
    bl	PlaySfx
    b	.L_loop_2
.L_skip_2:
    movs	r0, #0
.L_skip_10:
    add	sp, #256
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
