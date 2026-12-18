.file "canTargetElementalHeroThunderGiant.S"
.thumb
CanTargetElementalHeroThunderGiant:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    str	r4, [sp, #0]
    ldr	r1, =PlayerDuelData
    mov	r9, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r2, r0, #24
    movs	r5, #127
    add	r1, r5, #0
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r0, #24
    movs	r1, #128
    mov	r8, r1
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r7
    add	r2, r2, r1
    movs	r3, #40
    add	r3, r9
    mov	sl, r3
    add	r2, sl
    ldr	r6, [r2, #0]
    lsr	r0, r0, #24
    movs	r1, #14
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    add	r2, r4, #0
    and	r2, r5
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    add	r0, r4, #0
    mov	r3, r8
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r4, r1, r0
    mov	r0, r9
    add	r3, r4, r0
    ldr	r1, [r3, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    add	r0, r3, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    add	r0, r2, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bhi	.L_skip_2
    mov	r1, sl
    add	r0, r4, r1
    ldr	r0, [r0, #0]
    cmp	r0, r6
    bcs	.L_skip
.L_loop:
    movs	r0, #1
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, [sp, #0]
    bl	F_080122EC
    cmp	r0, r6
    blt	.L_loop
.L_skip:
    movs	r0, #0
.L_skip_3:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
