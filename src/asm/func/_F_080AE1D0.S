.file "_F_080AE1D0.S"
.thumb
F_080AE1D0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #52
    mov	r7, sp
    str	r1, [r7, #4]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [r7, #0]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	sl, r2
    mov	r1, sp
    add	r0, r1, #0
    str	r0, [r7, #20]
    mov	r1, sl
    mul	r1, r2
    lsl	r0, r1, #5
    lsr	r0, r0, #3
    mov	r2, sp
    sub	r2, r2, r0
    mov	sp, r2
    mov	r8, sp
    lsl	r1, r1, #4
    lsr	r1, r1, #3
    add	r1, #3
    lsr	r1, r1, #2
    lsl	r1, r1, #2
    sub	r2, r2, r1
    mov	sp, r2
    mov	r3, sp
    str	r3, [r7, #12]
    movs	r0, #0
    str	r0, [r7, #8]
    ldr	r1, [r7, #0]
    cmp	r1, #0
    beq	.L_skip
    ldr	r1, [r7, #4]
    ldr	r6, [r7, #0]
.L_loop:
    ldrh	r2, [r1, #0]
    ldr	r3, [r7, #8]
    add	r0, r2, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [r7, #8]
    add	r1, #2
    sub	r6, #1
    cmp	r6, #0
    bne	.L_loop
.L_skip:
    movs	r6, #0
    mov	r1, sl
    lsl	r0, r1, #1
    mov	r2, sl
    mul	r2, r1
    str	r2, [r7, #36]
    str	r0, [r7, #24]
    cmp	r6, r0
    bge	.L_skip_2
.L_loop_4:
    mov	r3, sl
    sub	r3, r6, r3
    mov	r9, r3
    movs	r5, #0
    add	r1, r6, #1
    str	r1, [r7, #28]
    cmp	r5, r0
    bge	.L_skip_3
    ldr	r3, [r7, #24]
    add	r2, r6, #0
    mul	r2, r3
    str	r2, [r7, #16]
.L_loop_3:
    mov	r0, sl
    sub	r4, r5, r0
    add	r0, r4, #0
    mov	r1, r9
    bl	F_080AE130
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    ldr	r1, [r7, #16]
    add	r0, r5, r1
    mov	r3, r8
    add	r2, r3, r0
    movs	r0, #0
    strb	r0, [r2, #0]
    add	r1, r4, #0
    mul	r1, r4
    mov	r3, r9
    mov	r0, r9
    mul	r0, r3
    add	r1, r1, r0
    add	r5, #1
    str	r5, [r7, #32]
    ldr	r0, [r7, #36]
    cmp	r0, r1
    blt	.L_skip_4
    movs	r3, #0
    movs	r1, #0
    str	r1, [r7, #40]
    ldr	r0, [r7, #0]
    cmp	r3, r0
    bge	.L_skip_4
    add	r5, r2, #0
    ldr	r4, [r7, #4]
.L_loop_2:
    ldrh	r1, [r4, #0]
    add	r0, r1, r3
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    lsl	r0, r3, #7
    ldr	r1, [r7, #8]
    str	r3, [r7, #48]
    bl	F_080F240C
    ldr	r3, [r7, #48]
    cmp	r6, r0
    bge	.L_skip_5
    ldr	r0, [r7, #40]
    add	r0, #1
    strb	r0, [r5, #0]
    b	.L_skip_4
.L_skip_5:
    add	r4, #2
    ldr	r2, [r7, #40]
    add	r2, #1
    str	r2, [r7, #40]
    ldr	r0, [r7, #0]
    cmp	r2, r0
    blt	.L_loop_2
.L_skip_4:
    ldr	r5, [r7, #32]
    ldr	r1, [r7, #24]
    cmp	r5, r1
    blt	.L_loop_3
.L_skip_3:
    ldr	r6, [r7, #28]
    ldr	r0, [r7, #24]
    cmp	r6, r0
    blt	.L_loop_4
.L_skip_2:
    ldr	r4, [r7, #12]
    movs	r6, #0
    b	.L_skip_6
.L_loop_7:
    movs	r5, #0
    add	r2, r6, #1
    str	r2, [r7, #28]
    b	.L_skip_7
.L_loop_6:
    movs	r3, #0
    str	r3, [r7, #40]
    add	r0, r5, #1
    str	r0, [r7, #32]
    lsl	r1, r6, #3
    mov	ip, r1
    lsl	r5, r5, #3
    mov	r9, r5
    movs	r5, #15
.L_loop_5:
    ldr	r0, [r7, #40]
    add	r0, ip
    ldr	r2, [r7, #24]
    add	r3, r0, #0
    mul	r3, r2
    add	r3, r9
    mov	r1, r8
    add	r0, r1, r3
    add	r2, r5, #0
    ldrb	r0, [r0, #0]
    and	r2, r0
    add	r1, r3, #1
    add	r1, r8
    add	r0, r5, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #4
    orr	r2, r0
    strb	r2, [r4, #0]
    add	r4, #1
    add	r0, r3, #2
    add	r0, r8
    add	r2, r5, #0
    ldrb	r0, [r0, #0]
    and	r2, r0
    add	r1, r3, #3
    add	r1, r8
    add	r0, r5, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #4
    orr	r2, r0
    strb	r2, [r4, #0]
    add	r4, #1
    add	r0, r3, #4
    add	r0, r8
    add	r2, r5, #0
    ldrb	r0, [r0, #0]
    and	r2, r0
    add	r1, r3, #5
    add	r1, r8
    add	r0, r5, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #4
    orr	r2, r0
    strb	r2, [r4, #0]
    add	r4, #1
    add	r0, r3, #6
    add	r0, r8
    add	r1, r5, #0
    ldrb	r0, [r0, #0]
    and	r1, r0
    add	r3, #7
    add	r3, r8
    add	r0, r5, #0
    ldrb	r3, [r3, #0]
    and	r0, r3
    lsl	r0, r0, #4
    orr	r1, r0
    strb	r1, [r4, #0]
    add	r4, #1
    ldr	r2, [r7, #40]
    add	r2, #1
    str	r2, [r7, #40]
    cmp	r2, #7
    ble	.L_loop_5
    ldr	r5, [r7, #32]
.L_skip_7:
    mov	r0, sl
    asr	r0, r0, #2
    cmp	r5, r0
    blt	.L_loop_6
    ldr	r6, [r7, #28]
.L_skip_6:
    mov	r0, sl
    asr	r0, r0, #2
    cmp	r6, r0
    blt	.L_loop_7
    ldr	r0, =VRAM + 0x4020
    ldr	r3, [r7, #36]
    lsl	r2, r3, #1
    ldr	r1, [r7, #12]
    bl	LoadDataInWordChuncks
    movs	r2, #192
    lsl	r2, r2, #19
    movs	r3, #1
    movs	r1, #128
    lsl	r1, r1, #4
    add	r0, r4, #0
    str	r2, [r7, #44]
    str	r3, [r7, #48]
    bl	FastClearMemory
    movs	r6, #0
    ldr	r2, [r7, #44]
    ldr	r3, [r7, #48]
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_9:
    movs	r5, #0
    add	r6, #1
    str	r6, [r7, #28]
    b	.L_skip_9
.L_loop_8:
    add	r1, r3, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    strh	r1, [r2, #0]
    add	r2, #2
    add	r5, #1
.L_skip_9:
    mov	r0, sl
    asr	r1, r0, #2
    cmp	r5, r1
    blt	.L_loop_8
    movs	r0, #32
    sub	r0, r0, r1
    lsl	r0, r0, #1
    add	r2, r2, r0
    ldr	r6, [r7, #28]
.L_skip_8:
    mov	r0, sl
    asr	r0, r0, #2
    cmp	r6, r0
    blt	.L_loop_9
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r2, #128
    lsl	r2, r2, #1
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r2, #160
    lsl	r2, r2, #19
    ldr	r3, =0x00001F9B
    add	r0, r3, #0
    strh	r0, [r2, #2]
    ldr	r1, =0x0000027E
    add	r0, r1, #0
    strh	r0, [r2, #4]
    ldr	r3, =0x00007C37
    add	r0, r3, #0
    strh	r0, [r2, #6]
    ldr	r1, =0x000079E3
    add	r0, r1, #0
    strh	r0, [r2, #8]
    ldr	r3, =0x00000BEA
    add	r0, r3, #0
    strh	r0, [r2, #10]
    ldr	r1, =0x00006C7F
    add	r0, r1, #0
    strh	r0, [r2, #12]
    ldr	r2, [r7, #20]
    mov	sp, r2
    add	sp, #52
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
