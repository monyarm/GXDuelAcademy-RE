.file "_F_080D4F88.S"
.thumb
F_080D4F88:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r2, =UnkRam_0203B630
    ldr	r3, =0x000017A4
    add	r1, r2, r3
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #30
    lsr	r1, r1, #31
    add	r1, #1
    mov	r9, r1
    movs	r1, #1
    mov	r3, r9
    and	r3, r1
    mov	r9, r3
    movs	r1, #54
    mov	r3, r9
    mul	r3, r1
    add	r1, r3, #0
    ldr	r3, =0x0000014F
    add	r3, r3, r1
    mov	ip, r3
    ldr	r1, =VRAM + 0x1800
    mov	r8, r1
    ldr	r3, =0x000017A6
    add	r1, r2, r3
    ldrh	r3, [r1, #0]
    lsr	r1, r3, #1
    lsl	r1, r1, #24
    lsr	r5, r1, #27
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #1
    add	r0, r5, #0
    sub	r0, #32
    sub	r1, r1, r0
    add	r0, r1, #0
    mov	sl, r2
    cmp	r1, #0
    bge	.L_skip
    add	r0, #31
.L_skip:
    asr	r0, r0, #5
    lsl	r0, r0, #5
    sub	r0, r1, r0
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    movs	r0, #0
.L_loop_2:
    movs	r4, #0
    mov	r7, r8
    add	r7, #64
    add	r6, r0, #1
    add	r3, r5, #0
    add	r3, #32
.L_loop:
    add	r1, r5, r4
    add	r0, r3, #0
    cmp	r3, #0
    bge	.L_skip_2
    add	r0, r1, #0
    add	r0, #63
.L_skip_2:
    asr	r0, r0, #5
    lsl	r0, r0, #5
    sub	r0, r3, r0
    lsl	r0, r0, #16
    lsr	r0, r0, #15
    add	r0, r8
    mov	r2, ip
    add	r1, r2, #1
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	ip, r1
    strh	r2, [r0, #0]
    add	r3, #1
    add	r4, #1
    cmp	r4, #5
    ble	.L_loop
    mov	r8, r7
    add	r0, r6, #0
    cmp	r0, #8
    ble	.L_loop_2
    ldr	r2, =0x000017A4
    add	r2, sl
    mov	r0, r9
    lsl	r1, r0, #1
    movs	r0, #3
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
