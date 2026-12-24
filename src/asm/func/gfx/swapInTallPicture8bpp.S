.file "swapInTallPicture8bpp.S"
.thumb
SwapInTallPicture8bpp:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r4, =0xFFFFF7E8
    add	sp, r4
    add	r4, r2, #0
    ldr	r1, =0x00000804
    add	r1, sp
    str	r3, [r1, #0]
    ldr	r2, =0x00000838
    add	r2, sp
    ldr	r1, [r2, #0]
    ldr	r2, =0x0000083C
    add	r2, sp
    ldr	r3, [r2, #0]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r2, #128
    lsl	r2, r2, #4
    add	r2, sp
    str	r0, [r2, #0]
    lsl	r4, r4, #16
    lsr	r0, r4, #16
    mov	r8, r0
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
    ldr	r3, =0x00000808
    add	r3, sp
    str	r0, [r3, #0]
    ldr	r0, =0x00000804
    add	r0, sp
    ldr	r7, [r0, #0]
    ldrh	r1, [r7, #0]
    lsl	r0, r1, #1
    add	r1, r0, #0
    add	r1, #8
    add	r1, r7, r1
    ldr	r3, =0x0000080C
    add	r3, sp
    str	r1, [r3, #0]
    add	r0, #16
    add	r0, r0, r7
    mov	r9, r0
    mov	r1, r8
    lsl	r0, r1, #5
    add	r2, r2, r0
    movs	r3, #129
    lsl	r3, r3, #4
    add	r3, sp
    str	r2, [r3, #0]
    ldr	r1, =0x0000080C
    add	r1, sp
    ldr	r1, [r1, #0]
    ldrh	r1, [r1, #0]
    lsl	r0, r1, #6
    add	r0, r9
    mov	sl, r0
    mov	r5, sl
    add	r5, #8
    movs	r1, #128
    lsl	r1, r1, #4
    mov	r0, sp
    bl	FastClearMemory
    movs	r6, #0
    ldr	r2, =0x00000FFF
    mov	ip, r2
    ldr	r3, =0x0000021B
    lsr	r4, r4, #17
    ldr	r0, =0x00000814
    add	r0, sp
    str	r4, [r0, #0]
.L_loop:
    ldrh	r1, [r5, #0]
    add	r5, #2
    ldrh	r2, [r5, #0]
    add	r5, #2
    movs	r0, #63
    and	r0, r1
    movs	r4, #255
    lsl	r4, r4, #8
    and	r1, r4
    lsr	r1, r1, #3
    orr	r0, r1
    movs	r1, #128
    lsl	r1, r1, #4
    add	r1, sp
    ldr	r1, [r1, #0]
    add	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #15
    add	r0, sp
    mov	r4, ip
    and	r2, r4
    mov	r4, r8
    lsr	r1, r4, #1
    add	r2, r2, r1
    strh	r2, [r0, #0]
    add	r0, r6, #1
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    cmp	r6, r3
    bls	.L_loop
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
    ldr	r4, =0x00000804
    add	r4, sp
    ldr	r3, [r4, #0]
    add	r3, #10
    cmp	r0, #0
    bne	.L_skip
    movs	r4, #1
.L_loop_2:
    ldrh	r1, [r2, #0]
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_loop_2
.L_skip:
    ldr	r1, =PLTT + 0x2
    ldrh	r2, [r7, #0]
    sub	r2, #1
    lsr	r2, r2, #1
    ldr	r4, =0x001FFFFF
    and	r2, r4
    add	r0, r3, #0
    bl	CpuFastSet
    movs	r1, #160
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    movs	r2, #199
    lsl	r2, r2, #5
    mov	r0, r9
    movs	r3, #129
    lsl	r3, r3, #4
    add	r3, sp
    ldr	r1, [r3, #0]
    bl	CpuFastSet
    movs	r2, #128
    lsl	r2, r2, #2
    mov	r0, sp
    ldr	r3, =0x00000808
    add	r3, sp
    ldr	r1, [r3, #0]
    bl	CpuFastSet
    ldr	r0, =0x0000080C
    add	r0, sp
    ldr	r0, [r0, #0]
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #4
    and	r2, r4
    mov	r0, r9
    movs	r3, #129
    lsl	r3, r3, #4
    add	r3, sp
    ldr	r1, [r3, #0]
    bl	CpuFastSet
    ldr	r4, =VRAM + 0xF000
    ldr	r0, =0x00000808
    add	r0, sp
    str	r4, [r0, #0]
    movs	r6, #0
    mov	r1, sl
    ldrh	r1, [r1, #0]
    ldr	r2, =0xFFFFFDE4
    add	r0, r1, r2
    cmp	r6, r0
    bge	.L_skip_2
    movs	r3, #255
    lsl	r3, r3, #8
    mov	r8, r3
    ldr	r7, =0x00000FFF
.L_loop_3:
    ldrh	r0, [r5, #0]
    add	r5, #2
    ldrh	r1, [r5, #0]
    add	r5, #2
    movs	r4, #63
    and	r4, r0
    mov	r2, r8
    and	r0, r2
    lsl	r0, r0, #8
    ldr	r3, =0xFFEC0000
    add	r0, r0, r3
    lsr	r2, r0, #16
    ldr	r0, =0x00000808
    add	r0, sp
    ldr	r3, [r0, #0]
    lsl	r0, r2, #5
    orr	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r2, #20
    bls	.L_skip_3
    movs	r0, #128
    lsl	r0, r0, #4
    add	r3, r3, r0
    add	r0, r2, #0
    sub	r0, #20
    lsl	r0, r0, #16
    lsr	r0, r0, #11
    orr	r4, r0
    lsl	r0, r4, #16
    lsr	r0, r0, #16
.L_skip_3:
    movs	r2, #128
    lsl	r2, r2, #4
    add	r2, sp
    ldr	r2, [r2, #0]
    add	r0, r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #15
    add	r0, r0, r3
    and	r1, r7
    ldr	r3, =0x00000814
    add	r3, sp
    ldr	r3, [r3, #0]
    add	r1, r1, r3
    strh	r1, [r0, #0]
    add	r0, r6, #1
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    mov	r4, sl
    ldrh	r4, [r4, #0]
    ldr	r1, =0xFFFFFDE4
    add	r0, r4, r1
    cmp	r6, r0
    blt	.L_loop_3
.L_skip_2:
    ldr	r2, =0x0000080C
    add	r2, sp
    ldr	r2, [r2, #0]
    ldrh	r0, [r2, #0]
    ldr	r3, =0x00000818
    add	sp, r3
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
