.file "_F_0807216C.S"
.thumb
F_0807216C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    ldr	r1, =Duelist
    ldr	r0, =DUELIST_SIZE + Duelist_slots_used
    add	r2, r1, r0
    ldrb	r3, [r2, #0]
    lsl	r0, r3, #25
    movs	r4, #0
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =DUELIST_SIZE + Duelist_cards
    add	r5, r1, r0
    mov	r8, r2
    mov	sl, r1
    ldr	r7, =0x00002B7C
    mov	r9, r7
    add	r2, r0, #0
.L_loop_2:
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    add	r1, r6, #0
    str	r2, [sp, #0]
    bl	IsSameNameCard
    ldr	r1, =Duelist
    ldr	r2, [sp, #0]
    cmp	r0, #0
    beq	.L_skip_2
    add	r3, r4, #0
    mov	r4, r8
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #25
    lsr	r0, r0, #25
    cmp	r3, r0
    bge	.L_skip_3
    ldr	r5, =0x00007FFF
    mov	ip, r5
    ldr	r6, =0xFFFF8000
    ldr	r7, =DUELIST_SIZE + Duelist_slots_used
    add	r5, r1, r7
    add	r2, sl
    mov	r4, r9
    add	r4, sl
.L_loop:
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    mov	r1, ip
    and	r1, r0
    add	r0, r6, #0
    ldrh	r7, [r2, #0]
    and	r0, r7
    orr	r0, r1
    strh	r0, [r2, #0]
    add	r2, #80
    add	r4, #80
    add	r3, #1
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #25
    lsr	r0, r0, #25
    cmp	r3, r0
    blt	.L_loop
.L_skip_3:
    mov	r3, r8
    ldrb	r2, [r3, #0]
    lsl	r0, r2, #25
    lsr	r0, r0, #25
    sub	r0, #1
    movs	r1, #127
    and	r0, r1
    movs	r4, #128
    neg	r4, r4
    add	r1, r4, #0
    and	r2, r1
    orr	r2, r0
    strb	r2, [r3, #0]
    movs	r0, #1
    b	.L_skip_4
    .ltorg
.L_skip_2:
    add	r5, #80
    movs	r7, #80
    add	r9, r7
    add	r2, #80
    add	r4, #1
    mov	r1, r8
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #25
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop_2
.L_skip:
    movs	r0, #0
.L_skip_4:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
