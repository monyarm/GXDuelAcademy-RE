.file "_F_080E6670.S"
.thumb
F_080E6670:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r7, r1, #0
    ldr	r2, =BaseMemoryAddr
    ldr	r3, =WeekDay - BaseMemoryAddr
    add	r1, r2, r3
    ldr	r1, [r1, #0]
    sub	r0, r0, r1
    add	r4, r0, #0
    add	r4, #64
    movs	r5, #1
    ldr	r6, =0x00005B04
    add	r0, r2, r6
    ldr	r1, =0x00007FFF
    ldrh	r0, [r0, #0]
    and	r1, r0
    mov	r8, r2
    cmp	r1, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r0, #0
    mov	ip, r0
    mov	r6, r8
    ldr	r2, =0x00004F04
    b	.L_skip_3
    .ltorg
.L_loop:
    cmp	r4, r0
    ble	.L_skip_4
    sub	r1, r3, #1
    b	.L_skip_5
.L_skip_4:
    add	r5, r3, #1
.L_skip_5:
    cmp	r5, r1
    bgt	.L_skip_6
.L_skip_3:
    lsl	r0, r5, #3
    add	r0, r0, r6
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, r4
    blt	.L_skip_2
    lsl	r0, r1, #3
    add	r0, r8
    ldr	r3, =0x00004F04
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    cmp	r0, r4
    bgt	.L_skip_2
    add	r0, r5, r1
    asr	r3, r0, #1
    lsl	r0, r3, #3
    add	r0, r0, r6
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, r4
    bne	.L_loop
    mov	ip, r3
.L_skip_6:
    mov	r5, ip
    cmp	r5, #0
    bne	.L_skip_7
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_2:
    add	r0, r3, #0
    b	.L_return
.L_skip_7:
    mov	r3, ip
    ldr	r1, =BaseMemoryAddr
    ldr	r6, =0x00005B04
    add	r6, r6, r1
    mov	sl, r6
    ldr	r0, =0x00007FFF
    mov	r9, r0
    lsl	r0, r3, #3
    mov	r5, r8
    add	r2, r0, r5
    add	r1, r0, r1
    b	.L_skip_8
    .ltorg
.L_loop_3:
    mov	r0, r9
    mov	r6, sl
    ldrh	r6, [r6, #0]
    and	r0, r6
    cmp	r3, r0
    bhi	.L_skip_9
.L_skip_8:
    ldr	r5, =0x00004F06
    add	r0, r1, r5
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #30
    cmp	r0, r7
    beq	.L_loop_2
    add	r2, #8
    add	r1, #8
    add	r3, #1
    ldr	r6, =0x00004F04
    add	r0, r2, r6
    ldrh	r0, [r0, #0]
    cmp	r0, r4
    beq	.L_loop_3
.L_skip_9:
    mov	r3, ip
    ldr	r1, =BaseMemoryAddr
    lsl	r0, r3, #3
    mov	r5, r8
    add	r2, r0, r5
    ldr	r6, =0x00004F06
    add	r0, r0, r6
    add	r1, r0, r1
    ldr	r5, =0x00004F04
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_4:
    cmp	r3, #0
    beq	.L_skip_2
.L_skip_10:
    ldrb	r6, [r1, #0]
    lsl	r0, r6, #30
    lsr	r0, r0, #30
    cmp	r0, r7
    beq	.L_loop_2
    sub	r2, #8
    sub	r1, #8
    sub	r3, #1
    add	r0, r2, r5
    ldrh	r0, [r0, #0]
    cmp	r0, r4
    beq	.L_loop_4
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
