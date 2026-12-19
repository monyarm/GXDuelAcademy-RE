.file "_F_080D2964.S"
.thumb
F_080D2964:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	ip, r0
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    lsl	r2, r2, #16
    lsr	r7, r2, #16
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    ldr	r6, =CardListData
    ldr	r0, =CardListHalf_unk_70BE_0
    add	r2, r6, r0
    ldrh	r0, [r2, #0]
    add	r1, r0, #1
    strh	r1, [r2, #0]
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r4, r0, r6
    ldr	r1, =0x000007FF
    add	r0, r1, #0
    add	r1, r7, #0
    and	r1, r0
    ldr	r0, =0xFFFFF800
    ldrh	r2, [r4, #0]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #0]
    cmp	r5, #0
    beq	.L_skip
    add	r2, r3, #0
    add	r2, #128
    movs	r0, #255
    and	r2, r0
    lsl	r2, r2, #11
    ldr	r0, [r4, #0]
    ldr	r1, =0xFFF807FF
    and	r0, r1
    orr	r0, r2
    str	r0, [r4, #0]
    sub	r1, r5, #1
    movs	r0, #3
    and	r1, r0
    lsl	r1, r1, #3
    movs	r0, #25
    neg	r0, r0
    ldrb	r2, [r4, #2]
    and	r0, r2
    orr	r0, r1
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r1, #255
    and	r1, r3
    lsl	r1, r1, #11
    ldr	r0, [r4, #0]
    ldr	r2, =0xFFF807FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
    movs	r0, #25
    neg	r0, r0
    ldrb	r1, [r4, #2]
    and	r0, r1
.L_skip_2:
    strb	r0, [r4, #2]
    mov	r2, ip
    lsl	r1, r2, #5
    movs	r0, #31
    ldrh	r2, [r4, #2]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #2]
    ldr	r0, =CardListHalf_unk_70BE_0
    add	r4, r6, r0
    ldrh	r2, [r4, #0]
    sub	r2, #1
    add	r0, r6, #0
    add	r1, r7, #0
    bl	F_080AA648
    ldrh	r0, [r4, #0]
    sub	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
