.file "_F_080C6A18.S"
.thumb
F_080C6A18:
    push	{r4, r5, lr}
    ldr	r0, =0x00240020
    ldr	r2, =0x0000E34E
    movs	r1, #64
    bl	AddOamEntry
    ldr	r4, =PdaScreen
    ldrh	r0, [r4, #6]
    movs	r1, #88
    movs	r2, #36
    movs	r3, #0
    bl	F_080C6950
    ldr	r0, =0x00320020
    ldr	r2, =0x0000E350
    movs	r1, #64
    bl	AddOamEntry
    ldrh	r0, [r4, #8]
    movs	r1, #88
    movs	r2, #50
    movs	r3, #0
    bl	F_080C6950
    ldr	r0, =0x00400020
    ldr	r2, =0x0000E352
    movs	r1, #64
    bl	AddOamEntry
    ldrh	r0, [r4, #10]
    movs	r1, #88
    movs	r2, #64
    movs	r3, #0
    bl	F_080C6950
    movs	r5, #90
    ldr	r0, =0x000003E7
    ldrh	r1, [r4, #12]
    cmp	r1, r0
    bls	.L_skip
    movs	r0, #100
    movs	r1, #72
    movs	r2, #90
    movs	r3, #0
    bl	F_080C6950
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldrh	r0, [r4, #12]
    movs	r1, #72
    movs	r2, #90
    movs	r3, #1
    bl	F_080C6950
.L_skip_2:
    lsl	r0, r5, #16
    movs	r1, #72
    orr	r0, r1
    ldr	r2, =0x0000E354
    movs	r1, #64
    bl	AddOamEntry
    add	r5, #26
    ldr	r1, =PdaScreen
    ldr	r0, =0x000003E7
    ldrh	r2, [r1, #14]
    cmp	r2, r0
    bls	.L_skip_3
    lsl	r4, r5, #16
    lsr	r2, r4, #16
    movs	r0, #100
    movs	r1, #72
    movs	r3, #0
    bl	F_080C6950
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldrh	r0, [r1, #14]
    lsl	r4, r5, #16
    lsr	r2, r4, #16
    movs	r1, #72
    movs	r3, #1
    bl	F_080C6950
.L_skip_4:
    movs	r0, #72
    orr	r0, r4
    ldr	r2, =0x0000E354
    movs	r1, #64
    bl	AddOamEntry
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
