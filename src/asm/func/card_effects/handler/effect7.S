.file "effect7.S"
.thumb
Effect7:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r6, r0, #0
    movs	r3, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r4, #5
    ldr	r5, =PlayerDuelData
    ldrb	r2, [r6, #0]
    lsl	r7, r2, #31
    ldr	r0, =TargetSelect - PlayerDuelData
    add	r0, r0, r5
    mov	r9, r0
    ldr	r1, =card_number_to_id
    mov	r8, r1
    ldr	r2, =0x000017A5
    mov	ip, r2
.L_loop:
    lsr	r1, r7, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r4, r0
    add	r0, r9
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_2
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r2, r0, r5
    ldrh	r1, [r2, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldrh	r0, [r0, #0]
    cmp	r0, ip
    bne	.L_skip_2
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_2
    add	r3, #1
.L_skip_2:
    add	r4, #1
    cmp	r4, #9
    ble	.L_loop
    cmp	r3, #2
    ble	.L_skip
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #3
    bl	F_0801B28C
    bl	CleanupCardActions
    movs	r4, #5
    ldr	r7, =PlayerDuelData
    ldr	r0, =card_number_to_id
    mov	r9, r0
    ldr	r1, =0x000017A5
    mov	r8, r1
.L_loop_2:
    ldrb	r2, [r6, #0]
    lsl	r5, r2, #31
    lsr	r1, r5, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r4, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_3
    movs	r1, #127
    and	r1, r3
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r1, r0, r7
    ldrh	r2, [r1, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r0, [r0, #0]
    cmp	r0, r8
    bne	.L_skip_3
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_3
    lsr	r1, r5, #31
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_3:
    add	r4, #1
    cmp	r4, #9
    ble	.L_loop_2
    bl	ProcessCardActions
.L_skip:
    movs	r0, #0
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
