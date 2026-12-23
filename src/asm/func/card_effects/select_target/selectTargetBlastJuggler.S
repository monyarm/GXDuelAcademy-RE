.file "selectTargetBlastJuggler.S"
.thumb
SelectTargetBlastJuggler:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    mov	r8, r0
    movs	r0, #1
    mov	r1, r8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    movs	r2, #248
    lsl	r2, r2, #3
    add	r4, r0, r2
    ldr	r0, [r4, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #1
    beq	.L_skip_2
    cmp	r0, #1
    bgt	.L_skip_3
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r0, #2
    beq	.L_skip_6
    b	.L_skip_5
.L_skip_4:
    movs	r0, #16
    neg	r0, r0
    mov	r1, r8
    ldrb	r1, [r1, #8]
    and	r0, r1
    mov	r2, r8
    strb	r0, [r2, #8]
    movs	r6, #0
    movs	r7, #0
    ldr	r0, =Duelist
    mov	r9, r0
.L_loop_2:
    movs	r5, #0
    movs	r0, #11
    add	r1, r7, #0
    mul	r1, r0
    ldr	r0, =TargetSelect - Duelist
    add	r0, r9
    add	r4, r1, r0
.L_loop:
    ldrb	r1, [r4, #0]
    mov	r0, r8
    bl	CanTargetBlastJuggler
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_7
    add	r6, #1
    cmp	r6, #1
    bgt	.L_skip_8
.L_skip_7:
    add	r4, #1
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    add	r7, #1
    cmp	r7, #1
    ble	.L_loop_2
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =0x00E000E0
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r1, r4, #0
    mov	r0, r8
    bl	CanTargetBlastJuggler
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_9
    movs	r5, #1
    mov	r2, r8
    ldrb	r2, [r2, #8]
    lsl	r0, r2, #28
    movs	r1, #0
    cmp	r0, #0
    beq	.L_skip_10
    mov	r3, r8
    add	r3, #9
    add	r2, r0, #0
.L_loop_3:
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    cmp	r4, r0
    bne	.L_skip_11
    movs	r5, #0
.L_skip_11:
    add	r1, #1
    lsr	r0, r2, #28
    cmp	r1, r0
    blt	.L_loop_3
.L_skip_10:
    cmp	r5, #0
    beq	.L_skip_9
    mov	r0, r8
    add	r1, r4, #0
    bl	SelectEffectTarget
    mov	r1, r8
    ldrb	r1, [r1, #8]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r0, #1
    bhi	.L_skip
    ldr	r2, =EffectContext
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
    b	.L_skip_12
    .ltorg
.L_skip:
    movs	r0, #1
    b	.L_return
.L_skip_9:
    movs	r0, #3
    bl	PlaySfx
    b	.L_skip_5
.L_skip_6:
    ldr	r0, =str_select_2nd_monster_to_destroy
    bl	AskQuestion
    ldr	r0, [r4, #0]
    ldr	r1, =0xFFFC03FF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #3
    orr	r0, r1
    str	r0, [r4, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, .L_pool_1
    bl	AskQuestion
    ldr	r2, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r2, r2, r1
.L_skip_12:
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
.L_skip_5:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
.L_pool_1:
    .word str_select_monster_to_destroy
    .ltorg
