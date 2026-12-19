.file "effectMagicalPlantMandragola.S"
.thumb
EffectMagicalPlantMandragola:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    mov	r8, r0
    movs	r0, #8
    mov	r1, r8
    ldrb	r1, [r1, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_42
    movs	r1, #0
    ldr	r2, =PlayerDuelData
    mov	r9, r2
.L_loop_4:
    add	r7, r1, #1
    movs	r0, #11
    mul	r1, r0
    ldr	r0, =TargetSelect - PlayerDuelData
    add	r0, r9
    add	r5, r1, r0
    movs	r6, #9
.L_loop_3:
    ldrb	r4, [r5, #0]
    cmp	r4, #255
    beq	.L_skip_43
    mov	r0, r8
    add	r1, r4, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip_43
    add	r0, r4, #0
    bl	F_08019670
.L_skip_43:
    add	r5, #1
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loop_3
    add	r1, r7, #0
    cmp	r1, #1
    ble	.L_loop_4
.L_skip_42:
    movs	r0, #0
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
