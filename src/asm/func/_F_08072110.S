.file "_F_08072110.S"
.thumb
F_08072110:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    lsl	r1, r1, #16
    lsr	r7, r1, #16
    movs	r6, #0
    ldr	r2, =Duelist
    ldr	r0, =DUELIST_SIZE + Duelist_slots_used
    add	r1, r2, r0
    ldrb	r3, [r1, #0]
    lsl	r0, r3, #25
    movs	r4, #0
    cmp	r0, #0
    beq	.L_skip
    mov	r8, r1
    ldr	r0, =DUELIST_SIZE + Duelist_cards
    add	r5, r2, r0
.L_loop:
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    add	r1, r7, #0
    bl	IsSameNameCard
    cmp	r0, #0
    beq	.L_skip_2
    add	r4, #1
.L_skip_2:
    add	r5, #80
    add	r6, #1
    mov	r2, r8
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #25
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop
.L_skip:
    add	r0, r4, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
