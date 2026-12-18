.file "_F_080E17E0.S"
.thumb
F_080E17E0:
    push	{r4, r5, lr}
    ldr	r1, =SysState
    mov	ip, r1
    movs	r1, #242
    lsl	r1, r1, #1
    add	r1, ip
    movs	r2, #0
    str	r2, [r1, #0]
    movs	r1, #244
    lsl	r1, r1, #1
    add	r1, ip
    str	r2, [r1, #0]
    movs	r2, #248
    lsl	r2, r2, #1
    add	r2, ip
    ldr	r1, [r2, #0]
    ldr	r4, =0xFFC03FFF
    and	r1, r4
    str	r1, [r2, #0]
    movs	r3, #138
    lsl	r3, r3, #2
    add	r3, ip
    ldr	r1, [r3, #0]
    ldr	r2, =0xFFFC03FF
    and	r1, r2
    str	r1, [r3, #0]
    ldr	r2, =0x0000022A
    add	r2, ip
    ldr	r1, =0xFFFFFC03
    ldrh	r3, [r2, #0]
    and	r1, r3
    strh	r1, [r2, #0]
    movs	r2, #249
    lsl	r2, r2, #1
    add	r2, ip
    ldr	r3, =0xFFFFC03F
    add	r1, r3, #0
    ldrh	r5, [r2, #0]
    and	r1, r5
    strh	r1, [r2, #0]
    ldr	r2, =0x000001F3
    add	r2, ip
    movs	r1, #63
    ldrb	r5, [r2, #0]
    and	r1, r5
    strb	r1, [r2, #0]
    movs	r2, #250
    lsl	r2, r2, #1
    add	r2, ip
    movs	r1, #64
    neg	r1, r1
    ldrb	r5, [r2, #0]
    and	r1, r5
    strb	r1, [r2, #0]
    ldrh	r1, [r2, #0]
    and	r3, r1
    strh	r3, [r2, #0]
    ldr	r1, [r2, #0]
    and	r1, r4
    str	r1, [r2, #0]
    movs	r1, #240
    lsl	r1, r1, #1
    add	r1, ip
    str	r0, [r1, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
