.file "_F_08036AD0.S"
.thumb
    push	{r4, r5, lr}
    movs	r1, #0
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #31
    ldr	r5, =TargetSelect
    movs	r4, #1
    movs	r3, #11
.L_loop:
    lsr	r0, r2, #31
    sub	r0, r4, r0
    mul	r0, r3
    add	r0, r1, r0
    add	r0, r0, r5
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r1, #1
    cmp	r1, #4
    ble	.L_loop
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    movs	r5, #0
    ldr	r6, =PlayerDuelData
    mov	ip, r6
    ldrb	r0, [r0, #0]
    lsl	r7, r0, #31
.L_loop_2:
    lsr	r1, r7, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r5, r0
    ldr	r2, =0x00005610
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_2
    movs	r3, #127
    and	r3, r4
    lsl	r0, r3, #2
    add	r0, r0, r3
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    mov	r2, ip
    add	r1, r0, r2
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_2
    add	r0, r3, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_2
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_2
.L_skip_3:
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r6
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #2
    bls	.L_skip_4
.L_skip_2:
    movs	r0, #0
    b	.L_return_2
    .ltorg
.L_skip_4:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_2
    movs	r0, #1
.L_return_2:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, lr}
    movs	r3, #0
    ldr	r4, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r5, r0, #31
    ldr	r0, =0x00005610
    add	r6, r4, r0
.L_loop_3:
    lsr	r1, r5, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r3, r0
    add	r0, r0, r6
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_5
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r4
    add	r0, #51
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_6
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_5
.L_skip_6:
    movs	r0, #1
    b	.L_return_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    add	r3, #1
    cmp	r3, #4
    ble	.L_loop_3
    movs	r0, #0
.L_return_3:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
