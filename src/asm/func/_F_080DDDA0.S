.file "_F_080DDDA0.S"
.thumb
F_080DDDA0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    mov	sl, r0
    ldr	r4, =REG_IME
    movs	r3, #0
    strh	r3, [r4, #0]
    ldr	r5, =SysState + SysState_unk_230
    movs	r0, #133
    lsl	r0, r0, #3
    add	r0, r0, r5
    mov	r8, r0
    movs	r1, #214
    lsl	r1, r1, #2
    add	r6, r5, r1
    ldr	r2, [r6, #0]
    str	r2, [r0, #0]
    movs	r7, #213
    lsl	r7, r7, #2
    add	r1, r5, r7
    ldr	r0, [r1, #0]
    str	r0, [r6, #0]
    str	r2, [r1, #0]
    ldr	r0, =0x00000341
    add	r1, r5, r0
    ldrb	r2, [r1, #0]
    add	r7, #220
    add	r0, r5, r7
    movs	r7, #0
    strh	r2, [r0, #0]
    strb	r3, [r1, #0]
    movs	r0, #1
    strh	r0, [r4, #0]
    ldr	r0, =0x00000342
    add	r1, r5, r0
    strh	r7, [r1, #0]
    cmp	r2, #0
    beq	.L_skip
    ldr	r2, =SysState - UnkRam_03000270 + SysState_unk_64C
    add	r0, r5, r2
    str	r7, [r0, #0]
    mov	r9, r8
    add	r4, r0, #0
    ldr	r3, =SysState - UnkRam_03000270 + SysState_unk_662_0
    add	r7, r5, r3
    movs	r0, #0
    mov	r8, r0
    add	r2, #4
    add	r6, r5, r2
    add	r5, r1, #0
.L_loop_2:
    ldr	r0, [r4, #0]
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    ldr	r3, =SysState + SysState_unk_588
    ldr	r0, [r3, #0]
    add	r0, r0, r1
    mov	r1, r9
    str	r0, [r1, #0]
    mov	r2, r8
    strh	r2, [r7, #0]
    mov	r3, r8
    str	r3, [r6, #0]
    add	r2, r0, #0
.L_loop:
    ldr	r1, [r6, #0]
    lsl	r0, r1, #1
    add	r0, r0, r2
    ldrh	r3, [r7, #0]
    ldrh	r0, [r0, #0]
    add	r0, r3, r0
    strh	r0, [r7, #0]
    add	r1, #1
    str	r1, [r6, #0]
    cmp	r1, #9
    bls	.L_loop
    lsl	r1, r0, #16
    ldr	r0, =0xFFFF0000
    cmp	r1, r0
    bne	.L_skip_2
    mov	r1, r9
    ldr	r0, [r1, #0]
    add	r0, #4
    ldr	r1, [r4, #0]
    lsl	r1, r1, #4
    add	r1, sl
    movs	r2, #8
    bl	CpuSet
    ldr	r1, [r4, #0]
    movs	r0, #1
    lsl	r0, r1
    ldrh	r2, [r5, #0]
    orr	r0, r2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r1, [r4, #0]
    add	r1, #4
    movs	r0, #1
    lsl	r0, r1
    ldrh	r3, [r5, #0]
    orr	r0, r3
.L_skip_3:
    strh	r0, [r5, #0]
    mov	r0, r8
    str	r0, [sp, #0]
    mov	r2, r9
    ldr	r1, [r2, #0]
    add	r1, #4
    mov	r0, sp
    ldr	r2, =PLTT + 0x4
    bl	CpuSet
    ldr	r0, [r4, #0]
    add	r0, #1
    str	r0, [r4, #0]
    cmp	r0, #1
    ble	.L_loop_2
.L_skip:
    ldr	r0, =SysState + SysState_unk_230
    movs	r3, #208
    lsl	r3, r3, #2
    add	r2, r0, r3
    ldr	r7, =0x00000342
    add	r0, r0, r7
    ldrb	r1, [r2, #0]
    ldrb	r3, [r0, #0]
    orr	r1, r3
    strb	r1, [r2, #0]
    ldrh	r0, [r0, #0]
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
