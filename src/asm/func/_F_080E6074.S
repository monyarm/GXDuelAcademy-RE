.file "_F_080E6074.S"
.thumb
F_080E6074:
    push	{r4, r5, lr}
    add	r2, r0, #0
    cmp	r2, #1
    bcs	.L_skip
    movs	r2, #1
.L_skip:
    cmp	r2, #35
    bls	.L_skip_2
    movs	r2, #35
.L_skip_2:
    cmp	r1, #1
    beq	.L_skip_3
    cmp	r1, #1
    bcc	.L_skip_4
    cmp	r1, #2
    beq	.L_skip_5
    cmp	r1, #3
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_return
.L_skip_4:
    ldr	r0, =BaseMemoryAddr
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r3, =0x00004CF6
    add	r2, r1, r3
    ldrh	r3, [r2, #0]
    add	r3, #1
    strh	r3, [r2, #0]
    add	r4, r1, #0
    lsl	r1, r3, #16
    add	r5, r0, #0
    cmp	r1, #0
    beq	.L_skip_8
    ldr	r0, =0x0000270E
    cmp	r3, r0
    bgt	.L_skip_9
.L_skip_8:
    add	r2, r3, #0
    b	.L_skip_10
    .ltorg
.L_skip_9:
    ldr	r0, =0x0000270F
    add	r2, r0, #0
.L_skip_10:
    ldr	r0, =0x00004CF6
    add	r1, r4, r0
    strh	r2, [r1, #0]
    add	r2, r5, r0
    ldrh	r1, [r2, #0]
    add	r1, #1
    strh	r1, [r2, #0]
    add	r3, r5, #0
    lsl	r0, r1, #16
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r0, =0x0000C34E
    cmp	r1, r0
    ble	.L_skip_11
    ldr	r2, =0x0000C34F
    add	r1, r2, #0
.L_skip_11:
    ldr	r2, =0x00004CF6
    b	.L_skip_12
    .ltorg
.L_skip_3:
    ldr	r0, =BaseMemoryAddr
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r3, =0x00004CF0
    add	r2, r1, r3
    ldrh	r3, [r2, #0]
    add	r3, #1
    strh	r3, [r2, #0]
    add	r4, r1, #0
    lsl	r1, r3, #16
    add	r5, r0, #0
    cmp	r1, #0
    beq	.L_skip_13
    ldr	r0, =0x0000270E
    cmp	r3, r0
    bgt	.L_skip_14
.L_skip_13:
    add	r2, r3, #0
    b	.L_skip_15
    .ltorg
.L_skip_14:
    ldr	r0, =0x0000270F
    add	r2, r0, #0
.L_skip_15:
    ldr	r0, =0x00004CF0
    add	r1, r4, r0
    strh	r2, [r1, #0]
    add	r2, r5, r0
    ldrh	r1, [r2, #0]
    add	r1, #1
    strh	r1, [r2, #0]
    add	r3, r5, #0
    lsl	r0, r1, #16
    cmp	r0, #0
    beq	.L_skip_16
    ldr	r0, =0x0000C34E
    cmp	r1, r0
    ble	.L_skip_16
    ldr	r2, =0x0000C34F
    add	r1, r2, #0
.L_skip_16:
    ldr	r2, =0x00004CF0
    b	.L_skip_12
    .ltorg
.L_skip_5:
    ldr	r0, =BaseMemoryAddr
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r3, =0x00004CF2
    add	r2, r1, r3
    ldrh	r3, [r2, #0]
    add	r3, #1
    strh	r3, [r2, #0]
    add	r4, r1, #0
    lsl	r1, r3, #16
    add	r5, r0, #0
    cmp	r1, #0
    beq	.L_skip_17
    ldr	r0, =0x0000270E
    cmp	r3, r0
    bgt	.L_skip_18
.L_skip_17:
    add	r2, r3, #0
    b	.L_skip_19
    .ltorg
.L_skip_18:
    ldr	r0, =0x0000270F
    add	r2, r0, #0
.L_skip_19:
    ldr	r0, =0x00004CF2
    add	r1, r4, r0
    strh	r2, [r1, #0]
    add	r2, r5, r0
    ldrh	r1, [r2, #0]
    add	r1, #1
    strh	r1, [r2, #0]
    add	r3, r5, #0
    lsl	r0, r1, #16
    cmp	r0, #0
    beq	.L_skip_20
    ldr	r0, =0x0000C34E
    cmp	r1, r0
    ble	.L_skip_20
    ldr	r2, =0x0000C34F
    add	r1, r2, #0
.L_skip_20:
    ldr	r2, =0x00004CF2
    b	.L_skip_12
    .ltorg
.L_skip_7:
    ldr	r0, =BaseMemoryAddr
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r3, =0x00004CF4
    add	r2, r1, r3
    ldrh	r3, [r2, #0]
    add	r3, #1
    strh	r3, [r2, #0]
    add	r4, r1, #0
    lsl	r1, r3, #16
    add	r5, r0, #0
    cmp	r1, #0
    beq	.L_skip_21
    ldr	r0, =0x0000270E
    cmp	r3, r0
    bgt	.L_skip_22
.L_skip_21:
    add	r2, r3, #0
    b	.L_skip_23
    .ltorg
.L_skip_22:
    ldr	r0, =0x0000270F
    add	r2, r0, #0
.L_skip_23:
    ldr	r0, =0x00004CF4
    add	r1, r4, r0
    strh	r2, [r1, #0]
    add	r2, r5, r0
    ldrh	r1, [r2, #0]
    add	r1, #1
    strh	r1, [r2, #0]
    add	r3, r5, #0
    lsl	r0, r1, #16
    cmp	r0, #0
    beq	.L_skip_24
    ldr	r0, =0x0000C34E
    cmp	r1, r0
    ble	.L_skip_24
    ldr	r2, =0x0000C34F
    add	r1, r2, #0
.L_skip_24:
    ldr	r2, =0x00004CF4
.L_skip_12:
    add	r0, r3, r2
    strh	r1, [r0, #0]
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
