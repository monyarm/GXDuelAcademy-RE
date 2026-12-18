.file "_F_080BA444.S"
.thumb
F_080BA444:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r5, =VRAM + 0x1954
    movs	r0, #128
    lsl	r0, r0, #1
    mov	r8, r0
    movs	r1, #42
    mov	r9, r1
    ldr	r0, =VRAM + 0x6000
    movs	r1, #144
    lsl	r1, r1, #5
    bl	FastClearMemory
    cmp	r4, #1
    beq	.L_skip
    movs	r0, #0
    movs	r2, #240
    lsl	r2, r2, #8
    mov	ip, r2
.L_loop_2:
    add	r6, r5, #0
    add	r6, #64
    add	r7, r0, #1
    add	r2, r5, #0
    add	r3, r2, #0
    add	r3, #34
.L_loop:
    cmp	r4, #0
    beq	.L_skip_2
    cmp	r4, #2
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    strh	r4, [r2, #0]
    b	.L_skip_4
.L_skip_3:
    mov	r1, r8
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    mov	r0, ip
    orr	r1, r0
    strh	r1, [r2, #0]
.L_skip_4:
    add	r2, #2
    cmp	r2, r3
    ble	.L_loop
    add	r5, r6, #0
    add	r0, r7, #0
    cmp	r0, #7
    ble	.L_loop_2
.L_skip:
    ldr	r3, =UnkRam_02028250
    movs	r0, #0
    strh	r0, [r3, #6]
    ldr	r1, =REG_WIN0H
    ldr	r2, =0x00005050
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r2, =REG_WIN0V
    mov	r1, r9
    add	r1, #14
    mov	r0, r9
    sub	r0, #1
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r2, #0]
    mov	r1, r9
    lsl	r0, r1, #8
    movs	r1, #80
    orr	r0, r1
    strh	r0, [r3, #8]
    ldr	r1, =REG_WIN1H
    ldr	r2, =0x000050E0
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #4
    ldr	r3, =0x00002868
    add	r0, r3, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00003D3F
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r0, #63
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #192
    lsl	r3, r3, #7
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
