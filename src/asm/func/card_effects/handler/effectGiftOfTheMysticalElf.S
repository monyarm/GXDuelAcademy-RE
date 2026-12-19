.file "effectGiftOfTheMysticalElf.S"
.thumb
EffectGiftOfTheMysticalElf:
    push	{r4, r5, r6, r7, lr}
    add	r2, r0, #0
    movs	r4, #0
    movs	r0, #8
    ldrb	r1, [r2, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r1, #0
    ldrb	r5, [r2, #0]
    ldr	r0, =PlayerDuelData
    movs	r7, #11
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r6, r0, r2
.L_loop_2:
    add	r3, r1, #1
    add	r0, r1, #0
    mul	r0, r7
    add	r1, r0, r6
    movs	r2, #4
.L_loop:
    ldrb	r0, [r1, #0]
    cmp	r0, #255
    beq	.L_skip_2
    add	r4, #1
.L_skip_2:
    add	r1, #1
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop
    add	r1, r3, #0
    cmp	r1, #1
    ble	.L_loop_2
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    lsl	r2, r4, #2
    add	r2, r2, r4
    lsl	r1, r2, #4
    sub	r1, r1, r2
    lsl	r1, r1, #2
    bl	F_0801AD6C
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
