.file "_F_080767A8.S"
.thumb
F_080767A8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    str	r1, [sp, #0]
    mov	sl, r2
    mov	r9, r3
    add	r5, r0, #0
    movs	r0, #255
    mov	r8, r0
    movs	r6, #0
    ldr	r7, =Duelist
.L_loop:
    ldr	r1, =TargetSelect - Duelist + TargetSelect_field + 0xB
    add	r0, r7, r1
    add	r0, r6, r0
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip
    cmp	r4, r9
    beq	.L_skip
    mov	r0, sl
    lsl	r2, r0, #16
    add	r0, r4, #0
    ldr	r1, [sp, #0]
    lsr	r2, r2, #16
    bl	CanTributeCard
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    add	r3, r4, #0
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r0, r1, r7
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    ldr	r2, =Duelist + Duelist_cards + 0x4
    add	r1, r1, r2
    ldrh	r2, [r1, #0]
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_SANGAN
    cmp	r1, r0
    beq	.L_skip_2
    ldr	r0, =CARD_WITCH_OF_THE_BLACK_FOREST
    cmp	r1, r0
    bne	.L_skip_3
.L_skip_2:
    movs	r5, #0
    mov	r8, r3
.L_skip_3:
    cmp	r2, r5
    bge	.L_skip
    add	r5, r2, #0
    mov	r8, r3
.L_skip:
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop
    mov	r0, r8
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
