.file "_F_0805A028.S"
.thumb
F_0805A028:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    mov	r9, r1
    str	r2, [sp, #0]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    str	r3, [sp, #4]
    movs	r1, #0
    mov	sl, r1
    ldr	r3, =PlayerDuelData
    movs	r4, #127
    and	r4, r0
    lsl	r2, r4, #2
    add	r2, r2, r4
    lsl	r2, r2, #4
    movs	r1, #128
    and	r1, r0
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r3
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #17
    bl	F_08059E90
    sub	r4, #100
    lsl	r4, r4, #24
    lsr	r4, r4, #24
    cmp	r4, #26
    bls	.L_skip
    cmp	r0, #0
    bge	.L_skip_2
.L_skip:
    movs	r0, #5
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r1, [sp, #0]
    sub	r1, #1
    mov	r8, r1
    lsl	r0, r0, #2
    str	r0, [sp, #8]
.L_loop_2:
    movs	r7, #1
    movs	r6, #0
    cmp	r6, r8
    bge	.L_skip_4
    mov	r5, r9
.L_loop:
    ldrb	r0, [r5, #0]
    bl	F_08059F90
    add	r4, r0, #0
    ldrb	r0, [r5, #1]
    bl	F_08059F90
    cmp	r4, r0
    bge	.L_skip_5
    ldrb	r1, [r5, #0]
    ldrb	r0, [r5, #1]
    strb	r0, [r5, #0]
    strb	r1, [r5, #1]
    movs	r7, #0
.L_skip_5:
    add	r5, #1
    add	r6, #1
    cmp	r6, r8
    bge	.L_skip_4
    cmp	r7, #0
    bne	.L_loop
.L_skip_4:
    cmp	r7, #0
    beq	.L_loop_2
    movs	r6, #0
    ldr	r0, [sp, #0]
    cmp	r6, r0
    bge	.L_skip_6
    ldr	r0, =ritual_table
    ldr	r1, [sp, #8]
    add	r5, r1, r0
.L_loop_3:
    mov	r0, r9
    ldrb	r4, [r0, #0]
    movs	r1, #1
    add	r9, r1
    add	r0, r4, #0
    bl	F_08059F90
    add	r0, r4, #0
    bl	F_08059F90
    add	sl, r0
    ldr	r0, [sp, #4]
    cmp	r0, #0
    beq	.L_skip_7
    ldrb	r1, [r5, #3]
    lsr	r0, r1, #2
    cmp	sl, r0
    blt	.L_skip_7
    cmp	r6, r8
    blt	.L_skip_8
.L_skip_7:
    add	r6, #1
    ldr	r0, [sp, #0]
    cmp	r6, r0
    blt	.L_loop_3
.L_skip_6:
    ldr	r0, =ritual_table
    ldr	r1, [sp, #8]
    add	r0, r1, r0
    ldrb	r0, [r0, #3]
    lsr	r0, r0, #2
    cmp	sl, r0
    ble	.L_skip_9
    movs	r0, #2
    b	.L_skip_3
    .ltorg
.L_skip_9:
    cmp	sl, r0
    blt	.L_skip_10
    movs	r0, #0
    b	.L_skip_3
.L_skip_8:
    movs	r0, #3
    b	.L_skip_3
.L_skip_10:
    movs	r0, #1
.L_skip_3:
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
