.file "_F_080EB698.S"
.thumb
F_080EB698:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #16
    movs	r5, #0
    ldr	r0, =UnkRam_03002ED0
    mov	ip, r0
    movs	r4, #160
    lsl	r4, r4, #11
    ldr	r1, =0x0000FFFF
    add	r3, r1, #0
    mov	r1, ip
    add	r1, #32
    mov	r2, sp
.L_loop:
    stmia	r2!, {r4}
    ldrh	r0, [r1, #0]
    orr	r0, r3
    strh	r0, [r1, #0]
    add	r1, #2
    add	r5, #1
    cmp	r5, #3
    bls	.L_loop
    movs	r5, #0
    ldr	r0, =MapScreen
    ldr	r7, =UnkRam_03002ED0
    movs	r2, #32
    add	r2, r2, r7
    mov	r9, r2
    movs	r3, #1
    neg	r3, r3
    mov	r8, r3
    add	r6, r0, #0
    add	r6, #16
.L_loop_2:
    movs	r0, #1
    ldrh	r4, [r6, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip
    movs	r1, #40
    ldrsh	r0, [r7, r1]
    cmp	r5, r0
    beq	.L_skip
    ldr	r0, =table_17D7A7C
    lsl	r1, r5, #4
    add	r1, r1, r0
    mov	r2, ip
    ldr	r0, [r2, #4]
    asr	r0, r0, #4
    ldrh	r3, [r1, #0]
    sub	r2, r3, r0
    mov	r4, ip
    ldr	r0, [r4, #8]
    asr	r0, r0, #4
    ldrh	r1, [r1, #2]
    sub	r0, r1, r0
    cmp	r2, #0
    bge	.L_skip_2
    cmp	r0, #0
    bge	.L_skip_3
    movs	r4, #0
    cmp	r0, r2
    blt	.L_skip_4
    movs	r4, #2
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r4, #2
    cmn	r0, r2
    ble	.L_skip_4
    b	.L_skip_5
.L_skip_2:
    cmp	r0, #0
    bge	.L_skip_6
    movs	r4, #0
    cmn	r0, r2
    blt	.L_skip_4
    movs	r4, #3
    b	.L_skip_4
.L_skip_6:
    movs	r4, #3
    cmp	r0, r2
    ble	.L_skip_4
.L_skip_5:
    movs	r4, #1
.L_skip_4:
    add	r1, r2, #0
    mul	r1, r2
    add	r2, r0, #0
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    lsl	r0, r4, #1
    mov	r2, r9
    add	r3, r0, r2
    movs	r2, #0
    ldrsh	r0, [r3, r2]
    cmp	r0, r8
    beq	.L_skip_7
    lsl	r0, r4, #2
    mov	r4, sp
    add	r2, r4, r0
    ldr	r0, [r2, #0]
    cmp	r1, r0
    bcs	.L_skip
    strh	r5, [r3, #0]
    str	r1, [r2, #0]
    b	.L_skip
.L_skip_7:
    strh	r5, [r3, #0]
    lsl	r0, r4, #2
    add	r0, sp
    str	r1, [r0, #0]
.L_skip:
    add	r6, #2
    add	r5, #1
    cmp	r5, #7
    bls	.L_loop_2
    movs	r0, #0
    mov	r6, ip
    strh	r0, [r6, #30]
    movs	r5, #0
    movs	r3, #1
    neg	r3, r3
    mov	r1, ip
    add	r1, #32
    movs	r2, #1
.L_loop_3:
    movs	r4, #0
    ldrsh	r0, [r1, r4]
    cmp	r0, r3
    beq	.L_skip_8
    add	r0, r2, #0
    lsl	r0, r5
    mov	r6, ip
    ldrh	r6, [r6, #30]
    orr	r0, r6
    mov	r4, ip
    strh	r0, [r4, #30]
.L_skip_8:
    add	r1, #2
    add	r5, #1
    cmp	r5, #3
    bls	.L_loop_3
    add	sp, #16
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
