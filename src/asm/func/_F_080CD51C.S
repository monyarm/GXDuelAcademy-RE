.file "_F_080CD51C.S"
.thumb
F_080CD51C:
    push	{r4, r5, lr}
    sub	sp, #8
    add	r0, #64
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r5, =0xFFFF0000
    ldr	r4, [sp, #0]
    and	r4, r5
    orr	r4, r0
    movs	r5, #3
    and	r1, r5
    lsl	r1, r1, #16
    ldr	r0, =0xFFFCFFFF
    and	r4, r0
    orr	r4, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #31
    and	r2, r1
    lsl	r2, r2, #18
    ldr	r0, =0xFF83FFFF
    and	r4, r0
    orr	r4, r2
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    and	r3, r1
    lsl	r3, r3, #23
    ldr	r0, =0xF07FFFFF
    and	r4, r0
    orr	r4, r3
    ldr	r0, =0x8FFFFFFF
    and	r4, r0
    movs	r0, #128
    lsl	r0, r0, #21
    orr	r4, r0
    str	r4, [sp, #0]
    sub	r1, #47
    ldr	r0, [sp, #4]
    and	r0, r1
    orr	r0, r5
    ldr	r1, =0x0001FFFF
    and	r0, r1
    ldr	r1, =0x03E20000
    orr	r0, r1
    ldr	r1, =0xFFFF000F
    and	r0, r1
    str	r0, [sp, #4]
    mov	r0, sp
    bl	F_080E63BC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	sp, #8
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
