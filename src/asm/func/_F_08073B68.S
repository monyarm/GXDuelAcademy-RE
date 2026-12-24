.file "_F_08073B68.S"
.thumb
F_08073B68:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r6, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	sl, r1
    movs	r7, #5
    ldr	r0, =Duelist
    mov	r8, r0
    movs	r1, #127
    mov	r9, r1
.L_loop:
    movs	r0, #11
    mul	r0, r6
    add	r0, r7, r0
    ldr	r1, =TargetSelect - Duelist
    add	r1, r8
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r0, r4, #0
    mov	r3, r9
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r2, r0, #31
    ldrh	r3, [r1, #36]
    lsl	r0, r3, #17
    lsr	r5, r0, #17
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    mov	r1, r9
    and	r1, r0
    cmp	r1, #5
    beq	.L_skip
    cmp	r1, #10
    bne	.L_skip_2
.L_skip:
    cmp	r2, #0
    bne	.L_skip_2
    add	r0, r4, #0
    movs	r1, #30
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r1, =card_number_to_id
    lsl	r0, r5, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, sl
    bne	.L_skip_2
    add	r0, r6, #0
    add	r1, r4, #0
    bl	CanActivateOutsideChain
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r6, #0
    add	r1, r4, #0
    bl	AiWantsToActivate
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =card_stats
    lsl	r1, r5, #2
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_3
    movs	r0, #224
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #17
    cmp	r0, #3
    bne	.L_skip_3
    add	r0, r4, #0
    bl	HasTargetForAi
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r4, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    add	r0, r4, #0
    b	.L_return
.L_skip_2:
    add	r7, #1
    cmp	r7, #10
    ble	.L_loop
    movs	r0, #255
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
