.file "_F_0802D23C.S"
.thumb
F_0802D23C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    movs	r0, #0
    mov	sl, r0
    ldr	r1, =PlayerDuelData
    mov	r9, r1
.L_loop_2:
    movs	r2, #0
    mov	r8, r2
    mov	r3, sl
    add	r3, #1
    str	r3, [sp, #0]
.L_loop:
    movs	r0, #11
    mov	r7, sl
    mul	r7, r0
    add	r0, r7, #0
    add	r0, r8
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip
    movs	r6, #127
    add	r1, r3, #0
    and	r1, r6
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    movs	r4, #128
    lsr	r1, r3, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	ip, r2
    mov	r7, ip
    mul	r7, r1
    add	r1, r7, #0
    add	r0, r0, r1
    mov	r1, r9
    add	r2, r0, r1
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    ldr	r0, =card_number_to_id
    ldrh	r7, [r2, #36]
    lsl	r1, r7, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldr	r0, =CARD_MAJI_GIRE_PANDA
    ldrh	r1, [r1, #0]
    cmp	r1, r0
    bne	.L_skip
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #24
    movs	r1, #228
    lsl	r1, r1, #21
    orr	r3, r1
    orr	r0, r3
    add	r1, r5, #0
    and	r1, r6
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    and	r4, r5
    lsr	r1, r4, #7
    mov	r3, ip
    mul	r3, r1
    add	r1, r3, #0
    add	r2, r2, r1
    add	r2, r9
    ldr	r2, [r2, #48]
    lsl	r2, r2, #12
    lsr	r1, r2, #24
    lsl	r1, r1, #8
    orr	r1, r5
    lsr	r2, r2, #24
    lsl	r2, r2, #8
    orr	r2, r5
    lsl	r2, r2, #16
    orr	r1, r2
    bl	F_080234F4
.L_skip:
    movs	r7, #1
    add	r8, r7
    mov	r0, r8
    cmp	r0, #4
    ble	.L_loop
    ldr	r1, [sp, #0]
    mov	sl, r1
    cmp	r1, #1
    ble	.L_loop_2
    movs	r0, #1
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
