.file "_F_08003B5C.S"
.thumb
F_08003B5C:
    push	{r4, r5, r6, lr}
    mov	r6, r8
    push	{r6}
    add	r4, r0, #0
    add	r5, r1, #0
    add	r6, r2, #0
    mov	r8, r3
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    lsl	r5, r5, #16
    lsr	r5, r5, #16
    bl	F_08002628
    ldr	r3, =UnkRam_0200A240
    ldr	r1, =0x00003FFF
    and	r1, r4
    lsl	r1, r1, #3
    ldr	r0, [r3, #0]
    ldr	r2, =0xFFFE0007
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    ldr	r0, =card_stats
    lsl	r4, r4, #2
    add	r4, r4, r0
    ldr	r1, [r4, #0]
    lsl	r1, r1, #14
    lsr	r1, r1, #23
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #1
    str	r0, [r3, #12]
    ldr	r1, [r4, #0]
    ldr	r0, =CardStats_def_MASK
    and	r1, r0
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #1
    str	r0, [r3, #16]
    strh	r5, [r3, #6]
    str	r6, [r3, #36]
    mov	r0, r8
    str	r0, [r3, #40]
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r3, #0]
    and	r0, r1
    strb	r0, [r3, #0]
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
