.file "_F_080C6604.S"
.thumb
F_080C6604:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldr	r2, =PdaScreen
    movs	r0, #96
    ldrb	r1, [r2, #1]
    and	r0, r1
    cmp	r0, #96
    bne	.L_skip
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    cmp	r0, #32
    bne	.L_skip_2
    movs	r0, #1
    mov	r9, r0
    ldr	r0, [r2, #0]
    ldr	r1, =~PdaScreen_unk_0_15_MASK
    and	r0, r1
    str	r0, [r2, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #15
    bl	F_080C6BD8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
.L_skip_3:
    ldr	r0, =PdaScreen
    ldr	r0, [r0, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #26
    cmp	r0, #14
    bhi	.L_skip_4
    movs	r6, #0
    mov	r8, r6
    movs	r7, #0
.L_loop:
    ldr	r0, =PdaScreen
    ldr	r1, [r0, #0]
    movs	r0, #252
    lsl	r0, r0, #13
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_5
    lsl	r0, r6, #5
    add	r4, r0, #0
    add	r4, #148
    movs	r5, #64
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    lsl	r1, r1, #11
    lsr	r0, r1, #26
    cmp	r0, #3
    bhi	.L_skip_7
    add	r1, r0, #0
    lsl	r1, r1, #2
    movs	r0, #16
    sub	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    sub	r1, r7, #1
    mul	r0, r1
    add	r4, r0, #0
    add	r4, #164
    movs	r5, #64
    b	.L_skip_6
.L_skip_7:
    movs	r4, #164
    lsr	r1, r1, #26
    sub	r1, #4
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #5
    movs	r1, #11
    bl	__divsi3
    add	r5, r0, #0
    add	r5, #64
.L_skip_6:
    mov	r1, r8
    lsr	r2, r1, #16
    movs	r0, #230
    lsl	r0, r0, #2
    add	r2, r2, r0
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r3, #9
    bl	F_080C4DE0
    mov	r1, r9
    cmp	r1, #0
    beq	.L_skip_8
    ldr	r0, =PdaScreen
    ldrb	r0, [r0, #1]
    lsl	r0, r0, #29
    lsr	r0, r0, #31
    cmp	r6, r0
    bne	.L_skip_8
    sub	r0, r4, #1
    sub	r1, r5, #1
    lsl	r1, r1, #16
    orr	r0, r1
    movs	r1, #128
    ldr	r2, =0x0000E394
    bl	AddOamEntry
    lsl	r0, r5, #16
    orr	r4, r0
    add	r0, r4, #0
    movs	r1, #128
    ldr	r2, =0x0000F390
    bl	AddOamEntry
    b	.L_skip_9
    .ltorg
.L_skip_8:
    lsl	r0, r5, #16
    orr	r4, r0
    add	r0, r4, #0
    movs	r1, #128
    ldr	r2, =0x0000F38C
    bl	AddOamEntry
.L_skip_9:
    movs	r0, #192
    lsl	r0, r0, #10
    add	r8, r0
    add	r7, #2
    add	r6, #1
    cmp	r6, #1
    ble	.L_loop
.L_skip_4:
    mov	r0, r9
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
