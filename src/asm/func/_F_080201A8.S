.file "_F_080201A8.S"
.thumb
F_080201A8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r7, r1, #16
    ldr	r1, =PlayerDuelData
    mov	r8, r1
    movs	r2, #127
    mov	ip, r2
    add	r1, r7, #0
    and	r1, r2
    lsl	r3, r1, #2
    add	r3, r3, r1
    lsl	r3, r3, #4
    movs	r4, #128
    add	r1, r7, #0
    and	r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r5
    add	r3, r3, r1
    add	r3, r8
    ldr	r2, [r3, #48]
    lsl	r2, r2, #12
    lsr	r2, r2, #24
    add	r1, r4, #0
    and	r1, r2
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    mov	r9, r1
    ldrh	r3, [r3, #36]
    lsl	r1, r3, #17
    lsr	r6, r1, #17
    add	r1, r0, #0
    mov	r2, ip
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r2, r2, r0
    add	r2, r8
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #17
    bl	F_080DCDC0
    cmp	r0, #2
    bgt	.L_skip
    cmp	r0, #1
    blt	.L_skip
    mov	r0, r9
    bl	F_0801100C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r6, #0
    bl	F_080DCDC0
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r0, =card_number_to_id
    lsl	r1, r6, #1
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    ldr	r0, =0x000013CD
    cmp	r1, r0
    beq	.L_skip_4
    ldr	r0, =0x0000164E
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    bl	F_08011270
    add	r1, r0, #0
    ldr	r0, =CARD_UMI
    cmp	r1, r0
    beq	.L_skip_3
    ldr	r0, =0x0000150B
.L_skip_5:
    cmp	r1, r0
    beq	.L_skip_3
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r0, r1, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #15
    bne	.L_skip_2
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_2
    ldr	r1, =0x000014C6
    mov	r0, r9
    add	r2, r7, #0
    bl	F_08010C4C
    cmp	r0, #0
    ble	.L_skip_2
.L_skip_3:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
