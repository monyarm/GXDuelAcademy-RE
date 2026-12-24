.file "_F_0809E5E8.S"
.thumb
F_0809E5E8:
    push	{r4, r5, r6, lr}
    movs	r6, #0
    ldr	r5, =RoomState
    b	.L_skip_5
    .ltorg
.L_loop_3:
    movs	r1, #170
    lsl	r1, r1, #1
    add	r0, r5, r1
    movs	r1, #3
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #127
    and	r1, r2
    strb	r1, [r0, #0]
    cmp	r6, #0
    bne	.L_skip_6
    movs	r1, #0
    movs	r2, #0
    add	r0, r5, #0
    add	r0, #20
.L_loop:
    strh	r2, [r0, #0]
    add	r0, #2
    add	r1, #1
    cmp	r1, #7
    bls	.L_loop
.L_skip_6:
    movs	r0, #170
    lsl	r0, r0, #1
    add	r2, r5, r0
    ldrb	r1, [r2, #0]
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    movs	r0, #5
    neg	r0, r0
    and	r0, r1
    strb	r0, [r2, #0]
    b	.L_skip_8
.L_skip_7:
    ldrb	r4, [r4, #1]
    lsr	r1, r4, #4
    lsl	r1, r1, #1
    ldr	r0, [r5, #12]
    add	r0, r0, r1
    str	r0, [r5, #12]
.L_skip_8:
    cmp	r3, #1
    bne	.L_skip_9
    cmp	r6, #0
    bne	.L_skip_9
.L_skip_5:
    ldr	r4, [r5, #12]
    ldr	r2, [r4, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #20
    movs	r3, #128
    lsl	r3, r3, #4
    b	.L_skip_10
.L_loop_2:
    lsl	r0, r2, #16
    lsr	r0, r0, #28
    lsl	r0, r0, #1
    ldr	r1, [r5, #12]
    add	r1, r1, r0
    str	r1, [r5, #12]
    add	r4, r1, #0
    ldr	r2, [r4, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #20
.L_skip_10:
    add	r0, r3, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop_2
    ldr	r0, [r4, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #20
    add	r1, r4, #2
    bl	RunEventCommand
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    ldr	r0, =0x00000FFF
    ldrh	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_11
    movs	r6, #1
.L_skip_11:
    ldr	r0, =RoomState
    ldr	r1, [r0, #0]
    add	r5, r0, #0
    cmp	r1, #0
    beq	.L_skip_12
    movs	r6, #1
.L_skip_12:
    cmp	r3, #0
    bne	.L_loop_3
.L_skip_9:
    add	r0, r6, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
