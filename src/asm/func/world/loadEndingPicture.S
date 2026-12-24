.file "loadEndingPicture.S"
.thumb
LoadEndingPicture:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r4, =0xFFFFF7E4
    add	sp, r4
    ldr	r4, =0x00000804
    add	r4, sp
    str	r3, [r4, #0]
    ldr	r7, =0x0000083C
    add	r7, sp
    ldr	r3, [r7, #0]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	sl, r0
    lsl	r1, r1, #16
    mov	r9, r1
    mov	r0, r9
    lsr	r0, r0, #16
    movs	r1, #128
    lsl	r1, r1, #4
    add	r1, sp
    str	r0, [r1, #0]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r4, =0x00000814
    add	r4, sp
    str	r2, [r4, #0]
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    ldr	r7, =0x00000808
    add	r7, sp
    str	r3, [r7, #0]
    ldr	r0, =0x00000804
    add	r0, sp
    ldr	r6, [r0, #0]
    ldrh	r1, [r6, #0]
    lsl	r0, r1, #1
    add	r1, r0, #0
    add	r1, #8
    add	r1, r1, r6
    mov	r8, r1
    add	r0, #16
    add	r0, r6, r0
    ldr	r2, =0x0000080C
    add	r2, sp
    str	r0, [r2, #0]
    lsl	r2, r3, #24
    lsr	r2, r2, #10
    ldr	r4, [r4, #0]
    lsl	r0, r4, #5
    movs	r1, #192
    lsl	r1, r1, #19
    add	r0, r0, r1
    add	r2, r2, r0
    movs	r7, #129
    lsl	r7, r7, #4
    add	r7, sp
    str	r2, [r7, #0]
    mov	r0, r8
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #5
    ldr	r1, =0x0000080C
    add	r1, sp
    ldr	r1, [r1, #0]
    add	r4, r1, r4
    add	r5, r4, #0
    add	r5, #8
    movs	r1, #128
    lsl	r1, r1, #4
    mov	r0, sp
    bl	FastClearMemory
    movs	r3, #0
    ldrh	r1, [r4, #0]
    cmp	r3, r1
    bcs	.L_skip
    ldr	r2, =0x000003FF
    mov	ip, r2
    mov	r4, r9
    lsr	r0, r4, #20
    lsl	r0, r0, #12
    mov	r9, r0
    ldr	r7, =0x00000818
    add	r7, sp
    str	r1, [r7, #0]
.L_loop:
    ldrh	r1, [r5, #0]
    add	r5, #2
    ldrh	r2, [r5, #0]
    add	r5, #2
    movs	r0, #63
    and	r0, r1
    add	r0, #7
    movs	r4, #255
    lsl	r4, r4, #8
    and	r1, r4
    lsl	r1, r1, #8
    movs	r7, #128
    lsl	r7, r7, #10
    add	r1, r1, r7
    lsr	r1, r1, #11
    orr	r0, r1
    add	r1, r2, #0
    movs	r4, #192
    lsl	r4, r4, #4
    and	r1, r4
    add	r0, sl
    lsl	r0, r0, #16
    mov	r7, ip
    and	r2, r7
    lsr	r0, r0, #15
    add	r0, sp
    ldr	r4, =0x00000814
    add	r4, sp
    ldr	r4, [r4, #0]
    add	r2, r2, r4
    orr	r1, r2
    mov	r7, r9
    orr	r1, r7
    strh	r1, [r0, #0]
    add	r0, r3, #1
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    ldr	r0, =0x00000818
    add	r0, sp
    ldr	r0, [r0, #0]
    cmp	r3, r0
    bcc	.L_loop
.L_skip:
    ldr	r1, =0x00000804
    add	r1, sp
    ldr	r0, [r1, #0]
    add	r0, #8
    movs	r2, #128
    lsl	r2, r2, #4
    add	r2, sp
    ldr	r2, [r2, #0]
    lsl	r1, r2, #1
    movs	r2, #160
    lsl	r2, r2, #19
    add	r1, r1, r2
    ldrh	r6, [r6, #0]
    lsr	r2, r6, #1
    bl	CpuFastSet
    mov	r3, r8
    ldrh	r3, [r3, #0]
    lsl	r2, r3, #4
    ldr	r4, =0x0000080C
    add	r4, sp
    ldr	r0, [r4, #0]
    movs	r7, #129
    lsl	r7, r7, #4
    add	r7, sp
    ldr	r1, [r7, #0]
    bl	CpuFastSet
    ldr	r0, =0x00000808
    add	r0, sp
    ldr	r0, [r0, #0]
    lsr	r1, r0, #8
    lsl	r1, r1, #11
    movs	r0, #192
    lsl	r0, r0, #19
    add	r1, r1, r0
    movs	r2, #128
    lsl	r2, r2, #2
    mov	r0, sp
    bl	CpuFastSet
    mov	r1, r8
    ldrh	r0, [r1, #0]
    ldr	r3, =0x0000081C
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
