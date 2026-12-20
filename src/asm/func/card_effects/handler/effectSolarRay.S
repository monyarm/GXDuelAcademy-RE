.file "effectSolarRay.S"
.thumb
EffectSolarRay:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_8
    movs	r6, #0
    movs	r4, #0
    ldr	r7, =TargetSelect
.L_loop:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    add	r0, r4, r0
    add	r0, r0, r7
    ldrb	r1, [r0, #0]
    cmp	r1, #255
    beq	.L_skip_9
    add	r0, r5, #0
    bl	CallCanTarget
    cmp	r0, #0
    beq	.L_skip_9
    add	r6, #1
.L_skip_9:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    cmp	r6, #0
    ble	.L_skip_8
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    lsl	r2, r6, #2
    add	r2, r2, r6
    lsl	r1, r2, #4
    sub	r1, r1, r2
    lsl	r1, r1, #3
    bl	InflictDamage
.L_skip_8:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
