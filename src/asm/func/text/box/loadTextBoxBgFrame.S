.file "loadTextBoxBgFrame.S"
.thumb
LoadTextBoxBgFrame:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #32
    add	r5, r0, #0
    ldr	r0, =SysState
    movs	r1, #232
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	sl, r0
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r1, =blue_box_set
    ldrh	r2, [r0, #8]
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	r8, r0
    mov	r3, sl
    ldrb	r3, [r3, #3]
    lsl	r1, r3, #24
    lsr	r0, r1, #30
    lsl	r0, r0, #1
    ldr	r4, =REG_BG0CNT
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    movs	r4, #12
    and	r4, r0
    lsl	r4, r4, #12
    mov	r6, sl
    ldrh	r6, [r6, #2]
    lsl	r0, r6, #18
    lsr	r0, r0, #13
    movs	r2, #192
    lsl	r2, r2, #19
    add	r0, r0, r2
    add	r4, r4, r0
    lsr	r1, r1, #30
    lsl	r1, r1, #1
    ldr	r3, =REG_BG0CNT
    add	r1, r1, r3
    ldrh	r0, [r1, #0]
    movs	r1, #248
    lsl	r1, r1, #5
    and	r1, r0
    lsl	r1, r1, #3
    mov	r6, sl
    ldrh	r6, [r6, #6]
    lsl	r0, r6, #1
    add	r0, r0, r2
    add	r7, r1, r0
    mov	r1, sl
    ldrh	r1, [r1, #4]
    lsl	r0, r1, #28
    lsr	r0, r0, #16
    mov	r9, r0
    mov	r1, r8
    add	r1, #128
    add	r0, r4, #0
    movs	r2, #32
    bl	CopyData
    add	r0, r4, #0
    add	r0, #32
    lsl	r2, r5, #16
    str	r2, [sp, #0]
    lsr	r6, r2, #16
    sub	r6, #2
    lsr	r5, r5, #16
    str	r5, [sp, #4]
    sub	r5, #2
    add	r3, r6, #0
    mul	r3, r5
    str	r3, [sp, #8]
    add	r2, r3, #0
    sub	r2, #1
    lsl	r2, r2, #5
    add	r1, r4, #0
    bl	CopyData
    lsl	r5, r5, #5
    add	r0, r6, #0
    mul	r0, r5
    add	r4, r4, r0
    add	r0, r4, #0
    mov	r1, r8
    movs	r2, #128
    bl	CopyData
    movs	r5, #160
    add	r8, r5
    add	r4, #128
    add	r0, r4, #0
    mov	r1, r8
    movs	r2, #128
    bl	CopyData
    add	r4, #128
    add	r0, r4, #0
    movs	r1, #32
    bl	CallsFastClearMemory
    mov	r6, sl
    ldrh	r6, [r6, #2]
    lsl	r0, r6, #18
    lsr	r1, r0, #18
    mov	ip, r1
    add	r0, r1, #0
    ldr	r2, [sp, #8]
    add	r0, r0, r2
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    mov	r3, sl
    ldrb	r3, [r3, #3]
    lsr	r0, r3, #6
    lsl	r0, r0, #1
    ldr	r4, =REG_BG0CNT
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    movs	r5, #248
    lsl	r5, r5, #5
    and	r5, r0
    lsl	r6, r5, #3
    movs	r0, #192
    lsl	r0, r0, #19
    add	r1, r6, r0
    movs	r3, #0
    ldr	r4, =0x000003FF
    ldr	r5, [sp, #0]
    mov	sl, r5
    ldr	r5, [sp, #4]
    add	r0, r2, #0
    add	r0, #8
    mov	r6, r9
    orr	r0, r6
.L_loop:
    strh	r0, [r1, #0]
    add	r1, #2
    add	r3, #1
    cmp	r3, r4
    bls	.L_loop
    add	r0, r2, #0
    add	r1, r0, #1
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    mov	r1, r9
    orr	r0, r1
    strh	r0, [r7, #0]
    add	r7, #2
    movs	r3, #1
    mov	r4, sl
    lsr	r0, r4, #16
    sub	r0, #1
    cmp	r3, r0
    bcs	.L_skip_3
    add	r1, r2, #0
    mov	r6, r9
    orr	r1, r6
.L_loop_2:
    strh	r1, [r7, #0]
    add	r7, #2
    add	r3, #1
    cmp	r3, r0
    bcc	.L_loop_2
.L_skip_3:
    add	r0, r2, #1
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    add	r1, r2, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    mov	r0, r9
    orr	r1, r0
    strh	r1, [r7, #0]
    add	r7, #2
    mov	r1, sl
    lsr	r3, r1, #16
    movs	r0, #32
    sub	r0, r0, r3
    lsl	r4, r0, #1
    add	r7, r7, r4
    movs	r1, #1
    sub	r0, r5, #1
    cmp	r1, r0
    bcs	.L_skip_4
    mov	r5, sl
    str	r5, [sp, #24]
    sub	r3, #1
    str	r3, [sp, #28]
    add	r6, r2, #1
    mov	r3, r9
    orr	r6, r3
    str	r4, [sp, #20]
    mov	r8, r0
.L_loop_4:
    add	r0, r2, #0
    mov	r4, r9
    orr	r0, r4
    strh	r0, [r7, #0]
    add	r7, #2
    movs	r3, #1
    add	r5, r1, #1
    ldr	r0, [sp, #28]
    cmp	r3, r0
    bcs	.L_skip_5
    ldr	r1, [sp, #24]
    lsr	r0, r1, #16
    sub	r4, r0, #1
.L_loop_3:
    mov	r1, ip
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	ip, r0
    mov	r0, r9
    orr	r1, r0
    strh	r1, [r7, #0]
    add	r7, #2
    add	r3, #1
    cmp	r3, r4
    bcc	.L_loop_3
.L_skip_5:
    strh	r6, [r7, #0]
    add	r7, #2
    ldr	r1, [sp, #20]
    add	r7, r7, r1
    add	r1, r5, #0
    cmp	r1, r8
    bcc	.L_loop_4
.L_skip_4:
    add	r0, r2, #2
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    add	r1, r2, #0
.L_loop_6:
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    mov	r3, r9
    orr	r1, r3
    strh	r1, [r7, #0]
    add	r7, #2
    movs	r3, #1
    mov	r4, sl
    lsr	r0, r4, #16
    sub	r0, #1
    cmp	r3, r0
    bcs	.L_skip_6
    add	r1, r2, #0
    mov	r5, r9
    orr	r1, r5
.L_loop_5:
    strh	r1, [r7, #0]
    add	r7, #2
    add	r3, #1
    cmp	r3, r0
    bcc	.L_loop_5
.L_skip_6:
    add	r0, r2, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r6, r9
    orr	r0, r6
    strh	r0, [r7, #0]
.L_skip_2:
    add	sp, #32
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
