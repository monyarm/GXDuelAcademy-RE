.file "effectOnDamageTaken.S"
.thumb
EffectOnDamageTaken:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r5, r0, #0
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =card_number_to_id
    mov	sl, r1
    ldr	r1, =PlayerDuelData
    mov	r9, r1
    ldrh	r1, [r5, #0]
    lsl	r3, r1, #23
    lsr	r2, r3, #24
    movs	r1, #127
    mov	r8, r1
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r7, #128
    add	r1, r7, #0
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r6
    add	r2, r2, r1
    add	r2, r9
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, sl
    ldrh	r1, [r1, #0]
    bl	F_08011718
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_12
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_NUMINOUS_HEALER
    cmp	r1, r0
    beq	.L_skip_13
    add	r0, #8
    cmp	r1, r0
    beq	.L_skip_14
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #250
    lsl	r1, r1, #2
    bl	F_0801AD6C
    cmp	r4, #0
    ble	.L_skip_12
.L_loop:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #250
    lsl	r1, r1, #1
    bl	F_0801AD6C
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop
    b	.L_skip_12
.L_skip_14:
    ldrb	r0, [r5, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #175
    lsl	r1, r1, #2
    bl	F_0801ABF0
    cmp	r4, #0
    ble	.L_skip_12
    movs	r6, #1
.L_loop_2:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r6, r0
    movs	r1, #150
    lsl	r1, r1, #1
    bl	F_0801ABF0
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop_2
.L_skip_12:
    movs	r0, #0
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
