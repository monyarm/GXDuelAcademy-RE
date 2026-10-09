.file "_F_0803596C.S"
.thumb
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    add	r5, r1, #0
    cmp	r5, #0
    beq	.L_skip
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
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
    ldr	r1, =0x000012EC
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip
    add	r0, r6, #0
    add	r1, r5, #0
    bl	F_08031824
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    push	{r4, r5, r6, r7, lr}
    movs	r4, #0
    movs	r3, #0
    ldr	r5, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r6, r0, #31
    ldr	r0, =0x00005610
    add	r7, r5, r0
.L_loop:
    lsr	r1, r6, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r3, r0
    add	r0, r0, r7
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_2
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r5
    add	r0, #59
    ldrb	r0, [r0, #0]
    add	r4, r0, r4
    cmp	r4, #9
    ble	.L_skip_2
    movs	r0, #1
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r3, #1
    cmp	r3, #9
    ble	.L_loop
    movs	r0, #0
.L_return_2:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{lr}
    ldr	r1, =PlayerDuelData
    ldr	r2, =0x0000562E
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #30
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #31
    lsr	r1, r1, #31
    lsr	r0, r2, #31
    cmp	r1, r0
    bne	.L_skip_3
    lsr	r0, r2, #31
    ldr	r1, =0x00001630
    ldr	r2, =0x0000FFFF
    bl	F_0805AEB0
    cmp	r0, #1
    ble	.L_skip_3
    movs	r0, #1
    b	.L_return_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return_3:
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    add	r7, r1, #0
    movs	r5, #0
    movs	r3, #0
    ldr	r6, =PlayerDuelData
.L_loop_2:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    add	r0, r3, r0
    ldr	r2, =0x00005610
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_4
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r6
    add	r0, #59
    ldrb	r0, [r0, #0]
    add	r5, r0, r5
    cmp	r5, #1
    ble	.L_skip_4
    add	r0, r4, #0
    add	r1, r7, #0
    bl	F_08032578
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return_4
    .ltorg
.L_skip_4:
    add	r3, #1
    cmp	r3, #9
    ble	.L_loop_2
    movs	r0, #0
.L_return_4:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    cmp	r1, #0
    beq	.L_skip_5
    ldr	r3, =card_stats
    ldr	r5, =PlayerDuelData
    ldrh	r1, [r1, #0]
    lsl	r2, r1, #23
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
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    beq	.L_skip_6
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_3:
    movs	r0, #1
    b	.L_return_5
.L_skip_6:
    movs	r4, #0
    movs	r3, #0
    ldrb	r6, [r6, #0]
    lsl	r6, r6, #31
    ldr	r0, =0x00005610
    add	r7, r5, r0
.L_loop_4:
    lsr	r1, r6, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r3, r0
    add	r0, r0, r7
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_7
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_7
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r5
    add	r0, #59
    ldrb	r0, [r0, #0]
    add	r4, r0, r4
    cmp	r4, #1
    bgt	.L_loop_3
.L_skip_7:
    add	r3, #1
    cmp	r3, #9
    ble	.L_loop_4
.L_skip_5:
    movs	r0, #0
.L_return_5:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
