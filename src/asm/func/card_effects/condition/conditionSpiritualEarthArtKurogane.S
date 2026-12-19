.file "conditionSpiritualEarthArtKurogane.S"
.thumb
ConditionSpiritualEarthArtKurogane:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r6, r0, #0
    bl	ConditionCanActivate
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_loop:
    movs	r0, #1
    b	.L_return
.L_skip:
    movs	r7, #0
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    ldr	r1, =card_number_to_id
    mov	r9, r1
.L_loop_2:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    add	r0, r7, r0
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, r8
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    cmp	r5, #255
    beq	.L_skip_3
    add	r0, r5, #0
    movs	r1, #5
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r5, #0
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r1, [r6, #0]
    lsl	r4, r1, #23
    lsr	r2, r4, #24
    movs	r1, #127
    and	r1, r2
    lsl	r3, r1, #2
    add	r3, r3, r1
    lsl	r3, r3, #4
    add	r4, r2, #0
    movs	r1, #128
    and	r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r3, r3, r1
    add	r3, r8
    ldrh	r3, [r3, #36]
    lsl	r1, r3, #17
    lsr	r1, r1, #16
    add	r1, r9
    ldrh	r1, [r1, #0]
    add	r2, r5, #0
    bl	F_0805AEB0
    cmp	r0, #0
    bgt	.L_loop
.L_skip_3:
    add	r7, #1
    cmp	r7, #4
    ble	.L_loop_2
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
