.file "_F_080903E0.S"
.thumb
F_080903E0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r1, [sp, #0]
    movs	r5, #0
    lsl	r0, r0, #16
    asr	r7, r0, #16
    movs	r1, #129
    lsl	r1, r1, #7
    mov	r8, r1
    mov	sl, r0
    movs	r6, #72
    movs	r0, #138
    lsl	r0, r0, #2
    sub	r0, r0, r7
    lsl	r0, r0, #16
    mov	r9, r0
.L_loop:
    add	r0, r6, #0
    mov	r1, r9
    orr	r0, r1
    lsl	r4, r5, #2
    movs	r1, #129
    lsl	r1, r1, #2
    add	r2, r4, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r1, r8
    bl	AddOamEntry
    ldr	r0, =0x00000251
    sub	r0, r0, r7
    lsl	r0, r0, #16
    orr	r0, r6
    movs	r1, #145
    lsl	r1, r1, #2
    add	r2, r4, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r1, r8
    bl	AddOamEntry
    add	r6, #32
    add	r5, #1
    cmp	r5, #2
    ble	.L_loop
    ldr	r2, =UnkRam_02020C88
    ldrb	r1, [r2, #6]
    lsl	r0, r1, #30
    movs	r5, #0
    cmp	r0, #0
    beq	.L_skip
    mov	r0, sl
    asr	r1, r0, #16
    ldr	r0, =0x00000236
    sub	r0, r0, r1
    lsl	r7, r0, #16
    movs	r4, #101
    ldr	r0, =0x00000242
    mov	r8, r0
    sub	r1, r0, r1
    lsl	r6, r1, #16
.L_loop_2:
    lsl	r0, r5, #1
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #2
    beq	.L_skip_2
    cmp	r0, #2
    bgt	.L_skip_3
    cmp	r0, #1
    beq	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_3:
    cmp	r0, #3
    beq	.L_skip_6
    b	.L_skip_5
.L_skip_4:
    add	r0, r4, #0
    orr	r0, r7
    movs	r1, #64
    movs	r2, #224
    lsl	r2, r2, #2
    bl	AddOamEntry
    add	r0, r4, #0
    orr	r0, r6
    movs	r1, #64
    ldr	r2, =0x00000382
    bl	AddOamEntry
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r0, r4, #0
    orr	r0, r7
    movs	r1, #64
    ldr	r2, =0x00000382
    bl	AddOamEntry
    add	r0, r4, #0
    orr	r0, r6
    movs	r1, #64
    movs	r2, #224
    lsl	r2, r2, #2
    bl	AddOamEntry
    b	.L_skip_5
    .ltorg
.L_skip_6:
    add	r0, r4, #0
    orr	r0, r7
    movs	r1, #64
    mov	r2, r8
    bl	AddOamEntry
    add	r0, r4, #0
    orr	r0, r6
    movs	r1, #64
    mov	r2, r8
    bl	AddOamEntry
.L_skip_5:
    add	r4, #11
    add	r5, #1
    ldr	r2, =UnkRam_02020C88
    ldrb	r1, [r2, #6]
    lsl	r0, r1, #30
    lsr	r0, r0, #30
    cmp	r5, r0
    blt	.L_loop_2
.L_skip:
    ldr	r0, [sp, #0]
    cmp	r0, #2
    beq	.L_skip_7
    cmp	r0, #2
    bgt	.L_skip_8
    cmp	r0, #1
    beq	.L_skip_9
    b	.L_skip_10
    .ltorg
.L_skip_8:
    ldr	r1, [sp, #0]
    cmp	r1, #3
    beq	.L_skip_11
    b	.L_skip_10
.L_skip_9:
    movs	r0, #11
    add	r4, r5, #0
    mul	r4, r0
    add	r4, #101
    mov	r0, sl
    asr	r5, r0, #16
    ldr	r0, =0x00000236
    sub	r0, r0, r5
    lsl	r0, r0, #16
    orr	r0, r4
    movs	r2, #224
    lsl	r2, r2, #2
    movs	r1, #64
    bl	AddOamEntry
    ldr	r0, =0x00000242
    sub	r0, r0, r5
    lsl	r0, r0, #16
    orr	r4, r0
    ldr	r2, =0x00000382
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #11
    add	r4, r5, #0
    mul	r4, r0
    add	r4, #101
    mov	r1, sl
    asr	r5, r1, #16
    ldr	r0, =0x00000236
    sub	r0, r0, r5
    lsl	r0, r0, #16
    orr	r0, r4
    ldr	r2, =0x00000382
    movs	r1, #64
    bl	AddOamEntry
    ldr	r0, =0x00000242
    sub	r0, r0, r5
    lsl	r0, r0, #16
    orr	r4, r0
    movs	r2, #224
    lsl	r2, r2, #2
.L_skip_12:
    add	r0, r4, #0
    movs	r1, #64
    bl	AddOamEntry
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    movs	r0, #11
    mul	r5, r0
    add	r5, #101
    mov	r0, sl
    asr	r4, r0, #16
    ldr	r0, =0x00000236
    sub	r0, r0, r4
    lsl	r0, r0, #16
    orr	r0, r5
    ldr	r6, =0x00000242
    movs	r1, #64
    add	r2, r6, #0
    bl	AddOamEntry
    sub	r4, r6, r4
    lsl	r4, r4, #16
    orr	r5, r4
    add	r0, r5, #0
    movs	r1, #64
    add	r2, r6, #0
    bl	AddOamEntry
.L_skip_10:
    mov	r1, sl
    asr	r0, r1, #16
    movs	r4, #137
    lsl	r4, r4, #2
    sub	r4, r4, r0
    lsl	r4, r4, #16
    movs	r0, #88
    orr	r0, r4
    ldr	r5, =0x000080C0
    movs	r6, #160
    lsl	r6, r6, #2
    add	r1, r5, #0
    add	r2, r6, #0
    bl	AddOamEntry
    movs	r0, #120
    orr	r4, r0
    movs	r3, #128
    lsl	r3, r3, #5
    add	r0, r4, #0
    add	r1, r5, #0
    add	r2, r6, #0
    bl	AddFlippedOamEntry
    ldr	r0, =0x00008080
    mov	r8, r0
    movs	r7, #128
    lsl	r7, r7, #2
    sub	r6, #96
    movs	r5, #1
.L_loop_3:
    mov	r1, sl
    asr	r4, r1, #16
    sub	r4, r6, r4
    lsl	r4, r4, #16
    movs	r0, #72
    orr	r0, r4
    mov	r1, r8
    add	r2, r7, #0
    bl	AddOamEntry
    movs	r0, #152
    orr	r4, r0
    add	r0, r4, #0
    mov	r1, r8
    add	r2, r7, #0
    movs	r3, #128
    lsl	r3, r3, #5
    bl	AddFlippedOamEntry
    add	r6, #40
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop_3
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
