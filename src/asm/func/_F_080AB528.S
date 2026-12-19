.file "_F_080AB528.S"
.thumb
F_080AB528:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #4
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    lsl	r1, r1, #16
    lsr	r3, r1, #16
    ldr	r2, =CardListData
    ldr	r0, =CARD_LIST_HALF_SIZE
    add	r1, r6, #0
    mul	r1, r0
    add	r1, r1, r2
    sub	r0, #6
    add	r2, r1, r0
    movs	r0, #0
    strh	r0, [r2, #0]
    ldr	r2, =0x000070BC
    add	r1, r1, r2
    sub	r0, #16
    ldrb	r4, [r1, #0]
    and	r0, r4
    movs	r2, #3
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r5, #0
    ldr	r2, =BaseMemoryAddr
    lsl	r0, r3, #3
    add	r0, r0, r3
    lsl	r0, r0, #2
    add	r1, r0, r2
    ldr	r4, =0x00004B08
    add	r0, r1, r4
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #28
    cmp	r5, r0
    bge	.L_skip
    mov	r8, r2
    movs	r0, #198
    add	r4, r3, #0
    mul	r4, r0
    ldr	r0, =0x00004B08
    add	r7, r1, r0
.L_loop:
    ldr	r0, =UnkRam_02003E88 - BaseMemoryAddr
    add	r0, r8
    add	r0, r4, r0
    ldrh	r0, [r0, #0]
    str	r0, [sp, #0]
    movs	r0, #0
    movs	r1, #0
    movs	r2, #0
    add	r3, r6, #0
    bl	F_080AAD88
    add	r4, #2
    add	r5, #1
    ldrh	r1, [r7, #0]
    lsl	r0, r1, #21
    lsr	r0, r0, #28
    cmp	r5, r0
    blt	.L_loop
.L_skip:
    add	r0, r6, #0
    bl	F_080AAA5C
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
