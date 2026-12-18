.file "_F_08083480.S"
.thumb
F_08083480:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	sl, r3
    ldr	r0, [sp, #32]
    ldr	r3, [sp, #36]
    lsl	r2, r2, #16
    lsl	r0, r0, #24
    lsl	r3, r3, #24
    movs	r1, #192
    lsl	r1, r1, #18
    and	r1, r0
    lsr	r1, r1, #10
    movs	r4, #192
    lsl	r4, r4, #19
    add	r1, r1, r4
    movs	r0, #248
    lsl	r0, r0, #21
    and	r0, r3
    lsr	r0, r0, #13
    add	r0, r0, r4
    lsr	r2, r2, #11
    add	r1, r1, r2
    mov	r8, r1
    movs	r4, #1
    movs	r1, #0
    ldr	r2, =SysState
    mov	r9, r2
.L_loop_2:
    movs	r3, #64
    add	r3, r3, r0
    mov	ip, r3
    add	r7, r1, #1
    movs	r1, #248
    lsl	r1, r1, #3
    add	r3, r0, r1
    add	r2, r0, #0
    add	r6, r2, #0
    add	r6, #62
    add	r5, r2, #0
    add	r5, #72
.L_loop:
    cmp	r2, r6
    ble	.L_skip
    add	r1, r4, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    strh	r1, [r3, #0]
    b	.L_skip_2
    .ltorg
.L_skip:
    add	r1, r4, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    strh	r1, [r2, #0]
.L_skip_2:
    add	r3, #2
    add	r2, #2
    cmp	r2, r5
    ble	.L_loop
    mov	r0, ip
    add	r1, r7, #0
    cmp	r1, #19
    ble	.L_loop_2
    movs	r2, #162
    lsl	r2, r2, #1
    add	r2, r9
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFE
    and	r0, r1
    ldrh	r1, [r2, #0]
    strh	r0, [r2, #0]
    ldrh	r1, [r2, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
    movs	r3, #1
.L_loop_3:
    ldrh	r1, [r2, #0]
    add	r0, r3, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_loop_3
.L_skip_3:
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #4
    add	r1, r3, #0
    eor	r0, r1
    strh	r0, [r2, #0]
    movs	r2, #185
    lsl	r2, r2, #8
    mov	r0, r8
    mov	r1, sl
    bl	F_080E1C9C
    movs	r0, #0
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
