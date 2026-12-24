.file "_F_080BB8C0.S"
.thumb
F_080BB8C0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r2, [sp, #0]
    ldr	r2, =SysState
    movs	r3, #228
    lsl	r3, r3, #1
    add	r2, r2, r3
    ldr	r6, [r2, #0]
    lsl	r2, r1, #16
    lsr	r2, r2, #16
    mov	r8, r2
    lsr	r1, r1, #31
    str	r1, [sp, #4]
    lsl	r1, r0, #24
    lsr	r1, r1, #24
    mov	sl, r1
    lsl	r1, r0, #16
    lsr	r4, r1, #24
    lsr	r0, r0, #16
    lsl	r1, r0, #24
    lsr	r7, r1, #24
    lsr	r0, r0, #8
    mov	r9, r0
    cmp	r6, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldrh	r1, [r6, #8]
    lsr	r0, r1, #8
    lsl	r0, r0, #28
    lsr	r5, r0, #16
    cmp	r2, #1
    bne	.L_skip_3
    ldr	r2, [sp, #4]
    cmp	r2, #0
    bne	.L_skip_3
    cmp	r4, #0
    bne	.L_skip_3
    ldr	r0, =table_17D738C + 0x10
    ldr	r2, =table_17D738C + 0x20
    .ifdef REGION_JP
    movs	r1, #217
    .else
    movs	r1, #218
    .endif
    movs	r3, #0
    bl	AgbAssert
.L_skip_3:
    mov	r3, sl
    cmp	r3, #28
    bls	.L_skip_4
    ldr	r0, =table_17D738C + 0x10
    ldr	r2, =table_17D738C + 0x28
    .ifdef REGION_JP
    movs	r1, #222
    .else
    movs	r1, #223
    .endif
    movs	r3, #0
    bl	AgbAssert
.L_skip_4:
    cmp	r4, #18
    bls	.L_skip_5
    ldr	r0, =table_17D738C + 0x10
    ldr	r2, =table_17D738C + 0x30
    .ifdef REGION_JP
    movs	r1, #223
    .else
    movs	r1, #224
    .endif
    movs	r3, #0
    bl	AgbAssert
.L_skip_5:
    mov	r1, sl
    add	r0, r1, r7
    cmp	r0, #30
    bls	.L_skip_6
    ldr	r0, =table_17D738C + 0x10
    ldr	r2, =table_17D738C + 0x38
    .ifdef REGION_JP
    movs	r1, #224
    .else
    movs	r1, #225
    .endif
    movs	r3, #0
    bl	AgbAssert
.L_skip_6:
    mov	r2, r8
    cmp	r2, #1
    bne	.L_skip_7
    ldr	r3, [sp, #4]
    cmp	r3, #1
    bne	.L_skip_7
    mov	r1, r9
    add	r0, r4, r1
    cmp	r0, #19
    bls	.L_skip_8
    ldr	r0, =table_17D738C + 0x10
    ldr	r2, =table_17D738C + 0x48
    .ifdef REGION_JP
    movs	r1, #226
    .else
    movs	r1, #227
    .endif
    movs	r3, #0
    bl	AgbAssert
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    mov	r2, r9
    add	r0, r4, r2
    cmp	r0, #20
    bls	.L_skip_8
    ldr	r0, =table_17D738C + 0x10
    ldr	r2, =table_17D738C + 0x58
    .ifdef REGION_JP
    movs	r1, #229
    .else
    movs	r1, #230
    .endif
    movs	r3, #0
    bl	AgbAssert
.L_skip_8:
    bl	GetDialogueMap
    lsl	r1, r4, #6
    add	r0, r0, r1
    mov	r3, sl
    lsl	r1, r3, #1
    add	r1, r0, r1
    mov	r0, r8
    cmp	r0, #1
    beq	.L_skip_2
    cmp	r0, #1
    bcc	.L_skip_9
    cmp	r0, #2
    beq	.L_skip_10
.L_skip_9:
    movs	r4, #0
    cmp	r4, r9
    bcs	.L_skip_2
    movs	r0, #32
    sub	r0, r0, r7
    lsl	r0, r0, #1
    mov	r8, r0
.L_loop_2:
    movs	r2, #0
    add	r4, #1
    cmp	r2, r7
    bcs	.L_skip_11
.L_loop:
    add	r0, r5, #0
    ldrh	r3, [r6, #12]
    orr	r0, r3
    strh	r0, [r1, #0]
    add	r1, #2
    add	r2, #1
    cmp	r2, r7
    bcc	.L_loop
.L_skip_11:
    add	r1, r8
    cmp	r4, r9
    bcc	.L_loop_2
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldrh	r0, [r6, #12]
    add	r0, #2
    orr	r0, r5
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r2, #1
    sub	r3, r7, #1
    mov	r8, r3
    movs	r0, #1
    neg	r0, r0
    add	r0, r9
    mov	ip, r0
    cmp	r2, r8
    bcs	.L_skip_12
.L_loop_3:
    ldrh	r0, [r6, #12]
    add	r0, #3
    orr	r0, r5
    strh	r0, [r1, #0]
    add	r1, #2
    add	r2, #1
    cmp	r2, r3
    bcc	.L_loop_3
.L_skip_12:
    ldrh	r0, [r6, #12]
    add	r0, #4
    orr	r0, r5
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r0, #32
    sub	r0, r0, r7
    lsl	r2, r0, #1
    add	r1, r1, r2
    movs	r4, #1
    cmp	r4, ip
    bcs	.L_skip_13
    mov	sl, r8
    lsl	r0, r7, #1
    sub	r0, #4
    mov	r9, r0
    add	r7, r2, #0
.L_loop_5:
    ldrh	r0, [r6, #12]
    add	r0, #5
    orr	r0, r5
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, [sp, #0]
    cmp	r2, #0
    beq	.L_skip_14
    movs	r2, #1
    mov	r3, sl
    add	r4, #1
    cmp	r2, r3
    bcs	.L_skip_15
.L_loop_4:
    ldrh	r0, [r6, #12]
    add	r0, #1
    orr	r0, r5
    strh	r0, [r1, #0]
    add	r1, #2
    add	r2, #1
    cmp	r2, r3
    bcc	.L_loop_4
    b	.L_skip_15
.L_skip_14:
    add	r1, r9
    add	r4, #1
.L_skip_15:
    ldrh	r0, [r6, #12]
    add	r0, #6
    orr	r0, r5
    strh	r0, [r1, #0]
    add	r1, #2
    add	r1, r1, r7
    cmp	r4, ip
    bcc	.L_loop_5
.L_skip_13:
    ldrh	r0, [r6, #12]
    add	r0, #7
    orr	r0, r5
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r2, #1
    mov	r3, r8
    cmp	r2, r3
    bcs	.L_skip_16
.L_loop_6:
    ldrh	r0, [r6, #12]
    add	r0, #8
    orr	r0, r5
    strh	r0, [r1, #0]
    add	r1, #2
    add	r2, #1
    cmp	r2, r3
    bcc	.L_loop_6
.L_skip_16:
    ldrh	r0, [r6, #12]
    add	r0, #9
    orr	r0, r5
    strh	r0, [r1, #0]
.L_skip_2:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
