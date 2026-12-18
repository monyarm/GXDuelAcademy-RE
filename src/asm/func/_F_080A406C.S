.file "_F_080A406C.S"
.thumb
F_080A406C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    movs	r2, #0
    mov	r9, r2
    ldr	r2, =0x00050005
    movs	r0, #128
    lsl	r0, r0, #6
    str	r0, [sp, #0]
    movs	r0, #0
    movs	r1, #0
    movs	r3, #0
    bl	F_080A8194
    add	r7, r0, #0
    movs	r6, #0
    movs	r1, #152
    lsl	r1, r1, #2
    add	r0, r4, r1
    ldrh	r0, [r0, #0]
    cmp	r9, r0
    bcs	.L_skip
.L_loop_2:
    add	r0, r4, r1
    ldrh	r1, [r0, #0]
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #3
    movs	r0, #240
    sub	r0, r0, r2
    add	r1, #1
    bl	BiosDiv
    add	r1, r0, #0
    add	r1, #40
    mul	r1, r6
    add	r0, r0, r1
    sub	r0, #100
    movs	r2, #8
    ldrsh	r1, [r4, r2]
    mul	r0, r1
    movs	r1, #10
    bl	BiosDiv
    add	r0, #100
    mov	ip, r0
    movs	r1, #8
    ldrsh	r0, [r4, r1]
    lsl	r5, r6, #4
    add	r6, #1
    mov	r8, r6
    cmp	r0, #0
    bne	.L_skip_2
    movs	r3, #0
    cmp	r3, r7
    bcs	.L_skip_2
    ldr	r2, =0x0000FCFF
    mov	sl, r2
    ldr	r6, =0x00000484
    add	r0, r4, r6
    add	r2, r5, r0
.L_loop:
    ldmia	r2!, {r1}
    mov	r0, sl
    ldrh	r6, [r1, #12]
    and	r0, r6
    strh	r0, [r1, #12]
    add	r3, #1
    cmp	r3, r7
    bcc	.L_loop
.L_skip_2:
    ldr	r1, =0x00000484
    add	r0, r5, r1
    add	r0, r4, r0
    mov	r6, ip
    lsl	r2, r6, #16
    lsr	r2, r2, #16
    movs	r1, #180
    lsl	r1, r1, #15
    orr	r2, r1
    add	r1, r7, #0
    bl	F_080A8310
    mov	r6, r8
    movs	r1, #152
    lsl	r1, r1, #2
    add	r0, r4, r1
    ldrh	r0, [r0, #0]
    cmp	r6, r0
    bcc	.L_loop_2
.L_skip:
    ldrh	r0, [r4, #8]
    add	r0, #1
    strh	r0, [r4, #8]
    lsl	r0, r0, #16
    asr	r0, r0, #16
    cmp	r0, #10
    ble	.L_skip_3
    movs	r0, #1
    mov	r9, r0
.L_skip_3:
    mov	r0, r9
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
