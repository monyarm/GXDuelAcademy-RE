.file "_F_080DE098.S"
.thumb
F_080DE098:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #72
    str	r0, [sp, #48]
    str	r1, [sp, #52]
    movs	r0, #1
    str	r0, [sp, #64]
    movs	r6, #0
    movs	r1, #0
    str	r1, [sp, #68]
    mov	r0, sp
    bl	F_080DDEE0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #56]
    movs	r0, #48
    ldr	r2, [sp, #56]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    add	r0, sp, #32
    movs	r1, #160
    lsl	r1, r1, #7
    strh	r1, [r0, #0]
    bl	F_080DDD58
    b	.L_skip_2
.L_skip:
    movs	r0, #15
    ldr	r3, [sp, #56]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    movs	r0, #0
    str	r0, [sp, #60]
    ldr	r1, =SysState + SysState_unk_644
    mov	r9, r1
    add	r2, sp, #32
    mov	sl, r2
.L_loop:
    movs	r0, #15
    ldr	r3, [sp, #56]
    and	r0, r3
    ldr	r1, [sp, #64]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    lsl	r1, r6, #4
    mov	r2, sp
    add	r3, r2, r1
    ldrh	r4, [r3, #0]
    movs	r2, #240
    lsl	r2, r2, #8
    add	r0, r2, #0
    add	r2, r0, #0
    and	r2, r4
    movs	r7, #192
    lsl	r7, r7, #6
    mov	ip, r1
    cmp	r2, r7
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    cmp	r2, r7
    bgt	.L_skip_8
    movs	r0, #128
    lsl	r0, r0, #5
    lsl	r5, r6, #1
    cmp	r2, r0
    bne	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    movs	r0, #128
    lsl	r0, r0, #6
    cmp	r2, r0
    beq	.L_skip_11
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r3, #128
    lsl	r3, r3, #7
    mov	r8, r3
    lsl	r5, r6, #1
    cmp	r2, r8
    beq	.L_skip_12
    movs	r0, #160
    lsl	r0, r0, #7
    cmp	r2, r0
    bne	.L_skip_13
    b	.L_skip_14
.L_skip_13:
    b	.L_skip_10
.L_skip_11:
    ldr	r1, =SysState + SysState_unk_230
    movs	r2, #131
    lsl	r2, r2, #3
    add	r0, r1, r2
    add	r3, r5, r0
    ldr	r1, =0x000001FF
    add	r0, r1, #0
    and	r0, r4
    movs	r1, #0
    strh	r0, [r3, #0]
    ldr	r2, =SysState + SysState_unk_640
    add	r4, r5, r2
    ldrh	r2, [r3, #0]
    add	r0, r2, #0
    add	r0, #16
    asr	r0, r0, #4
    strh	r0, [r4, #0]
    ldrh	r2, [r3, #0]
    add	r0, r2, r0
    strh	r0, [r3, #0]
    mov	r3, r9
    add	r0, r5, r3
    strh	r1, [r0, #0]
.L_skip_12:
    mov	r0, sp
    add	r0, ip
    add	r0, #2
    lsl	r1, r6, #2
    add	r1, r1, r6
    lsl	r1, r1, #4
    add	r1, r1, r6
    lsl	r1, r1, #2
    ldr	r7, =SysState + SysState_unk_230
    mov	r2, r9
    add	r4, r5, r2
    ldrh	r2, [r4, #0]
    lsl	r3, r2, #3
    add	r3, r3, r2
    lsl	r2, r3, #6
    sub	r2, r2, r3
    lsl	r2, r2, #1
    add	r3, r7, #0
    add	r3, #172
    add	r2, r2, r3
    add	r1, r1, r2
    movs	r2, #7
    bl	CpuSet
    ldrh	r2, [r4, #0]
    add	r2, #1
    movs	r3, #0
    strh	r2, [r4, #0]
    ldr	r0, =REG_SIOCNT
    ldrh	r1, [r0, #0]
    movs	r0, #48
    and	r0, r1
    lsr	r0, r0, #4
    cmp	r6, r0
    bne	.L_skip_15
    lsl	r0, r2, #16
    cmp	r0, #0
    bne	.L_skip_16
    movs	r3, #131
    lsl	r3, r3, #3
    add	r1, r7, r3
    add	r1, r5, r1
    movs	r2, #128
    lsl	r2, r2, #6
    add	r0, r2, #0
    ldrh	r1, [r1, #0]
    orr	r0, r1
    mov	r3, sl
    strh	r0, [r3, #0]
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    ldrh	r0, [r4, #0]
    ldr	r2, =SysState + SysState_unk_640
    add	r1, r5, r2
    ldrh	r1, [r1, #0]
    sub	r1, #1
    cmp	r0, r1
    bne	.L_skip_18
    movs	r0, #192
    lsl	r0, r0, #6
    mov	r3, sl
    strh	r0, [r3, #0]
    b	.L_skip_17
    .ltorg
.L_skip_18:
    movs	r0, #128
    lsl	r0, r0, #7
    mov	r1, sl
    strh	r0, [r1, #0]
.L_skip_17:
    add	r4, sp, #32
    mov	r2, r9
    add	r0, r5, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #4
    ldr	r3, =SysState + SysState_unk_238
    add	r0, r0, r3
    mov	r1, sp
    add	r1, #34
    movs	r2, #7
    bl	CpuSet
    add	r0, r4, #0
    bl	F_080DDD58
.L_skip_15:
    mov	r0, r9
    add	r1, r5, r0
    ldrh	r0, [r1, #0]
    add	r0, #1
    strh	r0, [r1, #0]
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r7, =SysState + SysState_unk_230
    lsl	r0, r6, #1
    ldr	r2, =SysState + SysState_unk_640
    add	r1, r0, r2
    ldrh	r1, [r1, #0]
    add	r5, r0, #0
    cmp	r1, #0
    bne	.L_skip_19
    movs	r1, #131
    lsl	r1, r1, #3
    add	r0, r7, r1
    add	r0, r5, r0
    ldr	r2, =0x000001FF
    add	r1, r2, #0
    and	r1, r4
    strh	r1, [r0, #0]
.L_skip_19:
    ldr	r0, =REG_SIOCNT
    ldrh	r1, [r0, #0]
    movs	r0, #48
    and	r0, r1
    lsr	r0, r0, #4
    cmp	r6, r0
    bne	.L_skip_20
    movs	r0, #216
    lsl	r0, r0, #2
    add	r1, r7, r0
    movs	r0, #128
    lsl	r0, r0, #5
    strh	r0, [r1, #0]
.L_skip_20:
    add	r0, r3, #2
    lsl	r1, r6, #2
    add	r1, r1, r6
    lsl	r1, r1, #4
    add	r1, r1, r6
    lsl	r1, r1, #2
    mov	r2, r9
    add	r4, r5, r2
    ldrh	r2, [r4, #0]
    lsl	r3, r2, #3
    add	r3, r3, r2
    lsl	r2, r3, #6
    sub	r2, r2, r3
    lsl	r2, r2, #1
    add	r3, r7, #0
    add	r3, #172
    add	r2, r2, r3
    add	r1, r1, r2
    movs	r2, #7
    bl	CpuSet
    ldrh	r0, [r4, #0]
    add	r0, #1
    strh	r0, [r4, #0]
    b	.L_skip_10
    .ltorg
.L_skip_14:
    ldr	r4, =SysState + SysState_unk_230
    mov	r3, r9
    add	r2, r5, r3
    ldrh	r3, [r2, #0]
    sub	r3, #1
    movs	r0, #0
    mov	ip, r0
    strh	r3, [r2, #0]
    ldr	r0, =REG_SIOCNT
    ldrh	r1, [r0, #0]
    movs	r0, #48
    and	r0, r1
    lsr	r0, r0, #4
    cmp	r6, r0
    bne	.L_skip_10
    lsl	r0, r3, #16
    cmp	r0, #0
    bne	.L_skip_21
    movs	r2, #131
    lsl	r2, r2, #3
    add	r1, r4, r2
    add	r1, r5, r1
    movs	r3, #128
    lsl	r3, r3, #6
    add	r0, r3, #0
    ldrh	r1, [r1, #0]
    orr	r0, r1
    mov	r1, sl
    strh	r0, [r1, #0]
    b	.L_skip_22
    .ltorg
.L_skip_21:
    ldrh	r0, [r2, #0]
    ldr	r2, =SysState + SysState_unk_640
    add	r1, r5, r2
    ldrh	r1, [r1, #0]
    sub	r1, #1
    cmp	r0, r1
    bne	.L_skip_23
    mov	r3, sl
    strh	r7, [r3, #0]
    b	.L_skip_22
    .ltorg
.L_skip_23:
    mov	r1, r8
    mov	r0, sl
    strh	r1, [r0, #0]
.L_skip_22:
    add	r4, sp, #32
    mov	r2, r9
    add	r0, r5, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #4
    ldr	r3, =SysState + SysState_unk_238
    add	r0, r0, r3
    mov	r1, sp
    add	r1, #34
    movs	r2, #7
    bl	CpuSet
    add	r0, r4, #0
    bl	F_080DDD58
.L_skip_10:
    ldr	r2, =SysState + SysState_unk_230
    mov	r0, r9
    add	r4, r5, r0
    ldrh	r3, [r4, #0]
    lsl	r1, r3, #4
    sub	r1, r1, r3
    movs	r3, #131
    lsl	r3, r3, #3
    add	r0, r2, r3
    add	r5, r5, r0
    ldrh	r0, [r5, #0]
    cmp	r1, r0
    blt	.L_skip_5
    ldr	r1, [sp, #48]
    cmp	r6, r1
    bne	.L_skip_24
    str	r0, [sp, #68]
    lsl	r0, r6, #2
    add	r0, r0, r6
    lsl	r0, r0, #4
    add	r0, r0, r6
    lsl	r0, r0, #2
    add	r1, r2, #0
    add	r1, #172
    add	r0, r0, r1
    ldr	r3, [sp, #68]
    lsr	r2, r3, #1
    ldr	r1, [sp, #52]
    bl	CpuSet
.L_skip_24:
    movs	r0, #0
    strh	r0, [r5, #0]
    strh	r0, [r4, #0]
.L_skip_5:
    ldr	r1, [sp, #64]
    lsl	r0, r1, #25
    lsr	r0, r0, #24
    str	r0, [sp, #64]
    add	r0, r6, #1
    lsl	r0, r0, #24
    lsr	r6, r0, #24
    ldr	r0, [sp, #60]
    add	r0, #1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    str	r0, [sp, #60]
    cmp	r0, #1
    bhi	.L_skip_2
    b	.L_loop
.L_skip_2:
    ldr	r2, [sp, #68]
    cmp	r2, #0
    bne	.L_skip_25
    movs	r0, #0
    b	.L_skip_26
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_25:
    ldr	r0, [sp, #68]
.L_skip_26:
    add	sp, #72
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    sub	sp, #32
    add	r5, r0, #0
    add	r6, r1, #0
    ldr	r0, =REG_SIOCNT
    ldrh	r0, [r0, #0]
    movs	r7, #0
    mov	r0, sp
    bl	F_080DDEE0
    lsl	r0, r0, #16
    movs	r1, #240
    lsl	r1, r1, #12
    and	r1, r0
    lsr	r1, r1, #16
    asr	r1, r5
    movs	r0, #1
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_27
    lsl	r0, r5, #4
    mov	r1, sp
    add	r2, r1, r0
    movs	r1, #240
    lsl	r1, r1, #8
    ldrh	r3, [r2, #0]
    and	r1, r3
    movs	r0, #128
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_28
    movs	r0, #192
    lsl	r0, r0, #6
    cmp	r1, r0
    bne	.L_skip_28
    add	r0, r2, #2
    movs	r1, #162
    add	r4, r5, #0
    mul	r4, r1
    ldr	r1, =SysState + SysState_unk_23A + 0xA2
    add	r4, r4, r1
    add	r1, r4, #0
    movs	r2, #7
    bl	CpuSet
    ldr	r2, =0x000001FF
    ldrh	r0, [r4, #0]
    and	r2, r0
    lsl	r2, r2, #16
    lsr	r7, r2, #16
    lsr	r2, r2, #17
    add	r0, r4, #0
    add	r1, r6, #0
    bl	CpuSet
.L_skip_28:
    ldr	r1, =SysState + SysState_unk_230
    lsl	r2, r5, #1
    movs	r3, #131
    lsl	r3, r3, #3
    add	r0, r1, r3
    add	r0, r2, r0
    movs	r3, #0
    strh	r3, [r0, #0]
    ldr	r0, =SysState - UnkRam_03000270 + SysState_unk_644
    add	r1, r1, r0
    add	r2, r2, r1
    strh	r3, [r2, #0]
    add	r0, r7, #0
    b	.L_skip_29
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_27:
    movs	r0, #0
.L_skip_29:
    add	sp, #32
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
