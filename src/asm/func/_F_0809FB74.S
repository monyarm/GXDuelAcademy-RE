.file "_F_0809FB74.S"
.thumb
F_0809FB74:
    push	{r4, r5, lr}
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    movs	r4, #0
.L_loop:
    add	r0, r4, #0
    bl	F_080BD6C8
    add	r4, #1
    cmp	r4, #2
    bls	.L_loop
    bl	F_0809C030
    bl	F_080A1814
    bl	F_080A80C0
    ldr	r4, =SysState
    movs	r0, #242
    lsl	r0, r0, #1
    add	r1, r4, r0
    movs	r0, #0
    str	r0, [r1, #0]
    ldr	r5, =BaseMemoryAddr
    ldr	r1, =WeekDay - BaseMemoryAddr
    add	r0, r5, r1
    ldr	r0, [r0, #0]
    movs	r1, #7
    bl	__umodsi3
    cmp	r0, #1
    bne	.L_skip_11
    bl	F_080BDA90
    bl	F_080E67A4
    ldr	r2, =SysState_unk_21E
    add	r1, r4, r2
    strh	r0, [r1, #0]
.L_skip_11:
    movs	r0, #2
    bl	F_080E6A78
    movs	r0, #79
    bl	F_080E6A78
    movs	r0, #21
    bl	F_080E6A78
    movs	r4, #0
    movs	r2, #3
    neg	r2, r2
    add	r3, r5, #0
    ldr	r5, =0x00004E9C
    add	r1, r3, r5
.L_loop_2:
    add	r0, r2, #0
    ldrb	r5, [r1, #0]
    and	r0, r5
    strb	r0, [r1, #0]
    add	r1, #4
    add	r4, #1
    cmp	r4, #25
    bls	.L_loop_2
    ldr	r1, =SysState
    ldr	r0, =SysState_unk_222_0
    add	r1, r1, r0
    movs	r0, #7
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r5, =0x0000384C
    add	r1, r3, r5
    ldr	r0, =0xFFFFF000
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r0, =F_080CCEAC+1
    bl	F_080E17E0
    movs	r0, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
