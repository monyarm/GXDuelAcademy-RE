.file "_F_08037D38.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r3, r0, #0
    mov	r8, r1
    movs	r2, #0
    ldr	r0, =PlayerDuelData
    mov	ip, r0
    ldrb	r0, [r3, #0]
    lsl	r4, r0, #31
    ldr	r7, =0x00005610
    add	r7, ip
    mov	r9, r0
    movs	r6, #11
.L_loop:
    lsr	r0, r4, #31
    mul	r0, r6
    add	r0, r2, r0
    add	r0, r0, r7
    ldrb	r1, [r0, #0]
    cmp	r1, #255
    beq	.L_skip
    movs	r0, #127
    and	r0, r1
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip
    ldrh	r5, [r3, #0]
    lsl	r0, r5, #23
    lsr	r0, r0, #24
    cmp	r1, r0
    bne	.L_skip_2
.L_skip:
    add	r2, #1
    cmp	r2, #10
    ble	.L_loop
    mov	r1, r9
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =0x00002B08
    mul	r1, r0
    add	r1, ip
    ldrb	r5, [r1, #27]
    lsr	r2, r5, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    bne	.L_skip_2
    add	r0, r3, #0
    mov	r1, r8
    bl	F_08031824
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, lr}
    add	r4, r0, #0
    ldr	r5, =PlayerDuelData
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r3, #127
    add	r0, r3, #0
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
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    bne	.L_skip_3
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #31
    ldr	r2, =0x0000562E
    add	r0, r5, r2
    ldrb	r2, [r0, #0]
    lsl	r0, r2, #30
    lsr	r1, r1, #31
    lsr	r0, r0, #31
    cmp	r1, r0
    beq	.L_skip_3
    movs	r0, #28
    and	r0, r2
    cmp	r0, #12
    bne	.L_skip_3
    movs	r0, #1
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
