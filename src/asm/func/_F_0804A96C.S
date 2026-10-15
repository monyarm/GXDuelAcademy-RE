.file "_F_0804A96C.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r7, r0, #0
    str	r1, [sp, #0]
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =PlayerDuelData
    mov	ip, r0
    ldrb	r1, [r7, #0]
    lsl	r4, r1, #31
    lsr	r0, r4, #31
    movs	r6, #11
    mul	r0, r6
    ldr	r5, =0x0000561A
    add	r5, ip
    add	r0, r0, r5
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip
    lsr	r0, r4, #31
    add	r1, r0, #0
    mul	r1, r6
    add	r1, r1, r5
    movs	r0, #127
    mov	r9, r0
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r0, r4, #31
    add	r2, r0, #0
    mul	r2, r6
    add	r2, r2, r5
    movs	r0, #128
    mov	r8, r0
    ldrb	r2, [r2, #0]
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r3, =0x00002B08
    mul	r0, r3
    add	r1, r1, r0
    add	r1, ip
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip
    ldr	r1, =card_number_to_id
    mov	sl, r1
    lsr	r0, r4, #31
    add	r1, r0, #0
    mul	r1, r6
    add	r1, r1, r5
    mov	r0, r9
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r0, r4, #31
    add	r1, r0, #0
    mul	r1, r6
    add	r1, r1, r5
    mov	r0, r8
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r3
    add	r2, r2, r0
    add	r2, ip
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldr	r1, =0x0000175E
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip
    add	r0, r7, #0
    ldr	r1, [sp, #0]
    bl	F_0803A1B0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_skip_2:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
    bl	CleanupCardActions
    movs	r4, #0
    movs	r6, #1
    ldr	r7, =TargetSelect
.L_loop:
    ldrb	r0, [r5, #0]
    lsl	r2, r0, #31
    lsr	r0, r2, #31
    sub	r0, r6, r0
    movs	r1, #11
    mul	r0, r1
    add	r0, r4, r0
    add	r0, r0, r7
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_4
    lsr	r0, r2, #31
    add	r1, r6, #0
    and	r1, r0
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_4:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    bl	ProcessCardActions
    ldr	r2, =PlayerDuelData
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    ldr	r1, =0x00002B08
    mul	r1, r0
    add	r1, r1, r2
    ldr	r2, =0x00002AF0
    add	r1, r1, r2
    movs	r0, #8
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_3:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
