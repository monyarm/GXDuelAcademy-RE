.file "_F_08095730.S"
.thumb
F_08095730:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #20
    str	r0, [sp, #0]
    str	r1, [sp, #4]
    lsl	r2, r2, #16
    lsr	r2, r2, #19
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    str	r2, [sp, #8]
    movs	r7, #8
    movs	r0, #0
    str	r0, [sp, #12]
.L_loop_4:
    ldr	r0, [sp, #8]
    add	r1, r7, #0
    bl	__udivsi3
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	sl, r0
    movs	r0, #0
    cmp	r0, sl
    bge	.L_skip
.L_loop_3:
    cmp	r7, #3
    bls	.L_skip_2
    movs	r6, #0
    add	r1, r0, #0
    mul	r1, r7
    ldr	r3, [sp, #12]
    lsl	r2, r3, #3
    lsl	r3, r3, #5
    add	r0, #1
    str	r0, [sp, #16]
    lsl	r0, r1, #3
    ldr	r4, [sp, #4]
    add	r0, r4, r0
    add	r0, r0, r2
    lsl	r0, r0, #16
    mov	r9, r0
    lsl	r0, r1, #5
    ldr	r5, [sp, #0]
    movs	r1, #128
    lsl	r1, r1, #2
    add	r0, r0, r1
    add	r4, r0, r3
.L_loop:
    cmp	r7, #4
    beq	.L_skip_3
    cmp	r7, #8
    bne	.L_skip_4
    movs	r2, #192
    mov	r8, r2
    cmp	r6, #3
    bne	.L_skip_4
    ldr	r3, =0x000080C0
    mov	r8, r3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =0x000040C0
    mov	r8, r0
    cmp	r6, #3
    bne	.L_skip_4
    movs	r1, #128
    mov	r8, r1
.L_skip_4:
    lsl	r3, r4, #16
    add	r0, r5, #0
    mov	r2, r9
    orr	r0, r2
    mov	r2, r8
    lsl	r1, r2, #16
    lsr	r1, r1, #16
    ldr	r2, =DuelFieldState
    ldrb	r2, [r2, #26]
    lsl	r2, r2, #28
    lsr	r2, r2, #2
    orr	r2, r3
    lsr	r2, r2, #16
    bl	AddOamEntry
    add	r5, #64
    add	r4, #8
    add	r6, #1
    cmp	r6, #3
    ble	.L_loop
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r6, #0
    add	r1, r0, #0
    mul	r1, r7
    ldr	r3, [sp, #12]
    lsl	r2, r3, #3
    lsl	r3, r3, #5
    add	r0, #1
    str	r0, [sp, #16]
    lsl	r0, r1, #3
    ldr	r4, [sp, #4]
    add	r0, r4, r0
    add	r0, r0, r2
    lsl	r0, r0, #16
    mov	r9, r0
    lsl	r0, r1, #5
    ldr	r5, [sp, #0]
    movs	r1, #128
    lsl	r1, r1, #2
    add	r0, r0, r1
    add	r4, r0, r3
.L_loop_2:
    cmp	r7, #1
    beq	.L_skip_6
    cmp	r7, #2
    bne	.L_skip_7
    movs	r2, #129
    lsl	r2, r2, #7
    mov	r8, r2
    b	.L_skip_7
.L_skip_6:
    ldr	r3, =0x00004040
    mov	r8, r3
.L_skip_7:
    lsl	r3, r4, #16
    add	r0, r5, #0
    mov	r1, r9
    orr	r0, r1
    mov	r2, r8
    lsl	r1, r2, #16
    lsr	r1, r1, #16
    ldr	r2, =DuelFieldState
    ldrb	r2, [r2, #26]
    lsl	r2, r2, #28
    lsr	r2, r2, #2
    orr	r2, r3
    lsr	r2, r2, #16
    bl	AddOamEntry
    add	r5, #32
    add	r4, #4
    add	r6, #1
    cmp	r6, #6
    ble	.L_loop_2
.L_skip_5:
    ldr	r0, [sp, #16]
    cmp	r0, sl
    blt	.L_loop_3
.L_skip:
    mov	r0, sl
    mul	r0, r7
    ldr	r3, [sp, #8]
    cmp	r3, r0
    ble	.L_skip_8
    mov	r4, sl
    cmp	r4, #0
    beq	.L_skip_9
    sub	r0, r3, r0
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    str	r0, [sp, #8]
    ldr	r1, [sp, #12]
    add	r0, r1, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    str	r0, [sp, #12]
.L_skip_9:
    lsr	r7, r7, #1
    cmp	r7, #0
    beq	.L_skip_8
    b	.L_loop_4
.L_skip_8:
    add	sp, #20
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
