.file "effectEarthquake.S"
.thumb
EffectEarthquake:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r7, r0, #0
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    ldr	r1, =PlayerDuelData
    mov	r8, r1
    movs	r1, #11
    mov	r9, r1
.L_loop_2:
    movs	r4, #0
    add	r6, r0, #1
    mov	r5, r9
    mul	r5, r0
.L_loop:
    add	r0, r4, r5
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, r8
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_2
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r8
    add	r0, #51
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_2
    lsl	r0, r1, #26
    cmp	r0, #0
    blt	.L_skip_2
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    add	r1, r3, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_0801A36C
.L_skip_2:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    add	r0, r6, #0
    cmp	r0, #1
    ble	.L_loop_2
.L_skip:
    movs	r0, #0
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
