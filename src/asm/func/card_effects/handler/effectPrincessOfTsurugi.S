.file "effectPrincessOfTsurugi.S"
.thumb
EffectPrincessOfTsurugi:
    push	{r4, r5, r6, r7, lr}
    add	r1, r0, #0
    movs	r3, #0
    movs	r0, #8
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    movs	r2, #5
    ldrb	r4, [r1, #0]
    lsl	r1, r4, #31
    ldr	r7, =TargetSelect
    movs	r6, #1
    movs	r5, #11
.L_loop:
    lsr	r0, r1, #31
    sub	r0, r6, r0
    mul	r0, r5
    add	r0, r2, r0
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip_2
    add	r3, #1
.L_skip_2:
    add	r2, #1
    cmp	r2, #10
    ble	.L_loop
    cmp	r3, #0
    ble	.L_skip
    lsl	r1, r4, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    lsl	r1, r3, #5
    sub	r1, r1, r3
    lsl	r1, r1, #2
    add	r1, r1, r3
    lsl	r1, r1, #2
    bl	InflictDamage
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
