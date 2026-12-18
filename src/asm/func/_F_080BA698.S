.file "_F_080BA698.S"
.thumb
F_080BA698:
    push	{r4, r5, r6, lr}
    mov	r6, r8
    push	{r6}
    mov	r8, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r4, =UnkRam_02028250
    ldrh	r5, [r4, #2]
    lsl	r2, r5, #19
    lsr	r2, r2, #20
    ldr	r1, =0x00000F7F
    and	r1, r2
    movs	r2, #128
    orr	r1, r2
    lsl	r1, r1, #1
    ldr	r6, =0xFFFFE001
    add	r3, r6, #0
    and	r3, r5
    orr	r3, r1
    lsr	r1, r1, #1
    movs	r2, #248
    lsl	r2, r2, #4
    and	r2, r1
    movs	r1, #127
    and	r1, r0
    orr	r2, r1
    lsl	r2, r2, #1
    and	r3, r6
    orr	r3, r2
    strh	r3, [r4, #2]
    movs	r1, #0
    bl	F_080BA5FC
    bl	F_080BA36C
    bl	F_080BA538
    movs	r0, #0
    strb	r0, [r4, #16]
    movs	r0, #1
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
    mov	r0, r8
    str	r0, [r4, #12]
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
