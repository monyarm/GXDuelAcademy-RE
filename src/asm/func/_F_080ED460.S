.file "_F_080ED460.S"
.thumb
F_080ED460:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r0, =SysState
    movs	r1, #186
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r2, #0
    movs	r1, #1
    strh	r1, [r0, #0]
    movs	r0, #128
    lsl	r0, r0, #19
    strh	r2, [r0, #0]
    bl	ResetBgAffine
    bl	BgResetOffsets
    bl	FadeScreenToBlack
    ldr	r1, =REG_BG0CNT
    ldr	r2, =0x00001F01
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r3, #0
    ldr	r5, =table_17D7A7C
    mov	r8, r5
    ldr	r7, =UnkRam_03001940
    mov	sl, r7
    mov	r9, r3
.L_loop_2:
    lsl	r1, r3, #4
    mov	r6, r8
    add	r6, #8
    add	r0, r1, r6
    ldr	r4, [r0, #0]
    lsl	r2, r3, #1
    mov	r5, sl
    add	r0, r2, r5
    mov	r7, r9
    strh	r7, [r0, #0]
.L_loop_3:
    movs	r5, #0
    mov	r7, r8
    add	r0, r1, r7
    add	r7, r3, #1
    ldrh	r0, [r0, #12]
    cmp	r5, r0
    bcs	.L_skip
    ldr	r0, =SaveData
    mov	ip, r0
    ldr	r0, =UnkRam_03001940
    add	r2, r2, r0
    add	r0, r6, r1
    ldrh	r3, [r0, #4]
.L_loop:
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #2
    add	r0, ip
    ldr	r1, =0x00004E9C
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #31
    cmp	r0, #0
    beq	.L_skip_2
    lsl	r0, r1, #30
    cmp	r0, #0
    blt	.L_skip_2
    movs	r0, #1
    ldrh	r5, [r2, #0]
    orr	r0, r5
    strh	r0, [r2, #0]
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r4, #2
    add	r5, #1
    cmp	r5, r3
    bcc	.L_loop
.L_skip:
    add	r3, r7, #0
    cmp	r3, #7
    bls	.L_loop_2
    ldr	r0, =ScreenWork
    bl	SetTextCanvas
    ldr	r4, =UnkRam_03001960
    add	r0, r4, #0
    bl	F_080A7D64
    add	r5, r4, #0
    sub	r5, #48
    ldr	r7, =0x00001508
    add	r1, r4, r7
    movs	r0, #0
    str	r0, [r1, #0]
    sub	r4, #8
    add	r0, r4, #0
    bl	F_080CDB68
    strh	r0, [r5, #38]
    ldr	r0, =SysState
    movs	r1, #242
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r1, =F_080ED3A0+1
    str	r1, [r0, #0]
    movs	r0, #1
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
