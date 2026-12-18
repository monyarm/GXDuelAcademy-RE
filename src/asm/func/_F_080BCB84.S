.file "_F_080BCB84.S"
.thumb
F_080BCB84:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    ldr	r0, =SysState
    movs	r1, #228
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    cmp	r4, #0
    bne	.L_skip
    movs	r0, #1
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r2, #204
    lsl	r2, r2, #1
    add	r1, r4, r2
    movs	r0, #8
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    movs	r0, #168
    lsl	r0, r0, #1
    add	r7, r4, r0
    ldrh	r1, [r7, #0]
    mov	r9, r1
    ldrh	r6, [r7, #2]
    add	r6, r9
    bl	F_080BB890
    ldrb	r2, [r4, #16]
    lsl	r1, r2, #1
    add	r1, #66
    add	r0, r0, r1
    movs	r3, #166
    lsl	r3, r3, #1
    add	r5, r4, r3
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #1
    add	r0, r0, r1
    ldrh	r3, [r4, #16]
    lsr	r1, r3, #8
    movs	r3, #165
    lsl	r3, r3, #1
    add	r2, r4, r3
    ldrh	r2, [r2, #0]
    lsl	r2, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #6
    add	r0, r0, r1
    mov	ip, r0
    cmp	r6, #15
    ble	.L_skip_3
    movs	r0, #164
    lsl	r0, r0, #1
    add	r0, r0, r4
    mov	r8, r0
    str	r7, [sp, #0]
    movs	r1, #163
    lsl	r1, r1, #1
    add	r1, r1, r4
    mov	sl, r1
    mov	r2, r9
    str	r2, [sp, #8]
.L_loop:
    ldrh	r3, [r4, #10]
    ldrh	r7, [r5, #0]
    add	r1, r3, r7
    ldrb	r0, [r4, #18]
    sub	r0, #2
    mov	r2, r8
    ldrh	r2, [r2, #0]
    mul	r0, r2
    lsl	r0, r0, #1
    add	r1, r1, r0
    mov	r3, ip
    strh	r1, [r3, #0]
    ldrh	r7, [r4, #8]
    lsr	r0, r7, #8
    lsl	r0, r0, #12
    orr	r1, r0
    strh	r1, [r3, #0]
    add	r3, #64
    ldrb	r2, [r4, #18]
    ldrh	r0, [r4, #10]
    add	r0, r0, r2
    str	r0, [sp, #4]
    ldrh	r1, [r5, #0]
    ldr	r7, =0x0000FFFE
    add	r0, r1, r7
    ldr	r7, [sp, #4]
    add	r1, r7, r0
    sub	r0, r2, #2
    mov	r2, r8
    ldrh	r2, [r2, #0]
    mul	r0, r2
    lsl	r0, r0, #1
    add	r1, r1, r0
    strh	r1, [r3, #0]
    ldrh	r7, [r4, #8]
    lsr	r0, r7, #8
    lsl	r0, r0, #12
    orr	r1, r0
    strh	r1, [r3, #0]
    ldrh	r0, [r5, #0]
    add	r0, #1
    strh	r0, [r5, #0]
    movs	r1, #2
    add	ip, r1
    sub	r6, #16
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r2, sl
    ldrh	r2, [r2, #0]
    cmp	r0, r2
    bcs	.L_skip_4
    ldrb	r0, [r4, #18]
    sub	r0, #2
    ldrh	r3, [r5, #0]
    cmp	r3, r0
    blt	.L_skip_5
.L_skip_4:
    lsl	r0, r6, #16
    ldr	r7, [sp, #8]
    orr	r7, r0
    ldr	r0, [sp, #0]
    str	r7, [r0, #0]
    movs	r0, #1
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    cmp	r6, #15
    bgt	.L_loop
.L_skip_3:
    movs	r2, #168
    lsl	r2, r2, #1
    add	r1, r4, r2
    lsl	r0, r6, #16
    mov	r3, r9
    orr	r3, r0
    str	r3, [r1, #0]
    movs	r0, #0
.L_skip_2:
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
