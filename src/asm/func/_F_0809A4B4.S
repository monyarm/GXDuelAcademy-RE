.file "_F_0809A4B4.S"
.thumb
F_0809A4B4:
    push	{r4, lr}
    ldr	r4, =DuelFieldState
    add	r0, r4, #0
    movs	r1, #152
    bl	FastClearMemory
    movs	r0, #255
    strb	r0, [r4, #20]
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #1]
    lsr	r1, r0, #6
    lsl	r1, r1, #1
    movs	r0, #7
    neg	r0, r0
    ldrb	r2, [r4, #3]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #3]
    add	r1, r4, #0
    add	r1, #40
    movs	r0, #2
    strb	r0, [r1, #0]
    add	r4, #41
    movs	r0, #1
    strb	r0, [r4, #0]
    bl	F_0809A1E0
    ldr	r4, =UnkRam_02019EE0
    ldr	r1, [r4, #4]
    movs	r0, #0
    bl	F_08099BD0
    ldr	r1, [r4, #8]
    movs	r0, #1
    bl	F_08099BD0
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
