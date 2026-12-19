.file "_F_080275C8.S"
.thumb
F_080275C8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r5, r0, #0
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    mov	r9, r0
    add	r1, r9
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_return
    ldr	r1, =BaseMemoryAddr
    mov	ip, r1
    cmp	r5, #19
    ble	.L_skip
    ldrb	r2, [r1, #1]
    lsl	r0, r2, #26
    lsr	r5, r0, #27
.L_skip:
    ldr	r7, =UnkRam_02020630
    movs	r4, #129
    lsl	r4, r4, #2
    add	r3, r7, r4
    ldr	r0, =0x0000FE05
    strh	r0, [r3, #0]
    lsl	r2, r5, #3
    add	r0, r2, r5
    lsl	r0, r0, #2
    add	r0, ip
    ldr	r1, =0x00004B08
    add	r6, r0, r1
    ldrh	r4, [r6, #0]
    lsl	r1, r4, #21
    lsr	r1, r1, #28
    lsl	r0, r5, #24
    lsr	r0, r0, #16
    orr	r1, r0
    ldr	r4, =0x00000206
    add	r0, r7, r4
    strh	r1, [r0, #0]
    movs	r4, #0
    ldrh	r1, [r6, #0]
    lsl	r0, r1, #21
    lsr	r0, r0, #28
    mov	r8, r3
    cmp	r4, r0
    bge	.L_skip_2
    movs	r0, #198
    add	r1, r5, #0
    mul	r1, r0
    ldr	r0, =UnkRam_02003E88 - BaseMemoryAddr
    add	r0, ip
    add	r1, r1, r0
    mov	r0, r9
    add	r3, r7, r0
.L_loop:
    ldrh	r0, [r1, #0]
    strh	r0, [r3, #0]
    add	r1, #2
    add	r3, #2
    add	r4, #1
    ldrh	r7, [r6, #0]
    lsl	r0, r7, #21
    lsr	r0, r0, #28
    cmp	r4, r0
    blt	.L_loop
.L_skip_2:
    add	r0, r2, r5
    lsl	r0, r0, #2
    add	r0, ip
    ldr	r1, =0x00004B08
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #21
    lsr	r1, r1, #28
    add	r1, #2
    lsl	r1, r1, #1
    mov	r0, r8
    bl	F_08026E1C
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
