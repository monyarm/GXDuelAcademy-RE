.file "_F_0801F7F4.S"
.thumb
F_0801F7F4:
    push	{r4, r5, r6, r7, lr}
    add	r2, r0, #0
    movs	r5, #0
    movs	r4, #5
    ldr	r6, =PlayerDuelData
    movs	r0, #11
    mul	r0, r2
    add	r0, r6, r0
    ldr	r3, =0x00005615
    add	r1, r0, r3
.L_loop:
    ldrb	r0, [r1, #0]
    cmp	r0, #255
    bne	.L_skip
    add	r1, #1
    add	r4, #1
    cmp	r4, #10
    ble	.L_loop
    movs	r4, #0
    ldr	r0, =PlayerDuelData
    add	r7, r0, #0
    add	r7, #40
    movs	r1, #11
    mul	r1, r2
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r0, r0, r2
    add	r3, r1, r0
.L_loop_2:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_2
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r0, r1, r6
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    add	r0, r1, r7
    ldr	r1, [r0, #0]
    ldr	r0, =0x0000063F
    cmp	r1, r0
    bhi	.L_skip_3
.L_skip:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r5, #1
.L_skip_2:
    add	r3, #1
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop_2
    add	r0, r5, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
