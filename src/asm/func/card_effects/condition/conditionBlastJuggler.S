.file "conditionBlastJuggler.S"
.thumb
ConditionBlastJuggler:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    mov	r8, r0
    ldr	r4, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r0, r4, r1
    ldrb	r2, [r0, #0]
    lsl	r1, r2, #30
    mov	r3, r8
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #31
    lsr	r1, r1, #31
    lsr	r0, r0, #31
    cmp	r1, r0
    bne	.L_skip
    movs	r0, #28
    and	r0, r2
    cmp	r0, #4
    bne	.L_skip
    mov	r5, r8
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r0, r2, #24
    add	r2, r0, #0
    movs	r1, #3
    bl	CanTributeCard
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop:
    movs	r0, #1
    b	.L_return
.L_skip_2:
    movs	r6, #0
    movs	r7, #0
    mov	r9, r4
.L_loop_3:
    movs	r5, #0
    movs	r0, #11
    add	r1, r7, #0
    mul	r1, r0
    ldr	r0, =TargetSelect - Duelist
    add	r0, r9
    add	r4, r1, r0
.L_loop_2:
    ldrb	r1, [r4, #0]
    mov	r0, r8
    bl	CanTargetBlastJuggler
    cmp	r0, #0
    beq	.L_skip_3
    add	r6, #1
    cmp	r6, #1
    bgt	.L_loop
.L_skip_3:
    add	r4, #1
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_2
    add	r7, #1
    cmp	r7, #1
    ble	.L_loop_3
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
