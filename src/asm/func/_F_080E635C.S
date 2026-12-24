.file "_F_080E635C.S"
.thumb
F_080E635C:
    push	{r4, lr}
    add	r1, r0, #0
    movs	r0, #127
    ldrb	r2, [r1, #3]
    and	r0, r2
    strb	r0, [r1, #3]
    ldr	r2, =SaveData
    ldr	r0, =SaveData_day_count
    add	r4, r2, r0
    ldr	r3, =0x00007FFF
    ldrh	r0, [r4, #0]
    and	r3, r0
    movs	r0, #190
    lsl	r0, r0, #1
    cmp	r3, r0
    bls	.L_skip
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    add	r0, r3, #1
    lsl	r0, r0, #3
    add	r0, r0, r2
    ldr	r2, =0x00004F04
    add	r0, r0, r2
    ldr	r2, [r1, #4]
    ldr	r1, [r1, #0]
    str	r1, [r0, #0]
    str	r2, [r0, #4]
    ldrh	r0, [r4, #0]
    add	r0, #1
    movs	r2, #128
    lsl	r2, r2, #8
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #0]
    bl	UpdateHeadChecksum
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
