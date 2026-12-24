.file "loadPicture8bpp.S"
.thumb
LoadPicture8bpp:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    str	r3, [sp, #4]
    ldr	r3, [sp, #48]
    ldr	r4, [sp, #52]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r1, [sp, #12]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	sl, r2
    lsl	r3, r3, #24
    lsl	r4, r4, #24
    movs	r2, #192
    lsl	r2, r2, #18
    and	r2, r3
    lsr	r2, r2, #10
    movs	r1, #192
    lsl	r1, r1, #19
    add	r2, r2, r1
    movs	r0, #248
    lsl	r0, r0, #21
    and	r0, r4
    lsr	r0, r0, #13
    add	r0, r0, r1
    str	r0, [sp, #8]
    ldr	r4, [sp, #4]
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #1
    add	r1, r0, #0
    add	r1, #8
    add	r1, r1, r4
    mov	r9, r1
    add	r0, #16
    add	r3, r4, r0
    mov	r7, sl
    lsl	r0, r7, #5
    add	r2, r2, r0
    ldrh	r1, [r1, #0]
    lsl	r0, r1, #6
    add	r0, r0, r3
    mov	r8, r0
    mov	r6, r8
    add	r6, #8
    movs	r5, #0
    cmp	r1, #0
    beq	.L_skip
    movs	r0, #255
    lsl	r0, r0, #8
    mov	ip, r0
.L_loop:
    ldrh	r0, [r3, #0]
    add	r1, r0, #0
    mov	r7, ip
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r7, [sp, #12]
    lsl	r0, r7, #8
    add	r0, r1, r0
    lsl	r0, r0, #16
    lsr	r1, r0, #16
.L_skip_2:
    movs	r0, #255
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r7, [sp, #12]
    add	r0, r1, r7
    lsl	r0, r0, #16
    lsr	r1, r0, #16
.L_skip_3:
    strh	r1, [r2, #0]
    add	r2, #2
    add	r3, #2
    add	r0, r5, #1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    mov	r1, r9
    ldrh	r1, [r1, #0]
    lsl	r0, r1, #5
    cmp	r5, r0
    blt	.L_loop
.L_skip:
    ldr	r2, [sp, #12]
    lsl	r0, r2, #1
    movs	r1, #160
    lsl	r1, r1, #19
    add	r0, r0, r1
    ldr	r1, [sp, #4]
    add	r1, #8
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #1
    bl	LoadDataInWordChuncks
    movs	r5, #0
    mov	r7, r8
    ldrh	r7, [r7, #0]
    cmp	r5, r7
    bcs	.L_skip_4
    movs	r0, #255
    lsl	r0, r0, #8
    mov	ip, r0
    ldr	r7, =0x00000FFF
.L_loop_2:
    ldrh	r0, [r6, #0]
    add	r6, #2
    ldrh	r4, [r6, #0]
    add	r6, #2
    movs	r3, #63
    and	r3, r0
    mov	r1, ip
    and	r0, r1
    ldr	r2, [sp, #8]
    lsr	r1, r0, #3
    add	r0, r3, #0
    orr	r0, r1
    cmp	r3, #31
    bls	.L_skip_5
    movs	r0, #128
    lsl	r0, r0, #4
    add	r2, r2, r0
    add	r0, r3, #0
    sub	r0, #32
    orr	r1, r0
    lsl	r0, r1, #16
    lsr	r0, r0, #16
.L_skip_5:
    ldr	r1, [sp, #0]
    add	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #15
    add	r0, r0, r2
    and	r4, r7
    mov	r2, sl
    lsr	r1, r2, #1
    add	r1, r4, r1
    strh	r1, [r0, #0]
    add	r0, r5, #1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    mov	r0, r8
    ldrh	r0, [r0, #0]
    cmp	r5, r0
    bcc	.L_loop_2
.L_skip_4:
    mov	r1, r9
    ldrh	r0, [r1, #0]
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
