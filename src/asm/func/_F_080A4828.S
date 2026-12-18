.file "_F_080A4828.S"
.thumb
F_080A4828:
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
    ldr	r6, [r0, #0]
    movs	r2, #0
    mov	sl, r2
    ldr	r2, =0x00050005
    movs	r0, #128
    lsl	r0, r0, #6
    str	r0, [sp, #0]
    movs	r0, #0
    movs	r1, #0
    movs	r3, #0
    bl	F_080A8194
    mov	r9, r0
    movs	r7, #0
    movs	r3, #152
    lsl	r3, r3, #2
    add	r0, r6, r3
    ldrh	r1, [r0, #0]
    cmp	sl, r1
    bcs	.L_skip
    mov	r8, r0
    ldr	r2, =0x00000484
    add	r5, r6, r2
.L_loop:
    mov	r3, r8
    ldrh	r1, [r3, #0]
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #3
    movs	r0, #240
    sub	r0, r0, r2
    add	r1, #1
    bl	BiosDiv
    add	r4, r0, #0
    add	r0, #40
    mul	r0, r7
    add	r4, r4, r0
    add	r1, r4, #0
    sub	r1, #100
    movs	r2, #8
    ldrsh	r0, [r6, r2]
    mul	r0, r1
    movs	r1, #10
    bl	BiosDiv
    sub	r4, r4, r0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    movs	r0, #180
    lsl	r0, r0, #15
    orr	r4, r0
    add	r0, r5, #0
    mov	r1, r9
    add	r2, r4, #0
    bl	F_080A8310
    add	r5, #16
    add	r7, #1
    mov	r3, r8
    ldrh	r3, [r3, #0]
    cmp	r7, r3
    bcc	.L_loop
.L_skip:
    ldrh	r0, [r6, #8]
    add	r0, #1
    strh	r0, [r6, #8]
    lsl	r0, r0, #16
    asr	r0, r0, #16
    cmp	r0, #10
    ble	.L_skip_2
    movs	r2, #0
    cmp	r2, r9
    bcs	.L_skip_3
    movs	r0, #128
    lsl	r0, r0, #2
    add	r4, r0, #0
    lsl	r1, r7, #4
    ldr	r3, =0x00000484
    add	r0, r6, r3
    add	r3, r1, r0
.L_loop_2:
    ldmia	r3!, {r1}
    ldrh	r0, [r1, #12]
    orr	r0, r4
    strh	r0, [r1, #12]
    add	r2, #1
    cmp	r2, r9
    bcc	.L_loop_2
.L_skip_3:
    movs	r0, #1
    mov	sl, r0
.L_skip_2:
    mov	r0, sl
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
