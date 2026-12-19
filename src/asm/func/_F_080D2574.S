.file "_F_080D2574.S"
.thumb
F_080D2574:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    mov	r7, sp
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r1, [r7, #0]
    mov	r1, sp
    add	r0, r1, #0
    str	r0, [r7, #8]
    ldr	r1, =shop_pack_dorothy_s_gift_dir + 0x28
    mov	r2, r9
    lsl	r0, r2, #4
    add	r0, r0, r1
    ldrh	r0, [r0, #4]
    mov	r8, r0
    movs	r4, #0
    ldr	r3, [r7, #0]
    cmp	r4, r3
    bge	.L_skip
.L_loop_2:
    mov	r1, sp
    add	r0, r1, #0
    str	r0, [r7, #4]
    mov	r2, r8
    lsl	r0, r2, #1
    add	r0, #3
    lsr	r0, r0, #2
    lsl	r0, r0, #2
    mov	r3, sp
    sub	r3, r3, r0
    mov	sp, r3
    mov	r0, r9
    mov	r1, sp
    bl	F_080BD89C
    add	r4, #1
    mov	sl, r4
    mov	r0, r8
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r1, =UnkRam_0203B630
    ldr	r2, =UnkRam_0203CD64 - UnkRam_0203B630
    add	r6, r1, r2
    movs	r0, #63
    mov	r5, r9
    and	r5, r0
    mov	ip, sp
    mov	r4, r8
.L_loop:
    ldrh	r3, [r6, #0]
    lsl	r1, r3, #2
    ldr	r0, =UnkRam_0203B630
    add	r1, r1, r0
    movs	r0, #64
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    orr	r0, r5
    strb	r0, [r1, #0]
    ldrh	r3, [r6, #0]
    lsl	r2, r3, #2
    ldr	r0, =UnkRam_0203B630
    add	r2, r2, r0
    movs	r1, #224
    lsl	r1, r1, #8
    mov	r3, ip
    ldrh	r3, [r3, #0]
    and	r1, r3
    lsr	r1, r1, #7
    ldr	r3, =0xFFFFFE3F
    add	r0, r3, #0
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    ldrh	r3, [r6, #0]
    add	r0, r3, #1
    strh	r0, [r6, #0]
    lsl	r3, r3, #16
    lsr	r3, r3, #14
    ldr	r0, =UnkRam_0203B630
    add	r3, r3, r0
    ldr	r1, =0x00001FFF
    mov	r2, ip
    ldrh	r2, [r2, #0]
    and	r1, r2
    lsl	r1, r1, #9
    ldr	r0, [r3, #0]
    ldr	r2, =0xFFC001FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    movs	r3, #2
    add	ip, r3
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop
.L_skip_2:
    ldr	r0, [r7, #4]
    mov	sp, r0
    mov	r4, sl
    ldr	r1, [r7, #0]
    cmp	r4, r1
    blt	.L_loop_2
.L_skip:
    ldr	r2, [r7, #8]
    mov	sp, r2
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
