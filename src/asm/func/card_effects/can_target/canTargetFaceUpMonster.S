.file "canTargetFaceUpMonster.S"
.thumb
.thumb_func   @ C takes its address
.type CanTargetFaceUpMonster, %function
CanTargetFaceUpMonster:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	r8, r0
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    mov	sl, r2
    cmp	r2, #255
    beq	.L_skip
    ldr	r0, =Duelist
    mov	r9, r0
    movs	r5, #127
    add	r0, r2, #0
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r6, #128
    add	r0, r2, #0
    and	r0, r6
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r3, =DUELIST_SIZE
    mul	r0, r3
    add	r1, r1, r0
    mov	r0, r9
    add	r2, r1, r0
    ldr	r0, [r2, #48]
    lsl	r7, r0, #12
    lsr	r1, r7, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    ldr	r1, =card_number_to_id
    mov	ip, r1
    mov	r2, r8
    ldrh	r2, [r2, #0]
    lsl	r4, r2, #23
    lsr	r1, r4, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r3
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, ip
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_THE_LAST_WARRIOR_FROM_ANOTHER_PLANET
    cmp	r1, r0
    beq	.L_skip_2
    ldr	r0, =CARD_ORD_5859
    cmp	r1, r0
    bne	.L_skip_3
    lsr	r0, r7, #24
    add	r1, r6, #0
    and	r1, r0
    lsl	r1, r1, #16
    mov	r3, r8
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #31
    lsr	r1, r1, #23
    lsr	r0, r0, #31
    cmp	r1, r0
    beq	.L_skip_3
.L_skip:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    lsr	r0, r4, #24
    cmp	sl, r0
    beq	.L_skip
.L_skip_3:
    movs	r0, #1
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
