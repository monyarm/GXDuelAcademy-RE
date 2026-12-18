.file "effectGraverobbersRetribution.S"
.thumb
EffectGraverobbersRetribution:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r3, r0, #0
    movs	r0, #8
    ldrb	r1, [r3, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, [r3, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #152
    lsl	r1, r1, #7
    cmp	r0, r1
    bne	.L_skip
    movs	r2, #0
    mov	r8, r2
    movs	r5, #0
    ldr	r6, =PlayerDuelData
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r4
    add	r1, r1, r6
    ldrb	r0, [r1, #31]
    lsr	r2, r0, #3
    add	r1, #32
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #5
    orr	r0, r2
    mov	r9, r3
    cmp	r8, r0
    bge	.L_skip_2
    add	r7, r6, #0
    mov	r1, r9
    lsl	r3, r1, #31
    movs	r6, #1
    ldr	r2, =0x00002A24
    add	r2, r2, r7
    mov	ip, r2
.L_loop:
    lsr	r0, r3, #31
    sub	r0, r6, r0
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r5, r1
    add	r1, ip
    movs	r0, #127
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r0, r3, #31
    sub	r0, r6, r0
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r5, r1
    add	r1, ip
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r4
    add	r2, r2, r0
    add	r2, r2, r7
    add	r2, #48
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #27
    lsr	r0, r0, #27
    cmp	r0, #20
    bhi	.L_skip_3
    movs	r0, #1
    add	r8, r0
.L_skip_3:
    add	r5, #1
    lsr	r0, r3, #31
    sub	r0, r6, r0
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r1, r7
    ldrb	r0, [r1, #31]
    lsr	r2, r0, #3
    add	r1, #32
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #5
    orr	r0, r2
    cmp	r5, r0
    blt	.L_loop
.L_skip_2:
    mov	r2, r9
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #100
    mov	r2, r8
    mul	r2, r1
    add	r1, r2, #0
    bl	F_0801ABF0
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
