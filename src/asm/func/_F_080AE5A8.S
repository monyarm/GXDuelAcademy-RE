.file "_F_080AE5A8.S"
.thumb
F_080AE5A8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    lsl	r1, r1, #16
.L_loop:
    lsr	r5, r1, #16
    lsl	r0, r2, #16
    lsr	r7, r2, #16
    lsr	r4, r0, #16
    ldr	r1, =0xFFF80000
    add	r0, r0, r1
    lsr	r6, r0, #16
    movs	r0, #0
    mov	ip, r0
    cmp	r3, #1
    beq	.L_skip
    cmp	r3, #1
    bgt	.L_skip_2
    cmp	r3, #0
    beq	.L_skip_3
    b	.L_return
    .ltorg
.L_skip_2:
    cmp	r3, #2
    beq	.L_skip_4
    cmp	r3, #3
    beq	.L_skip_5
    b	.L_return
.L_skip_3:
    ldr	r1, =table_17EDD70
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r1, =table_17EDD8A
    b	.L_skip_6
    .ltorg
.L_skip_4:
    ldr	r1, =D_097EDDB4
    b	.L_skip_6
    .ltorg
.L_skip_5:
    ldr	r1, =D_097EDDBC
.L_skip_6:
    lsl	r0, r5, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    cmp	r6, #120
    bls	.L_skip_7
    add	r0, r4, #0
    sub	r0, #8
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    add	r0, r6, #0
    add	r0, #16
    sub	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    movs	r1, #128
    lsl	r1, r1, #5
    mov	ip, r1
.L_skip_7:
    cmp	r3, #0
    bne	.L_skip_8
    sub	r0, r7, #7
    lsl	r0, r0, #16
    orr	r4, r0
    ldr	r2, =0x00004432
    add	r0, r4, #0
    movs	r1, #0
    mov	r3, ip
    bl	F_080E347C
    b	.L_skip_9
    .ltorg
.L_skip_8:
    add	r0, r7, #0
    add	r0, #13
    lsl	r0, r0, #16
    orr	r4, r0
    ldr	r2, =0x00004431
    add	r0, r4, #0
    movs	r1, #0
    mov	r3, ip
    bl	F_080E347C
.L_skip_9:
    movs	r5, #0
    lsl	r7, r7, #16
    ldr	r3, =CardListScreen + 0x1822
    mov	r8, r3
    add	r4, r6, #0
.L_loop_2:
    add	r0, r4, #0
    orr	r0, r7
    lsl	r2, r5, #2
    mov	r6, r8
    ldrb	r6, [r6, #0]
    lsl	r1, r6, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #6
    add	r2, r2, r1
    add	r2, #20
    movs	r3, #136
    lsl	r3, r3, #7
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #129
    lsl	r1, r1, #7
    bl	AddOamEntry
    add	r4, #32
    add	r5, #1
    cmp	r5, #2
    ble	.L_loop_2
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
