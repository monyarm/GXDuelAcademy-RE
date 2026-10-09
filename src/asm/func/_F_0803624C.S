.file "_F_0803624C.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    add	r3, r0, #0
    add	r7, r1, #0
    ldr	r6, =PlayerDuelData
    ldrb	r0, [r3, #0]
    lsl	r4, r0, #31
    lsr	r0, r4, #31
    ldr	r5, =0x00002B08
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r1, r6
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    bne	.L_skip_2
    lsr	r0, r4, #31
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r1, r6
    ldr	r2, =0x00002824
    add	r1, r1, r2
    ldrh	r2, [r3, #0]
    lsl	r0, r2, #23
    lsr	r0, r0, #24
    ldrb	r1, [r1, #0]
    cmp	r1, r0
    bne	.L_skip_2
.L_skip:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    add	r0, r3, #0
    add	r1, r7, #0
    bl	F_08031824
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, lr}
    add	r3, r0, #0
    add	r2, r1, #0
    cmp	r2, #0
    beq	.L_skip_3
    movs	r0, #1
    add	r1, r0, #0
    ldrb	r4, [r2, #0]
    and	r1, r4
    ldrb	r3, [r3, #0]
    and	r0, r3
    cmp	r1, r0
    beq	.L_skip_3
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r2, [r2, #0]
    lsl	r2, r2, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    movs	r0, #164
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_5
    ldr	r0, =0x00001359
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_6
    sub	r0, #108
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_7
    sub	r0, #3
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =0x0000133B
    b	.L_skip_8
    .ltorg
.L_skip_6:
    ldr	r0, =0x00001365
    cmp	r1, r0
    blt	.L_skip_3
    add	r0, #1
    cmp	r1, r0
    ble	.L_skip_4
    add	r0, #23
    b	.L_skip_8
    .ltorg
.L_skip_5:
    ldr	r0, =0x000017B7
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_9
    ldr	r0, =0x000015E6
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_10
    sub	r0, #240
    b	.L_skip_8
    .ltorg
.L_skip_10:
    ldr	r0, =0x000016C2
.L_skip_8:
    cmp	r1, r0
    beq	.L_skip_4
    b	.L_skip_3
    .ltorg
.L_skip_9:
    ldr	r0, =0x0000183C
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    blt	.L_skip_3
    add	r0, #69
    cmp	r1, r0
    bgt	.L_skip_3
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_3
.L_skip_4:
    movs	r0, #1
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return_2:
    pop	{r4}
    pop	{r1}
    bx	r1
    ldr	r2, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, =0x00002B08
    mul	r0, r1
    add	r0, r0, r2
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r0, #29
    bls	.L_skip_11
    movs	r0, #1
    b	.L_return_3
    .ltorg
.L_skip_11:
    movs	r0, #0
.L_return_3:
    bx	lr
    push	{r4, lr}
    ldrh	r2, [r0, #4]
    ldr	r4, =PlayerDuelData
    movs	r3, #127
    add	r0, r2, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r2, r0
    asr	r2, r2, #7
    ldr	r0, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r2, r1, r4
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    add	r4, #40
    add	r1, r1, r4
    ldr	r1, [r1, #0]
    cmp	r3, #0
    bne	.L_skip_12
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_12
    movs	r0, #250
    lsl	r0, r0, #2
    cmp	r1, r0
    bgt	.L_skip_12
    movs	r0, #1
    b	.L_return_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    movs	r0, #0
.L_return_4:
    pop	{r4}
    pop	{r1}
    bx	r1
