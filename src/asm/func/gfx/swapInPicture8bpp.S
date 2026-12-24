.file "swapInPicture8bpp.S"
.thumb
SwapInPicture8bpp:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r4, =0xFFFFF7E8
    add	sp, r4
    movs	r1, #128
    lsl	r1, r1, #4
    add	r1, sp
    str	r3, [r1, #0]
    ldr	r3, =0x00000838
    add	r3, sp
    ldr	r1, [r3, #0]
    ldr	r4, =0x0000083C
    add	r4, sp
    ldr	r3, [r4, #0]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	sl, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r7, #129
    lsl	r7, r7, #4
    add	r7, sp
    str	r2, [r7, #0]
    lsl	r1, r1, #24
    lsl	r3, r3, #24
    movs	r2, #192
    lsl	r2, r2, #18
    and	r2, r1
    lsr	r2, r2, #10
    movs	r1, #192
    lsl	r1, r1, #19
    add	r2, r2, r1
    movs	r0, #248
    lsl	r0, r0, #21
    and	r0, r3
    lsr	r0, r0, #13
    add	r0, r0, r1
    ldr	r3, =0x00000804
    add	r3, sp
    str	r0, [r3, #0]
    movs	r4, #128
    lsl	r4, r4, #4
    add	r4, sp
    ldr	r6, [r4, #0]
    ldrh	r7, [r6, #0]
    lsl	r0, r7, #1
    add	r1, r0, #0
    add	r1, #8
    add	r1, r1, r6
    mov	r8, r1
    add	r0, #16
    add	r0, r6, r0
    ldr	r1, =0x00000808
    add	r1, sp
    str	r0, [r1, #0]
    movs	r3, #129
    lsl	r3, r3, #4
    add	r3, sp
    ldr	r3, [r3, #0]
    lsl	r0, r3, #5
    add	r2, r2, r0
    ldr	r4, =0x0000080C
    add	r4, sp
    str	r2, [r4, #0]
    mov	r7, r8
    ldrh	r7, [r7, #0]
    lsl	r4, r7, #6
    ldr	r0, [r1, #0]
    add	r4, r0, r4
    add	r5, r4, #0
    add	r5, #8
    movs	r1, #128
    lsl	r1, r1, #4
    mov	r0, sp
    bl	FastClearMemory
    movs	r3, #0
    ldrh	r0, [r4, #0]
    cmp	r3, r0
    bcs	.L_skip
    movs	r1, #255
    lsl	r1, r1, #8
    mov	r9, r1
    ldr	r4, =0x00000FFF
    mov	ip, r4
    ldr	r7, =0x00000814
    add	r7, sp
    str	r0, [r7, #0]
.L_loop:
    ldrh	r1, [r5, #0]
    add	r5, #2
    ldrh	r2, [r5, #0]
    add	r5, #2
    movs	r0, #63
    and	r0, r1
    mov	r4, r9
    and	r1, r4
    lsr	r1, r1, #3
    orr	r0, r1
    add	r0, sl
    lsl	r0, r0, #16
    lsr	r0, r0, #15
    add	r0, sp
    mov	r7, ip
    and	r2, r7
    movs	r4, #129
    lsl	r4, r4, #4
    add	r4, sp
    ldr	r4, [r4, #0]
    lsr	r1, r4, #1
    add	r2, r2, r1
    strh	r2, [r0, #0]
    add	r0, r3, #1
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    ldr	r7, =0x00000814
    add	r7, sp
    ldr	r7, [r7, #0]
    cmp	r3, r7
    bcc	.L_loop
.L_skip:
    ldr	r0, =SysState
    movs	r1, #162
    lsl	r1, r1, #1
    add	r2, r0, r1
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFE
    and	r0, r1
    ldrh	r1, [r2, #0]
    strh	r0, [r2, #0]
    ldrh	r1, [r2, #0]
    movs	r0, #1
    and	r0, r1
    movs	r4, #128
    lsl	r4, r4, #4
    add	r4, sp
    ldr	r3, [r4, #0]
    add	r3, #10
    cmp	r0, #0
    bne	.L_skip_2
    movs	r4, #1
.L_loop_2:
    ldrh	r1, [r2, #0]
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_loop_2
.L_skip_2:
    ldr	r1, =PLTT + 0x2
    ldrh	r2, [r6, #0]
    sub	r2, #1
    ldr	r4, =0x001FFFFF
    and	r2, r4
    add	r0, r3, #0
    bl	CpuSet
    mov	r7, r8
    ldrh	r7, [r7, #0]
    lsl	r2, r7, #4
    and	r2, r4
    ldr	r1, =0x00000808
    add	r1, sp
    ldr	r0, [r1, #0]
    ldr	r3, =0x0000080C
    add	r3, sp
    ldr	r1, [r3, #0]
    bl	CpuFastSet
    movs	r2, #128
    lsl	r2, r2, #2
    mov	r0, sp
    ldr	r4, =0x00000804
    add	r4, sp
    ldr	r1, [r4, #0]
    bl	CpuFastSet
    mov	r7, r8
    ldrh	r0, [r7, #0]
    ldr	r3, =0x00000818
    add	sp, r3
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
