.file "_F_080EE254.S"
.thumb
F_080EE254:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    movs	r0, #0
    mov	r8, r0
    ldr	r0, =SysState
    ldr	r1, =0x000001F3
    add	r6, r0, r1
    ldrb	r3, [r6, #0]
    lsr	r2, r3, #6
    add	r1, #1
    add	r4, r0, r1
    movs	r5, #63
    add	r1, r5, #0
    ldrb	r3, [r4, #0]
    and	r1, r3
    lsl	r1, r1, #2
    orr	r1, r2
    add	r7, r0, #0
    cmp	r1, #1
    beq	.L_skip
    cmp	r1, #1
    bgt	.L_skip_2
    cmp	r1, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r1, #2
    beq	.L_skip_5
    cmp	r1, #3
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_4
.L_skip_3:
    movs	r5, #0
    ldr	r0, =MapScreen
    ldrh	r4, [r0, #32]
    cmp	r8, r4
    bcs	.L_skip_8
    add	r4, r0, #0
.L_loop:
    ldrh	r0, [r4, #36]
    cmp	r5, r0
    beq	.L_skip_9
    add	r0, r5, #0
    bl	F_080ECC20
.L_skip_9:
    add	r5, #1
    ldrh	r1, [r4, #32]
    cmp	r5, r1
    bcc	.L_loop
.L_skip_8:
    ldr	r1, =SysState
    ldr	r2, =0x000001F3
    add	r6, r1, r2
    ldrb	r5, [r6, #0]
    lsr	r0, r5, #6
    movs	r3, #250
    lsl	r3, r3, #1
    add	r4, r1, r3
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
    lsr	r1, r1, #2
    and	r1, r3
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r3, #0
    movs	r5, #0
    ldr	r0, =MapScreen
    add	r2, r0, #0
    ldrh	r4, [r2, #32]
    cmp	r8, r4
    bcs	.L_skip_11
    ldrh	r0, [r2, #36]
    cmp	r8, r0
    beq	.L_skip_12
    ldr	r0, =UnkRam_03001860
    movs	r1, #26
    ldrsh	r0, [r0, r1]
    cmp	r0, #0
    ble	.L_skip_12
    b	.L_skip_4
.L_skip_12:
    add	r5, #1
    ldrh	r4, [r2, #32]
    cmp	r5, r4
    bcs	.L_skip_11
    ldrh	r0, [r2, #36]
    cmp	r5, r0
    beq	.L_skip_12
    ldr	r0, =UnkRam_03001860
    lsl	r1, r5, #3
    sub	r1, r1, r5
    lsl	r1, r1, #2
    add	r1, r1, r0
    movs	r4, #26
    ldrsh	r0, [r1, r4]
    cmp	r0, #0
    ble	.L_skip_12
    movs	r3, #1
.L_skip_11:
    cmp	r3, #0
    beq	.L_skip_13
    b	.L_skip_4
.L_skip_13:
    ldr	r0, =0x000001F3
    add	r6, r7, r0
    ldrb	r5, [r6, #0]
    lsr	r0, r5, #6
    movs	r1, #250
    lsl	r1, r1, #1
    add	r4, r7, r1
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
    lsr	r1, r1, #2
    and	r1, r3
    b	.L_skip_10
    .ltorg
.L_skip_5:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #1
    beq	.L_skip_14
    b	.L_skip_4
.L_skip_14:
    ldrb	r3, [r6, #0]
    lsr	r0, r3, #6
    add	r1, r5, #0
    ldrb	r2, [r4, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    movs	r2, #3
    and	r2, r1
    lsl	r2, r2, #6
    add	r0, r5, #0
    and	r0, r3
    orr	r0, r2
    strb	r0, [r6, #0]
    lsr	r1, r1, #2
    and	r1, r5
.L_skip_10:
    movs	r0, #64
    neg	r0, r0
    ldrb	r3, [r4, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r4, #0]
    b	.L_skip_4
    .ltorg
.L_skip_7:
    ldr	r1, =BaseMemoryAddr
    ldr	r4, =0x0000384C
    add	r0, r1, r4
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #20
    lsr	r0, r4, #18
    add	r0, r0, r1
    ldr	r1, =0x00004E9E
    add	r0, r0, r1
    ldrh	r5, [r0, #0]
    movs	r0, #150
    lsl	r0, r0, #1
    cmp	r5, r0
    bne	.L_skip_15
    ldr	r2, =0x00000212
    add	r0, r7, r2
    strh	r5, [r0, #0]
    movs	r3, #249
    lsl	r3, r3, #1
    add	r2, r7, r3
    ldr	r0, =0xFFFFC03F
    ldrh	r4, [r2, #0]
    and	r0, r4
    sub	r3, #50
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    cmp	r5, #0
    bne	.L_skip_17
    lsr	r4, r4, #20
    bl	F_0809E29C
    cmp	r4, r0
    bne	.L_skip_17
    movs	r0, #2
    bl	F_080E6A4C
    movs	r0, #79
    bl	F_080E6A4C
    ldr	r0, =MapScreen
    ldr	r4, =MapScreen_unk_1538
    add	r0, r0, r4
    ldr	r1, =F_0809FD74+1
    str	r1, [r0, #0]
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    ldr	r0, =SysState
    ldr	r2, =SysState_unk_212
    add	r1, r0, r2
    movs	r7, #0
    strh	r5, [r1, #0]
    movs	r3, #133
    lsl	r3, r3, #2
    add	r0, r0, r3
    strh	r7, [r0, #0]
    ldr	r6, =MapScreen
    str	r7, [r6, #12]
    movs	r0, #2
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_19
    ldr	r4, =MapScreen_unk_1538
    add	r1, r6, r4
    ldr	r0, =F_0809FD74+1
    str	r0, [r1, #0]
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    ldr	r4, =BaseMemoryAddr
    ldr	r1, =WeekDay - BaseMemoryAddr
    add	r0, r4, r1
    ldr	r0, [r0, #0]
    ldr	r2, =UnkRam_0200384D - BaseMemoryAddr
    add	r1, r4, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #26
    lsr	r1, r1, #30
    bl	F_080E6670
    lsl	r0, r0, #3
    add	r1, r0, r4
    ldr	r3, =0x00004F0A
    add	r0, r1, r3
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #1
    cmp	r0, r5
    bne	.L_skip_20
    ldr	r4, =0x00004F07
    add	r1, r1, r4
    movs	r0, #128
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    bl	F_080E6EF8
.L_skip_20:
    ldr	r3, =MapScreen_unk_1538
    add	r0, r6, r3
    str	r7, [r0, #0]
.L_skip_18:
    movs	r5, #0
    ldr	r7, =SysState
    movs	r1, #0
    ldr	r4, =SysState_unk_216
    add	r0, r7, r4
.L_loop_2:
    strh	r1, [r0, #0]
    add	r0, #2
    add	r5, #1
    cmp	r5, #3
    bls	.L_loop_2
    movs	r0, #249
    lsl	r0, r0, #1
    add	r2, r7, r0
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r3, #160
    lsl	r3, r3, #2
.L_skip_16:
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r4, #1
    mov	r8, r4
.L_skip_4:
    bl	F_080EC48C
    mov	r0, r8
    cmp	r0, #0
    bne	.L_skip_21
    bl	F_080EC850
    bl	F_080ED030
.L_skip_21:
    mov	r0, r8
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
