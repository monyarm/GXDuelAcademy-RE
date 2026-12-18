.file "_F_080DC664.S"
.thumb
F_080DC664:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    mov	ip, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	sl, r2
    mov	r0, ip
    str	r0, [sp, #4]
    ldrh	r1, [r0, #0]
    lsl	r0, r1, #1
    add	r1, r0, #0
    add	r1, #8
    ldr	r2, [sp, #4]
    add	r1, r1, r2
    mov	r9, r1
    add	r0, #16
    add	r2, r2, r0
    mov	r3, sl
    lsl	r0, r3, #5
    ldr	r7, =VRAM + 0x4000
    add	r5, r0, r7
    ldrh	r1, [r1, #0]
    lsl	r0, r1, #6
    add	r0, r0, r2
    mov	r8, r0
    mov	r4, r8
    add	r4, #8
    movs	r3, #0
    cmp	r1, #0
    beq	.L_skip
.L_loop:
    ldrh	r0, [r2, #0]
    add	r1, r0, #0
    movs	r7, #255
    lsl	r7, r7, #8
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_2
    lsl	r0, r6, #8
    add	r0, r1, r0
    lsl	r0, r0, #16
    lsr	r1, r0, #16
.L_skip_2:
    movs	r0, #255
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    add	r0, r1, r6
    lsl	r0, r0, #16
    lsr	r1, r0, #16
.L_skip_3:
    strh	r1, [r5, #0]
    add	r5, #2
    add	r2, #2
    add	r0, r3, #1
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    mov	r1, r9
    ldrh	r1, [r1, #0]
    lsl	r0, r1, #5
    cmp	r3, r0
    blt	.L_loop
.L_skip:
    lsl	r0, r6, #1
    movs	r1, #160
    lsl	r1, r1, #19
    add	r0, r0, r1
    mov	r1, ip
    add	r1, #8
    ldr	r3, [sp, #4]
    ldrh	r3, [r3, #0]
    lsl	r2, r3, #1
    bl	LoadDataInWordChuncks
    movs	r3, #0
    mov	r5, r8
    ldrh	r5, [r5, #0]
    cmp	r3, r5
    bcs	.L_skip_4
    movs	r7, #255
    lsl	r7, r7, #8
    mov	ip, r7
    movs	r6, #192
    lsl	r6, r6, #19
    ldr	r5, =0x00000FFF
.L_loop_2:
    ldrh	r1, [r4, #0]
    add	r4, #2
    ldrh	r2, [r4, #0]
    add	r4, #2
    movs	r0, #63
    and	r0, r1
    mov	r7, ip
    and	r1, r7
    lsr	r1, r1, #3
    orr	r0, r1
    ldr	r1, [sp, #0]
    add	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #15
    add	r0, r0, r6
    and	r2, r5
    mov	r7, sl
    lsr	r1, r7, #1
    add	r2, r2, r1
    strh	r2, [r0, #0]
    add	r0, r3, #1
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    mov	r0, r8
    ldrh	r0, [r0, #0]
    cmp	r3, r0
    bcc	.L_loop_2
.L_skip_4:
    mov	r1, r9
    ldrh	r0, [r1, #0]
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
