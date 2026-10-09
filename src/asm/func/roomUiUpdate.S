.file "roomUiUpdate.S"
.thumb
RoomUiUpdate:
    push	{r4, lr}
    ldr	r0, =0x03001820
    movs	r1, #170
    lsl	r1, r1, #1
    add	r4, r0, r1
    movs	r0, #8
    ldrb	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =BaseMemoryAddr
    ldr	r2, =0x0000384C
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #20
    add	r2, #1
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #26
    lsr	r1, r1, #30
    bl	F_0809C854
.L_skip:
    movs	r0, #9
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #0
    bl	F_0809C9A8
    ldr	r1, =0x030030D0
    movs	r2, #210
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =0x0009001E
    movs	r1, #0
    bl	F_0809C9FC
.L_skip_2:
    bl	F_0809CD50
    bl	F_0809CBF4
    bl	F_0809CC60
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
    push	{lr}
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r2, #232
    lsl	r2, r2, #5
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #1
    bne	.L_skip_3
    ldr	r0, =0x03001820
    movs	r2, #162
    lsl	r2, r2, #1
    add	r1, r0, r2
    ldr	r0, =0x0000FFFF
    ldrh	r2, [r1, #0]
    cmp	r2, r0
    beq	.L_skip_4
    ldrh	r0, [r1, #0]
    bl	F_080E6DAC
.L_skip_4:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, lr}
    movs	r6, #0
    ldr	r5, =0x03001820
    b	.L_skip_5
    .ltorg
.L_loop_3:
    movs	r1, #170
    lsl	r1, r1, #1
    add	r0, r5, r1
    movs	r1, #3
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #127
    and	r1, r2
    strb	r1, [r0, #0]
    cmp	r6, #0
    bne	.L_skip_6
    movs	r1, #0
    movs	r2, #0
    add	r0, r5, #0
    add	r0, #20
.L_loop:
    strh	r2, [r0, #0]
    add	r0, #2
    add	r1, #1
    cmp	r1, #7
    bls	.L_loop
.L_skip_6:
    movs	r0, #170
    lsl	r0, r0, #1
    add	r2, r5, r0
    ldrb	r1, [r2, #0]
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    movs	r0, #5
    neg	r0, r0
    and	r0, r1
    strb	r0, [r2, #0]
    b	.L_skip_8
.L_skip_7:
    ldrb	r4, [r4, #1]
    lsr	r1, r4, #4
    lsl	r1, r1, #1
    ldr	r0, [r5, #12]
    add	r0, r0, r1
    str	r0, [r5, #12]
.L_skip_8:
    cmp	r3, #1
    bne	.L_skip_9
    cmp	r6, #0
    bne	.L_skip_9
.L_skip_5:
    ldr	r4, [r5, #12]
    ldr	r2, [r4, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #20
    movs	r3, #128
    lsl	r3, r3, #4
    b	.L_skip_10
.L_loop_2:
    lsl	r0, r2, #16
    lsr	r0, r0, #28
    lsl	r0, r0, #1
    ldr	r1, [r5, #12]
    add	r1, r1, r0
    str	r1, [r5, #12]
    add	r4, r1, #0
    ldr	r2, [r4, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #20
.L_skip_10:
    add	r0, r3, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop_2
    ldr	r0, [r4, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #20
    add	r1, r4, #2
    bl	F_0809E280
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    ldr	r0, =0x00000FFF
    ldrh	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_11
    movs	r6, #1
.L_skip_11:
    ldr	r0, =0x03001820
    ldr	r1, [r0, #0]
    add	r5, r0, #0
    cmp	r1, #0
    beq	.L_skip_12
    movs	r6, #1
.L_skip_12:
    cmp	r3, #0
    bne	.L_loop_3
.L_skip_9:
    add	r0, r6, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    push	{r4, lr}
    movs	r2, #0
    ldr	r3, =0x03001820
    movs	r0, #170
    lsl	r0, r0, #1
    add	r4, r3, r0
    ldrb	r1, [r4, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_13
    strh	r2, [r3, #16]
    movs	r0, #1
    orr	r0, r1
    strb	r0, [r4, #0]
.L_skip_13:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    add	r0, r2, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
    push	{r4, lr}
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    movs	r4, #0
.L_loop_4:
    add	r0, r4, #0
    bl	F_080BD6C8
    add	r4, #1
    cmp	r4, #2
    bls	.L_loop_4
    bl	F_0809C030
    bl	F_080A1814
    bl	F_080A80C0
    ldr	r4, =0x03000040
    movs	r1, #242
    lsl	r1, r1, #1
    add	r0, r4, r1
    movs	r1, #0
    str	r1, [r0, #0]
    ldr	r0, =0x03001820
    ldr	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_14
    ldr	r2, =0x00000222
    add	r1, r4, r2
    movs	r0, #6
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_15
    bl	F_080E67A4
    ldr	r2, =0x0000021E
    add	r1, r4, r2
    strh	r0, [r1, #0]
.L_skip_15:
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x0000384C
    add	r0, r0, r1
    ldr	r1, =0xFFFFF000
    ldrh	r2, [r0, #0]
    and	r1, r2
    strh	r1, [r0, #0]
    ldr	r0, =F_080CCEAC+1
.L_skip_14:
    bl	F_080E17E0
    movs	r0, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
