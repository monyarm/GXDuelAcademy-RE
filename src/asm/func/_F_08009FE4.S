.file "_F_08009FE4.S"
.thumb
F_08009FE4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r6, r0, #0
    add	r7, r1, #0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r2, [sp, #0]
    bl	F_0800DE44
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	r8, r0
    movs	r0, #1
    mov	sl, r0
    mov	r1, r8
    cmp	r1, #0
    ble	.L_skip
    ldr	r3, =PlayerDuelData
    mov	r9, r3
    mov	r4, r8
    sub	r4, #1
    add	r0, r6, #0
    add	r1, r7, #0
    add	r2, r4, #0
    bl	F_0800DF04
    add	r5, r0, #0
    add	r0, r6, #0
    add	r1, r7, #0
    add	r2, r4, #0
    bl	F_0800DF04
    movs	r1, #127
    and	r1, r5
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r1, #128
    and	r1, r0
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r9
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #17
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_skip_2:
    cmp	r0, #0
    beq	.L_skip_3
    mov	r2, r8
    sub	r2, #1
    add	r0, r6, #0
    add	r1, r7, #0
    bl	F_0800DF04
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    bl	F_08091FCC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_4
.L_skip_3:
    movs	r0, #0
.L_skip_4:
    mov	r9, r0
    mov	r0, r8
    cmp	r0, #1
    beq	.L_skip_5
    lsl	r0, r0, #1
    add	r0, r8
    ldr	r2, =PlayerDuelData
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r6
    add	r1, r1, r2
    ldrb	r1, [r1, #27]
    lsl	r1, r1, #25
    lsr	r1, r1, #25
    bl	F_080F240C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #0
.L_skip_6:
    add	r5, r0, #0
    cmp	r5, #2
    bls	.L_skip_7
    movs	r5, #2
.L_skip_7:
    cmp	r7, #12
    bgt	.L_skip_8
    cmp	r7, #11
    blt	.L_skip_8
    movs	r1, #0
    mov	r9, r1
    mov	sl, r1
.L_skip_8:
    ldr	r2, =table_17D5F74
    lsl	r1, r6, #4
    sub	r1, r1, r6
    add	r1, r1, r7
    lsl	r1, r1, #3
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    add	r2, #4
    add	r1, r1, r2
    ldr	r1, [r1, #0]
    movs	r4, #1
    ldr	r2, [sp, #0]
    and	r2, r4
    lsl	r2, r2, #7
    movs	r3, #7
    mov	r6, r9
    and	r3, r6
    lsl	r3, r3, #4
    orr	r2, r3
    movs	r3, #3
    and	r3, r5
    lsl	r3, r3, #2
    orr	r2, r3
    mov	r3, sl
    and	r3, r4
    orr	r2, r3
    bl	F_08091DC8
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
