.file "_F_080EBE9C.S"
.thumb
F_080EBE9C:
    push	{r4, lr}
    ldr	r1, =MapScreen
    ldr	r0, [r1, #4]
    asr	r0, r0, #4
    add	r3, r1, #0
    cmp	r0, #0
    ble	.L_skip
    ldr	r2, =UnkRam_03002F70
    ldr	r1, [r2, #0]
    ldr	r0, =0x0000FCFF
    ldrh	r4, [r1, #12]
    and	r0, r4
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r2, =UnkRam_03002F70
    ldr	r1, [r2, #0]
    movs	r4, #128
    lsl	r4, r4, #2
    add	r0, r4, #0
    ldrh	r4, [r1, #12]
    orr	r0, r4
.L_skip_2:
    strh	r0, [r1, #12]
    add	r4, r2, #0
    ldr	r0, [r3, #4]
    asr	r0, r0, #4
    cmp	r0, #95
    bgt	.L_skip_3
    ldr	r1, [r4, #4]
    ldr	r0, =0x0000FCFF
    ldrh	r2, [r1, #12]
    and	r0, r2
    strh	r0, [r1, #12]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, [r4, #4]
    movs	r2, #128
    lsl	r2, r2, #2
    add	r1, r2, #0
    ldrh	r2, [r0, #12]
    orr	r1, r2
    strh	r1, [r0, #12]
.L_skip_4:
    ldr	r0, [r3, #0]
    asr	r0, r0, #4
    cmp	r0, #0
    ble	.L_skip_5
    ldr	r1, [r4, #8]
    ldr	r0, =0x0000FCFF
    ldrh	r2, [r1, #12]
    and	r0, r2
    strh	r0, [r1, #12]
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, [r4, #8]
    movs	r2, #128
    lsl	r2, r2, #2
    add	r1, r2, #0
    ldrh	r2, [r0, #12]
    orr	r1, r2
    strh	r1, [r0, #12]
.L_skip_6:
    ldr	r0, [r3, #0]
    asr	r0, r0, #4
    ldr	r1, =0x0000010F
    cmp	r0, r1
    bgt	.L_skip_7
    ldr	r1, [r4, #12]
    ldr	r0, =0x0000FCFF
    ldrh	r2, [r1, #12]
    and	r0, r2
    strh	r0, [r1, #12]
    b	.L_skip_8
    .ltorg
.L_skip_7:
    ldr	r0, [r4, #12]
    movs	r2, #128
    lsl	r2, r2, #2
    add	r1, r2, #0
    ldrh	r2, [r0, #12]
    orr	r1, r2
    strh	r1, [r0, #12]
.L_skip_8:
    add	r1, r4, #0
    ldrh	r0, [r1, #16]
    add	r0, #1
    strh	r0, [r1, #16]
    lsl	r0, r0, #16
    asr	r0, r0, #16
    cmp	r0, #30
    ble	.L_skip_9
    movs	r0, #0
    strh	r0, [r1, #16]
.L_skip_9:
    movs	r0, #16
    ldrsh	r1, [r4, r0]
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #2
    movs	r1, #30
    bl	BiosDiv
    ldr	r1, [r4, #0]
    movs	r3, #120
    strh	r3, [r1, #0]
    ldr	r1, [r4, #0]
    movs	r2, #16
    sub	r2, r2, r0
    strh	r2, [r1, #2]
    ldr	r1, [r4, #4]
    strh	r3, [r1, #0]
    ldr	r3, [r4, #4]
    add	r1, r0, #0
    add	r1, #144
    strh	r1, [r3, #2]
    ldr	r1, [r4, #8]
    strh	r2, [r1, #0]
    ldr	r1, [r4, #8]
    movs	r2, #80
    strh	r2, [r1, #2]
    ldr	r1, [r4, #12]
    add	r0, #224
    strh	r0, [r1, #0]
    ldr	r0, [r4, #12]
    strh	r2, [r0, #2]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
