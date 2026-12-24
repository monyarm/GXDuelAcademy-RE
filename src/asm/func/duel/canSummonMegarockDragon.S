.file "canSummonMegarockDragon.S"
.thumb
CanSummonMegarockDragon:
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    bl	CanBanishFromGraveyard
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_loop:
    movs	r0, #1
    b	.L_return
.L_skip:
    movs	r5, #0
    ldr	r3, =Duelist
    ldr	r6, =DUELIST_SIZE
    add	r2, r4, #0
    mul	r2, r6
    add	r0, r2, r3
    ldr	r0, [r0, #28]
    lsl	r1, r0, #12
    lsr	r0, r1, #25
    cmp	r5, r0
    bge	.L_skip_2
    add	r4, r3, #0
    add	r7, r6, #0
    add	r6, r1, #0
    ldr	r1, =0x00002924
    add	r0, r4, r1
    add	r3, r2, r0
.L_loop_2:
    ldrb	r2, [r3, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    add	r1, r2, #0
    mul	r1, r7
    add	r0, r0, r1
    add	r0, r0, r4
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #6
    beq	.L_loop
    add	r3, #1
    add	r5, #1
    lsr	r0, r6, #25
    cmp	r5, r0
    blt	.L_loop_2
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
