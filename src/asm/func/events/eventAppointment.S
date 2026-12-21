.file "eventAppointment.S"
.thumb
@ Event opcode 30: stores the appointment record via F_080E63BC.
EventAppointment:
    push	{r4, r5, r6, lr}
    mov	r6, sl
    mov	r5, r9
    mov	r4, r8
    push	{r4, r5, r6}
    sub	sp, #8
    ldrh	r1, [r0, #0]
    mov	r9, r1
    ldrh	r3, [r0, #4]
    lsr	r3, r3, #12
    mov	r8, r3
    ldrh	r1, [r0, #6]
    lsl	r2, r1, #16
    lsr	r4, r2, #25
    movs	r3, #31
    mov	sl, r3
    lsr	r5, r2, #20
    movs	r3, #15
    mov	ip, r3
    mov	r6, ip
    and	r6, r1
    ldrh	r1, [r0, #2]
    add	r1, #64
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r3, =0xFFFF0000
    ldr	r0, [sp, #0]
    and	r0, r3
    orr	r0, r1
    lsr	r2, r2, #30
    lsl	r2, r2, #16
    ldr	r1, =0xFFFCFFFF
    and	r0, r1
    orr	r0, r2
    mov	r1, sl
    and	r4, r1
    lsl	r4, r4, #18
    ldr	r1, =0xFF83FFFF
    and	r0, r1
    orr	r0, r4
    mov	r3, sl
    and	r5, r3
    lsl	r5, r5, #23
    ldr	r1, =0xF07FFFFF
    and	r0, r1
    orr	r0, r5
    movs	r1, #7
    and	r1, r6
    lsl	r1, r1, #28
    ldr	r2, =0x8FFFFFFF
    and	r0, r2
    orr	r0, r1
    str	r0, [sp, #0]
    mov	r0, r8
    mov	r1, ip
    and	r0, r1
    mov	r8, r0
    movs	r1, #16
    neg	r1, r1
    ldr	r0, [sp, #4]
    and	r0, r1
    mov	r3, r8
    orr	r0, r3
    lsl	r6, r6, #4
    ldr	r1, =0xFFFF000F
    and	r0, r1
    orr	r0, r6
    sub	r1, #16
    and	r0, r1
    mov	r1, r9
    lsl	r1, r1, #17
    mov	r9, r1
    ldr	r1, =0x0001FFFF
    and	r0, r1
    mov	r3, r9
    orr	r0, r3
    str	r0, [sp, #4]
    mov	r0, sp
    bl	F_080E63BC
    movs	r0, #1
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
