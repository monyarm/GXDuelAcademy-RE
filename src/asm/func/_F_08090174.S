.file "_F_08090174.S"
.thumb
F_08090174:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    movs	r4, #0
    ldr	r6, =DuelFieldState
    movs	r0, #236
    lsl	r0, r0, #1
    mov	r8, r0
    movs	r7, #28
    movs	r5, #128
    lsl	r5, r5, #14
.L_loop:
    ldrh	r0, [r6, #6]
    add	r0, r8
    orr	r0, r5
    movs	r2, #128
    lsl	r2, r2, #3
    add	r1, r2, #0
    add	r2, r7, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r1, =0x00008080
    bl	AddOamEntry
    ldrh	r1, [r6, #6]
    add	r1, r8
    cmp	r4, #1
    bne	.L_skip
    movs	r0, #128
    lsl	r0, r0, #13
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #208
    lsl	r0, r0, #15
.L_skip_2:
    orr	r0, r1
    movs	r1, #129
    lsl	r1, r1, #7
    movs	r2, #142
    lsl	r2, r2, #1
    bl	AddOamEntry
    movs	r0, #132
    lsl	r0, r0, #1
    ldrh	r2, [r6, #6]
    sub	r1, r0, r2
    cmp	r4, #1
    bne	.L_skip_3
    movs	r0, #128
    lsl	r0, r0, #12
    b	.L_skip_4
.L_skip_3:
    movs	r0, #224
    lsl	r0, r0, #15
.L_skip_4:
    orr	r0, r1
    movs	r1, #129
    lsl	r1, r1, #7
    movs	r2, #138
    lsl	r2, r2, #1
    bl	AddOamEntry
    add	r7, #128
    movs	r0, #128
    lsl	r0, r0, #14
    add	r5, r5, r0
    add	r4, #1
    cmp	r4, #1
    ble	.L_loop
    ldr	r0, =DuelFieldState
    ldrh	r0, [r0, #6]
    movs	r1, #244
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r1, #128
    lsl	r1, r1, #14
    orr	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    ldr	r2, =0x0000041E
    bl	AddOamEntry
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
