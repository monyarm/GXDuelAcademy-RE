.file "_F_080B5CEC.S"
.thumb
F_080B5CEC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #36
    mov	r9, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r1, [sp, #28]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r2, [sp, #32]
    movs	r0, #1
    mov	sl, r0
    mov	r1, sp
    lsl	r3, r3, #21
    lsr	r3, r3, #21
    ldr	r0, =0xFFFFF800
    ldrh	r2, [r1, #0]
    and	r0, r2
    orr	r0, r3
    strh	r0, [r1, #0]
    ldr	r0, [sp, #0]
    ldr	r1, =0xFFF807FF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #4
    orr	r0, r1
    str	r0, [sp, #0]
    movs	r5, #0
    mov	r3, r9
    ldrb	r3, [r3, #2]
    lsr	r0, r3, #4
    cmp	r5, r0
    bge	.L_skip
.L_loop_2:
    lsl	r1, r5, #2
    mov	r0, r9
    add	r0, #4
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    movs	r4, #0
    add	r0, r5, #1
    mov	r8, r0
    cmp	r4, r5
    bgt	.L_skip_2
    movs	r7, #255
    ldr	r1, =0xFFF807FF
    mov	ip, r1
    mov	r3, sp
.L_loop:
    ldrh	r2, [r3, #0]
    lsl	r0, r2, #21
    lsr	r0, r0, #21
    cmp	r0, r6
    bne	.L_skip_3
    ldr	r2, [r3, #0]
    lsl	r1, r2, #13
    lsr	r1, r1, #24
    add	r1, #1
    and	r1, r7
    lsl	r1, r1, #11
    mov	r0, ip
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    b	.L_skip_2
    .ltorg
.L_skip_3:
    add	r3, #4
    add	r4, #1
    cmp	r4, r5
    ble	.L_loop
.L_skip_2:
    mov	r0, r8
    cmp	r4, r0
    bne	.L_skip_4
    lsl	r0, r0, #2
    mov	r3, sp
    add	r2, r3, r0
    ldr	r1, =0x000007FF
    add	r0, r1, #0
    add	r1, r6, #0
    and	r1, r0
    ldr	r3, =0xFFFFF800
    add	r0, r3, #0
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, [r2, #0]
    ldr	r0, =0xFFF807FF
    and	r1, r0
    movs	r0, #128
    lsl	r0, r0, #4
    orr	r1, r0
    str	r1, [r2, #0]
    mov	r0, sl
    add	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	sl, r0
.L_skip_4:
    mov	r5, r8
    mov	r1, r9
    ldrb	r1, [r1, #2]
    lsr	r0, r1, #4
    cmp	r5, r0
    blt	.L_loop_2
.L_skip:
    ldr	r0, [sp, #32]
    ldr	r1, [sp, #28]
    mov	r2, sl
    mov	r3, sp
    bl	CanMoveRelatedCards
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	sp, #36
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
