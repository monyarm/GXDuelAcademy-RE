.file "_F_0809E780.S"
.thumb
    push	{r4, lr}
    ldr	r1, =BaseMemoryAddr
    ldr	r2, =0x0000384C
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #20
    ldr	r3, =0x0000384D
    add	r1, r1, r3
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #26
    lsr	r1, r1, #30
    bl	F_0809C854
    ldr	r4, =0x03001820
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r4, r0
    movs	r0, #9
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #0
    bl	F_0809C9A8
    ldr	r1, =0x030030D0
    movs	r3, #210
    lsl	r3, r3, #1
    add	r1, r1, r3
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =0x0009001E
    movs	r1, #0
    bl	F_0809C9FC
.L_skip:
    bl	F_0809CD50
    bl	F_0809CBF4
    bl	F_0809CC60
    movs	r0, #30
    strh	r0, [r4, #18]
    ldr	r1, =0x03000040
    ldr	r2, =0x00000222
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #30
    cmp	r0, #2
    beq	.L_skip_2
    cmp	r0, #3
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    movs	r3, #249
    lsl	r3, r3, #1
    add	r2, r1, r3
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r3, #208
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_3:
    ldr	r0, =0x03000040
    movs	r1, #249
    lsl	r1, r1, #1
    add	r2, r0, r1
    ldr	r0, =0xFFFFC03F
    ldrh	r3, [r2, #0]
    and	r0, r3
    movs	r3, #224
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_4:
    movs	r0, #178
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_5
    movs	r0, #178
    bl	F_080E6A78
    ldr	r0, =0x03000040
    movs	r1, #249
    lsl	r1, r1, #1
    add	r2, r0, r1
    ldr	r0, =0xFFFFC03F
    ldrh	r3, [r2, #0]
    and	r0, r3
    movs	r3, #224
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_5:
    ldr	r2, =0x03001820
    movs	r0, #162
    lsl	r0, r0, #1
    add	r1, r2, r0
    ldr	r0, =0x0000FFFF
    strh	r0, [r1, #0]
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00003844
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    add	r4, r2, #0
    cmp	r0, #7
    bls	.L_skip_6
    ldr	r0, =0x03000040
    movs	r2, #249
    lsl	r2, r2, #1
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #18
    lsr	r0, r0, #24
    cmp	r0, #1
    bne	.L_skip_6
    movs	r3, #166
    lsl	r3, r3, #1
    add	r0, r4, r3
    bl	F_080CDB68
    movs	r2, #165
    lsl	r2, r2, #1
    add	r1, r4, r2
    b	.L_skip_7
    .ltorg
.L_skip_6:
    movs	r3, #165
    lsl	r3, r3, #1
    add	r1, r4, r3
    movs	r0, #0
.L_skip_7:
    strh	r0, [r1, #0]
    ldr	r0, =0x03000040
    ldr	r1, =0x00000222
    add	r0, r0, r1
    movs	r1, #7
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #2
    orr	r1, r2
    strb	r1, [r0, #0]
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
