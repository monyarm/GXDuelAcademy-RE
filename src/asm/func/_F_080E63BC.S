.file "_F_080E63BC.S"
.thumb
F_080E63BC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r6, r0, #0
    ldr	r0, =SaveData + SaveData_days + 0x8
    mov	ip, r0
    movs	r0, #127
    ldrb	r1, [r6, #3]
    and	r0, r1
    strb	r0, [r6, #3]
    movs	r7, #1
    ldr	r2, =0x00005B04
    mov	sl, r2
    ldr	r4, =0x00000BF8
    add	r4, ip
    ldr	r3, =0x00007FFF
    mov	r9, r3
.L_loop_2:
    mov	r0, ip
    ldrh	r1, [r0, #0]
    ldrh	r0, [r6, #0]
    cmp	r1, r0
    bhi	.L_skip
    cmp	r1, r0
    bne	.L_skip_2
    mov	r1, ip
    ldrb	r2, [r1, #2]
    lsl	r1, r2, #30
    ldrb	r3, [r6, #2]
    lsl	r0, r3, #30
    cmp	r1, r0
    bls	.L_skip_2
    movs	r0, #3
    and	r0, r2
    cmp	r0, #3
    bne	.L_skip
.L_skip_2:
    mov	r3, r9
    ldrh	r4, [r4, #0]
    and	r3, r4
    add	r2, r3, #1
    ldr	r5, =0x0000017F
    ldr	r0, =SaveData
    mov	r8, r0
    cmp	r2, r5
    ble	.L_skip_3
    add	r2, r5, #0
.L_skip_3:
    lsl	r1, r2, #3
    ldr	r0, =0x00004F04
    add	r0, r8
    add	r4, r1, r0
    cmp	r3, r5
    bne	.L_skip_4
    ldrh	r1, [r4, #0]
    cmp	r1, #63
    bhi	.L_skip_5
.L_skip_4:
    add	r3, r2, #0
    cmp	r3, r7
    bls	.L_skip_6
.L_loop:
    add	r2, r4, #0
    sub	r2, #8
    ldr	r0, [r2, #0]
    ldr	r1, [r2, #4]
    str	r0, [r4, #0]
    str	r1, [r4, #4]
    add	r4, r2, #0
    sub	r3, #1
    cmp	r3, r7
    bhi	.L_loop
.L_skip_6:
    ldr	r0, [r6, #0]
    ldr	r1, [r6, #4]
    mov	r2, ip
    str	r0, [r2, #0]
    str	r1, [r2, #4]
    mov	r2, sl
    add	r2, r8
    ldrh	r1, [r2, #0]
    mov	r0, r9
    and	r0, r1
    movs	r3, #191
    lsl	r3, r3, #1
    cmp	r0, r3
    bhi	.L_skip_7
    add	r0, r1, #1
    strh	r0, [r2, #0]
    b	.L_skip_7
    .ltorg
.L_skip:
    add	r7, #1
    movs	r0, #8
    add	ip, r0
    ldr	r0, =0x0000017F
    cmp	r7, r0
    bls	.L_loop_2
.L_skip_7:
    bl	UpdateHeadChecksum
    movs	r0, #192
    lsl	r0, r0, #1
    cmp	r7, r0
    beq	.L_skip_8
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_5:
    movs	r7, #192
    lsl	r7, r7, #1
    b	.L_skip_7
.L_skip_8:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
