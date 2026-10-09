.file "_F_0809F594.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    ldr	r2, =0x03000040
    ldr	r0, =0x000001F3
    add	r7, r2, r0
    ldrb	r3, [r7, #0]
    lsr	r1, r3, #6
    add	r0, #1
    add	r5, r2, r0
    movs	r6, #63
    add	r0, r6, #0
    ldrb	r3, [r5, #0]
    and	r0, r3
    lsl	r4, r0, #2
    orr	r4, r1
    cmp	r4, #1
    beq	.L_skip
    cmp	r4, #1
    bgt	.L_skip_2
    cmp	r4, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r4, #2
    beq	.L_skip_5
    cmp	r4, #3
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #1
    bne	.L_skip_4
    movs	r0, #128
    lsl	r0, r0, #19
    strh	r4, [r0, #0]
    bl	F_080F163C
    ldr	r1, =0x03001820
    movs	r2, #162
    lsl	r2, r2, #1
    add	r1, r1, r2
    strh	r0, [r1, #0]
    movs	r0, #0
    bl	RoomCleanupForMenu
    b	.L_skip_7
    .ltorg
.L_skip:
    bl	F_080C8AB4
    b	.L_skip_8
.L_skip_5:
    bl	F_080C943C
.L_skip_8:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_4
.L_skip_7:
    ldrb	r3, [r7, #0]
    lsr	r0, r3, #6
    add	r1, r6, #0
    ldrb	r2, [r5, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    movs	r2, #3
    and	r2, r1
    lsl	r2, r2, #6
    add	r0, r6, #0
    and	r0, r3
    orr	r0, r2
    strb	r0, [r7, #0]
    lsr	r1, r1, #2
    and	r1, r6
    movs	r0, #64
    neg	r0, r0
    ldrb	r3, [r5, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r5, #0]
    b	.L_skip_4
.L_skip_6:
    movs	r0, #249
    lsl	r0, r0, #1
    add	r2, r2, r0
    ldr	r1, =0xFFFFC03F
    add	r0, r1, #0
    ldrh	r3, [r2, #0]
    and	r0, r3
    strh	r0, [r2, #0]
    add	r0, r6, #0
    ldrb	r2, [r7, #0]
    and	r0, r2
    strb	r0, [r7, #0]
    movs	r0, #64
    neg	r0, r0
    ldrb	r3, [r5, #0]
    and	r0, r3
    strb	r0, [r5, #0]
    ldrh	r0, [r5, #0]
    and	r1, r0
    strh	r1, [r5, #0]
    ldr	r0, [r5, #0]
    ldr	r1, =0xFFC03FFF
    and	r0, r1
    str	r0, [r5, #0]
.L_skip_4:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    .hword 0xB5F0
    movs	r7, #0
    ldr	r2, =0x03000040
    ldr	r0, =0x000001F3
    add	r0, r0, r2
    mov	ip, r0
    ldrb	r5, [r0, #0]
    lsr	r1, r5, #6
    movs	r3, #250
    lsl	r3, r3, #1
    add	r4, r2, r3
    movs	r3, #63
    add	r0, r3, #0
    ldrb	r6, [r4, #0]
    and	r0, r6
    lsl	r0, r0, #2
    orr	r0, r1
    cmp	r0, #4
    bls	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #1
    beq	.L_skip_11
    b	.L_skip_12
.L_skip_11:
    ldr	r1, =0x03000040
    ldr	r0, =0x000001F3
    add	r0, r0, r1
    mov	ip, r0
    ldrb	r5, [r0, #0]
    lsr	r0, r5, #6
    movs	r2, #250
    lsl	r2, r2, #1
    add	r4, r1, r2
    movs	r3, #63
    add	r1, r3, #0
    ldrb	r6, [r4, #0]
    and	r1, r6
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    movs	r2, #3
    and	r2, r1
    lsl	r2, r2, #6
    add	r0, r3, #0
    and	r0, r5
    orr	r0, r2
    mov	r2, ip
    strb	r0, [r2, #0]
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    bl	F_080F0F6C
    cmp	r0, #0
    bne	.L_skip_14
    b	.L_skip_12
.L_skip_14:
    bl	F_080E6DF4
    ldr	r1, =0x03000040
    ldr	r6, =0x000001F3
    add	r6, r6, r1
    mov	ip, r6
    ldrb	r5, [r6, #0]
    lsr	r0, r5, #6
    movs	r2, #250
    lsl	r2, r2, #1
    add	r4, r1, r2
    movs	r3, #63
    add	r1, r3, #0
    ldrb	r6, [r4, #0]
    and	r1, r6
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    movs	r2, #3
    and	r2, r1
    lsl	r2, r2, #6
    add	r0, r3, #0
    and	r0, r5
    orr	r0, r2
    mov	r2, ip
    strb	r0, [r2, #0]
    b	.L_skip_13
    .ltorg
.L_case_3:
    bl	F_080CE650
    add	r4, r0, #0
    cmp	r4, #0
    bne	.L_skip_15
    b	.L_skip_16
.L_skip_15:
    ldr	r1, =BaseMemoryAddr
    ldr	r6, =0x0000384C
    add	r0, r1, r6
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #20
    ldr	r2, =0x0000384D
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #26
    lsr	r1, r1, #30
    bl	F_0809C854
    ldr	r6, =0x03001820
    movs	r3, #170
    lsl	r3, r3, #1
    add	r1, r6, r3
    movs	r0, #9
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    bl	F_0809CC60
    movs	r5, #248
    lsl	r5, r5, #1
    cmp	r4, r5
    beq	.L_skip_17
    ldr	r0, =0x03000040
    ldr	r3, =0x00000212
    add	r0, r0, r3
    strh	r4, [r0, #0]
.L_skip_17:
    add	r0, r4, #0
    bl	F_080CE694
    cmp	r0, #1
    bne	.L_skip_18
    cmp	r4, r5
    bne	.L_skip_19
    movs	r0, #178
    bl	F_080E6A4C
    ldr	r1, =0x03000040
    ldr	r6, =0x00000222
    add	r1, r1, r6
    movs	r0, #6
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_20
    .ltorg
.L_skip_19:
    ldr	r0, =0x03000040
    ldr	r3, =0x00000222
    add	r0, r0, r3
    movs	r1, #7
    neg	r1, r1
    ldrb	r6, [r0, #0]
    and	r1, r6
    movs	r2, #4
    orr	r1, r2
    strb	r1, [r0, #0]
.L_skip_20:
    ldr	r1, =0x03001820
    movs	r0, #60
    strh	r0, [r1, #18]
    ldr	r1, =0x03000040
    ldr	r0, =0x000001F3
    add	r0, r0, r1
    mov	ip, r0
    ldrb	r5, [r0, #0]
    lsr	r0, r5, #6
    movs	r2, #250
    lsl	r2, r2, #1
    add	r4, r1, r2
    movs	r3, #63
    add	r1, r3, #0
    ldrb	r6, [r4, #0]
    and	r1, r6
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    movs	r2, #3
    and	r2, r1
    lsl	r2, r2, #6
    add	r0, r3, #0
    and	r0, r5
    orr	r0, r2
    mov	r2, ip
    strb	r0, [r2, #0]
    b	.L_skip_13
    .ltorg
.L_skip_18:
    add	r0, r4, #0
    bl	F_0809FEE8
    str	r0, [r6, #12]
    ldr	r0, =0x03000040
    movs	r6, #249
    lsl	r6, r6, #1
    add	r2, r0, r6
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r3, #208
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    .hword 0x4806
    movs	r6, #249
    lsl	r6, r6, #1
    add	r2, r0, r6
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r3, #224
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_21
    .hword 0x0000
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_case_4:
    .hword 0x4912
    ldrh	r0, [r1, #18]
    sub	r0, #1
    strh	r0, [r1, #18]
    lsl	r0, r0, #16
    cmp	r0, #0
    bgt	.L_skip_12
    ldr	r6, =0x000001F3
    add	r6, r6, r2
    ldrb	r5, [r6, #0]
    lsr	r0, r5, #6
    movs	r1, #250
    lsl	r1, r1, #1
    add	r4, r2, r1
    movs	r3, #63
    add	r1, r3, #0
    ldrb	r2, [r4, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    movs	r2, #3
    and	r2, r1
    lsl	r2, r2, #6
    add	r0, r3, #0
    and	r0, r5
    orr	r0, r2
    strb	r0, [r6, #0]
.L_skip_13:
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #64
    neg	r0, r0
    ldrb	r3, [r4, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r4, #0]
    b	.L_skip_12
    .hword 0x0000
    add	r0, r4, r0
    lsl	r0, r0, #12
    .ltorg
.L_case_5:
    movs	r0, #8
    bl	F_080E2634
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r0, =0x03000040
    movs	r6, #249
    lsl	r6, r6, #1
    add	r2, r0, r6
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r3, #128
    lsl	r3, r3, #1
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_21
    .ltorg
.L_skip_10:
    .hword 0x1C42
    movs	r1, #3
    and	r1, r2
    lsl	r1, r1, #6
    add	r0, r3, #0
    and	r0, r5
    orr	r0, r1
    mov	r6, ip
    strb	r0, [r6, #0]
    lsr	r2, r2, #2
    and	r2, r3
    movs	r0, #64
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    orr	r0, r2
    strb	r0, [r4, #0]
.L_skip_21:
    movs	r7, #1
.L_skip_12:
    add	r0, r7, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
