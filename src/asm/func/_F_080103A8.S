.file "_F_080103A8.S"
.thumb
F_080103A8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r2, =BaseMemoryAddr
    ldrb	r1, [r2, #1]
    lsl	r0, r1, #26
    lsr	r6, r0, #27
    ldr	r1, =PlayerDuelData
    movs	r0, #128
    neg	r0, r0
    ldrb	r3, [r1, #27]
    and	r0, r3
    strb	r0, [r1, #27]
    lsl	r0, r6, #3
    add	r0, r0, r6
    lsl	r0, r0, #2
    add	r1, r0, r2
    ldr	r3, =0x00004B08
    add	r0, r1, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    movs	r5, #0
    cmp	r0, #0
    beq	.L_skip
    mov	r8, r2
    movs	r0, #198
    add	r4, r6, #0
    mul	r4, r0
    add	r7, r1, r3
.L_loop:
    ldr	r0, =UnkRam_02003858 - BaseMemoryAddr
    add	r0, r8
    add	r0, r4, r0
    ldrh	r1, [r0, #0]
    movs	r0, #0
    bl	F_0800F9DC
    add	r4, #2
    add	r5, #1
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #25
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop
.L_skip:
    movs	r5, #0
    ldr	r2, =BaseMemoryAddr
    lsl	r0, r6, #3
    add	r0, r0, r6
    lsl	r0, r0, #2
    add	r1, r0, r2
    ldr	r3, =0x00004B08
    add	r0, r1, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #25
    cmp	r5, r0
    bge	.L_return
    add	r7, r2, #0
    movs	r0, #198
    add	r4, r6, #0
    mul	r4, r0
    add	r6, r1, r3
.L_loop_2:
    ldr	r1, =0x000044B8
    add	r0, r7, r1
    add	r0, r4, r0
    ldrh	r1, [r0, #0]
    movs	r0, #0
    bl	F_0800F9DC
    add	r4, #2
    add	r5, #1
    ldr	r0, [r6, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop_2
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
