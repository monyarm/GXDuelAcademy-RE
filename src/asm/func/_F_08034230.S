.file "_F_08034230.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    movs	r5, #0
    ldr	r3, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r4, r0, #31
    lsr	r0, r4, #31
    ldr	r6, =0x00002B08
    add	r1, r0, #0
    mul	r1, r6
    add	r1, r1, r3
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    add	r7, r3, #0
    cmp	r5, r0
    bge	.L_skip
    ldr	r0, =card_stats
    mov	r8, r0
    mov	ip, r7
    add	r3, r4, #0
    add	r4, r6, #0
    ldr	r0, =0x00002824
    add	r6, r7, r0
.L_loop:
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r5, r1
    add	r1, r1, r6
    movs	r0, #127
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r5, r1
    add	r1, r1, r6
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r4
    add	r2, r2, r0
    add	r2, ip
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #15
    add	r0, r8
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_2
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_2:
    add	r5, #1
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r5, r0
    blt	.L_loop
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    push	{r4, r5, r6, r7, lr}
    movs	r3, #0
    ldr	r4, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r5, r0, #31
    ldr	r0, =0x00005610
    add	r7, r4, r0
    ldr	r6, =card_number_to_id
.L_loop_2:
    lsr	r1, r5, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r3, r0
    add	r0, r0, r7
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_3
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r2, r0, r4
    ldrh	r1, [r2, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r6
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00000FC9
    cmp	r1, r0
    beq	.L_skip_4
    ldr	r0, =0x0000142D
    cmp	r1, r0
    bne	.L_skip_3
.L_skip_4:
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_3
    movs	r0, #1
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    add	r3, #1
    cmp	r3, #9
    ble	.L_loop_2
    movs	r0, #0
.L_return_2:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    movs	r5, #0
    movs	r6, #0
    ldr	r7, =PlayerDuelData
    ldr	r0, =0x00005610
    add	r0, r0, r7
    mov	r9, r0
    ldr	r1, =0x00002AEA
    mov	r8, r1
    ldr	r0, =0x00002B08
    mov	ip, r0
.L_loop_4:
    movs	r3, #0
    movs	r0, #11
    mul	r0, r6
    mov	r1, r9
    add	r2, r0, r1
    mov	r0, r8
    add	r4, r7, r0
.L_loop_3:
    ldrb	r0, [r2, #0]
    cmp	r0, #255
    bne	.L_skip_5
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    asr	r0, r3
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_5
    add	r5, #1
    cmp	r5, #1
    ble	.L_skip_5
    movs	r0, #1
    b	.L_return_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    add	r2, #1
    add	r3, #1
    cmp	r3, #4
    ble	.L_loop_3
    add	r7, ip
    add	r6, #1
    cmp	r6, #1
    ble	.L_loop_4
    movs	r0, #0
.L_return_3:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, lr}
    add	r4, r0, #0
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r0, r2, #24
    add	r2, r0, #0
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_6
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    ldr	r1, =0x000013F5
    movs	r2, #0
    bl	F_0805AEB0
    cmp	r0, #0
    bgt	.L_skip_7
.L_skip_6:
    movs	r0, #0
    b	.L_return_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #1
.L_return_4:
    pop	{r4}
    pop	{r1}
    bx	r1
