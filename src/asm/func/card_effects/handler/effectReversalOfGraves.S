.file "effectReversalOfGraves.S"
.thumb
EffectReversalOfGraves:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    mov	sl, r0
    movs	r0, #8
    mov	r1, sl
    ldrb	r1, [r1, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r2, #0
    mov	r8, r2
.L_loop_3:
    movs	r5, #0
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r1, r8
    mul	r1, r2
    ldr	r3, =PlayerDuelData
    add	r0, r1, r3
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    bge	.L_skip_3
    add	r7, r3, #0
    mov	r9, r1
    mov	r0, r9
    add	r0, r0, r7
    str	r0, [sp, #0]
    mov	r0, r8
    movs	r1, #1
    and	r0, r1
    lsl	r0, r0, #15
    str	r0, [sp, #4]
.L_loop:
    movs	r6, #12
    mov	r2, r9
    add	r1, r5, r2
    ldr	r3, =0x00002924
    add	r0, r7, r3
    add	r4, r1, r0
    ldrb	r2, [r4, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    add	r1, r2, #0
    mul	r1, r3
    add	r0, r0, r1
    add	r0, r0, r7
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #17
    bl	F_080DD52C
    cmp	r0, #0
    beq	.L_skip_4
    movs	r6, #11
.L_skip_4:
    movs	r0, #1
    mov	r1, sl
    ldrb	r1, [r1, #0]
    and	r0, r1
    movs	r3, #56
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r3, =0x00008038
.L_skip_5:
    ldrb	r1, [r4, #0]
    lsl	r2, r6, #10
    ldr	r0, [sp, #4]
    orr	r2, r0
    add	r0, r3, #0
    bl	DrawDialogueNumber
    add	r5, #1
    ldr	r1, [sp, #0]
    ldr	r0, [r1, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop
.L_skip_3:
    movs	r5, #0
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r1, r8
    mul	r1, r0
    ldr	r2, =PlayerDuelData
    add	r0, r1, r2
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r5, r0
    bge	.L_skip_6
    movs	r3, #1
    mov	r9, r3
    add	r3, r2, #0
    add	r4, r1, #0
    mov	r0, r8
    mov	r7, r9
    and	r0, r7
    lsl	r0, r0, #15
    add	r1, r4, r3
    str	r1, [sp, #12]
    movs	r2, #208
    lsl	r2, r2, #6
    add	r1, r2, #0
    orr	r0, r1
    lsl	r6, r0, #16
.L_loop_2:
    mov	r0, r9
    mov	r7, sl
    ldrb	r7, [r7, #0]
    and	r0, r7
    movs	r2, #56
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r2, =0x00008038
.L_skip_7:
    add	r0, r5, r4
    ldr	r7, =0x000028A4
    add	r1, r3, r7
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r0, r2, #0
    lsr	r2, r6, #16
    str	r3, [sp, #8]
    bl	DrawDialogueNumber
    add	r5, #1
    ldr	r1, [sp, #12]
    ldrh	r1, [r1, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    ldr	r3, [sp, #8]
    cmp	r5, r0
    blt	.L_loop_2
.L_skip_6:
    movs	r2, #1
    add	r8, r2
    mov	r3, r8
    cmp	r3, #1
    ble	.L_loop_3
    movs	r7, #0
    mov	r8, r7
.L_loop_4:
    movs	r0, #36
    mov	r1, r8
    cmp	r1, #0
    beq	.L_skip_8
    ldr	r0, =0x00008024
.L_skip_8:
    bl	F_080220D4
    movs	r2, #1
    add	r8, r2
    mov	r3, r8
    cmp	r3, #1
    ble	.L_loop_4
.L_skip_2:
    movs	r0, #0
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
