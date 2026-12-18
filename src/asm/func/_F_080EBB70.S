.file "_F_080EBB70.S"
.thumb
F_080EBB70:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldr	r4, =UnkRam_03002ED0
    movs	r1, #48
    ldrsh	r0, [r4, r1]
    cmp	r0, #0
    ble	.L_skip
    ldr	r1, =table_17D7A7C
    movs	r2, #42
    ldrsh	r0, [r4, r2]
    lsl	r0, r0, #4
    add	r0, r0, r1
    ldrh	r2, [r0, #0]
    ldrh	r7, [r0, #2]
    movs	r3, #44
    ldrsh	r0, [r4, r3]
    lsl	r0, r0, #4
    add	r0, r0, r1
    ldrh	r5, [r0, #0]
    ldrh	r6, [r0, #2]
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrh	r1, [r4, #46]
    sub	r0, r1, r0
    strh	r0, [r4, #46]
    add	r1, r0, #0
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_skip_2
    movs	r1, #0
.L_skip_2:
    strh	r1, [r4, #46]
    sub	r1, r2, r5
    movs	r2, #46
    ldrsh	r0, [r4, r2]
    mul	r0, r1
    movs	r3, #48
    ldrsh	r1, [r4, r3]
    bl	BiosDiv
    add	r0, r5, r0
    lsl	r0, r0, #4
    str	r0, [r4, #4]
    sub	r1, r7, r6
    movs	r7, #46
    ldrsh	r0, [r4, r7]
    mul	r0, r1
    movs	r2, #48
    ldrsh	r1, [r4, r2]
    bl	BiosDiv
    add	r0, r6, r0
    lsl	r0, r0, #4
    str	r0, [r4, #8]
    movs	r3, #46
    ldrsh	r1, [r4, r3]
    cmp	r1, #0
    bne	.L_skip
    strh	r1, [r4, #48]
    ldrh	r0, [r4, #44]
    strh	r0, [r4, #40]
    strh	r1, [r4, #42]
    strh	r1, [r4, #44]
    bl	F_080EB698
.L_skip:
    ldr	r6, =UnkRam_03002ED0
    ldr	r2, =MapScreen
    ldr	r0, [r6, #4]
    ldr	r1, [r2, #0]
    sub	r0, r0, r1
    asr	r0, r0, #4
    mov	r8, r0
    ldr	r0, [r6, #8]
    ldr	r1, [r2, #4]
    sub	r0, r0, r1
    asr	r7, r0, #4
    ldr	r0, [r6, #0]
    mov	r4, r8
    strh	r4, [r0, #0]
    ldr	r0, [r6, #0]
    strh	r7, [r0, #2]
    movs	r0, #40
    ldrsh	r1, [r6, r0]
    movs	r0, #1
    neg	r0, r0
    cmp	r1, r0
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldrh	r0, [r6, #28]
    add	r0, #1
    strh	r0, [r6, #28]
    lsl	r0, r0, #16
    asr	r0, r0, #16
    cmp	r0, #29
    ble	.L_skip_5
    movs	r0, #0
    strh	r0, [r6, #28]
.L_skip_5:
    movs	r1, #28
    ldrsh	r0, [r6, r1]
    lsl	r0, r0, #1
    movs	r1, #30
    bl	BiosDiv
    mov	r9, r0
    movs	r2, #28
    ldrsh	r1, [r6, r2]
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #1
    movs	r1, #30
    bl	BiosDiv
    lsl	r0, r0, #5
    ldr	r3, [r6, #0]
    ldr	r5, =0xFFFFF000
    add	r1, r5, #0
    ldrh	r4, [r3, #8]
    and	r1, r4
    movs	r4, #197
    lsl	r4, r4, #2
    add	r2, r4, #0
    orr	r1, r2
    strh	r1, [r3, #8]
    ldr	r1, [r6, #12]
    mov	r2, r8
    strh	r2, [r1, #0]
    ldr	r2, [r6, #12]
    mov	r4, r9
    add	r4, #11
    sub	r1, r7, r4
    strh	r1, [r2, #2]
    ldr	r1, [r6, #16]
    mov	r3, r8
    strh	r3, [r1, #0]
    ldr	r2, [r6, #16]
    add	r1, r7, r4
    strh	r1, [r2, #2]
    ldr	r2, [r6, #20]
    mov	r3, r8
    sub	r1, r3, r4
    strh	r1, [r2, #0]
    ldr	r1, [r6, #20]
    strh	r7, [r1, #2]
    ldr	r1, [r6, #24]
    add	r4, r8
    strh	r4, [r1, #0]
    ldr	r1, [r6, #24]
    strh	r7, [r1, #2]
    ldr	r3, [r6, #12]
    ldr	r4, =0x00000311
    add	r2, r0, r4
    ldr	r7, =0x00000FFF
    add	r4, r7, #0
    and	r2, r4
    add	r1, r5, #0
    ldrh	r7, [r3, #8]
    and	r1, r7
    orr	r1, r2
    strh	r1, [r3, #8]
    ldr	r3, [r6, #16]
    add	r1, r5, #0
    ldrh	r7, [r3, #8]
    and	r1, r7
    orr	r1, r2
    strh	r1, [r3, #8]
    ldr	r2, [r6, #20]
    movs	r1, #196
    lsl	r1, r1, #2
    add	r0, r0, r1
    and	r0, r4
    add	r1, r5, #0
    ldrh	r3, [r2, #8]
    and	r1, r3
    orr	r1, r0
    strh	r1, [r2, #8]
    ldr	r1, [r6, #24]
    ldrh	r4, [r1, #8]
    and	r5, r4
    orr	r5, r0
    strh	r5, [r1, #8]
    movs	r2, #0
    add	r3, r6, #0
    ldr	r7, =0x0000FCFF
    mov	r8, r7
    add	r4, r3, #0
    add	r4, #12
    movs	r6, #1
    movs	r0, #128
    lsl	r0, r0, #2
    add	r5, r0, #0
.L_loop:
    ldrh	r0, [r3, #30]
    asr	r0, r2
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r1, [r4, #0]
    mov	r0, r8
    ldrh	r7, [r1, #12]
    and	r0, r7
    b	.L_skip_7
    .ltorg
.L_skip_6:
    ldr	r1, [r4, #0]
    ldrh	r0, [r1, #12]
    orr	r0, r5
.L_skip_7:
    strh	r0, [r1, #12]
    add	r4, #4
    add	r2, #1
    cmp	r2, #3
    bls	.L_loop
    b	.L_return
.L_skip_4:
    ldr	r0, [r6, #0]
    ldr	r1, =0xFFFFF000
    ldrh	r2, [r0, #8]
    and	r1, r2
    ldr	r3, =0x00000316
    add	r2, r3, #0
    orr	r1, r2
    strh	r1, [r0, #8]
    movs	r2, #0
    movs	r7, #128
    lsl	r7, r7, #2
    add	r4, r7, #0
    add	r3, r6, #0
    add	r3, #12
.L_loop_2:
    ldmia	r3!, {r1}
    ldrh	r0, [r1, #12]
    orr	r0, r4
    strh	r0, [r1, #12]
    add	r2, #1
    cmp	r2, #3
    bls	.L_loop_2
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
