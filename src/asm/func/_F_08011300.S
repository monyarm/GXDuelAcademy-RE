.file "_F_08011300.S"
.thumb
F_08011300:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    add	r7, r0, #0
    movs	r5, #0
    ldr	r0, =PlayerDuelData
    mov	r9, r0
    mov	r8, r9
    ldr	r1, =card_number_to_id
    mov	ip, r1
    movs	r0, #1
    mov	sl, r0
.L_loop_2:
    movs	r4, #0
    movs	r0, #11
    mul	r0, r5
    ldr	r1, =TargetSelect
    add	r3, r0, r1
    mov	r0, sl
    sub	r6, r0, r5
.L_loop:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    mov	r1, r8
    add	r2, r0, r1
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, ip
    ldrh	r2, [r0, #0]
    movs	r0, #154
    lsl	r0, r0, #5
    cmp	r2, r0
    beq	.L_skip_2
    ldr	r0, =CARD_MIND_ON_AIR
    cmp	r2, r0
    bne	.L_skip
    cmp	r7, r6
    beq	.L_skip_2
.L_skip:
    add	r3, #1
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop_2
    ldr	r0, =UnkRam_0202787E - PlayerDuelData
    add	r0, r9
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    cmp	r0, r7
    beq	.L_skip_3
    movs	r0, #0
    b	.L_skip_4
    .ltorg
.L_skip_2:
    movs	r0, #1
    b	.L_skip_4
.L_skip_3:
    ldr	r0, =0x0000135E
    movs	r1, #131
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r1, #1
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	ShowConfirmationPrompt
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_skip_4:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
