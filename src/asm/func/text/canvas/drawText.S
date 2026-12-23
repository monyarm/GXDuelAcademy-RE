.file "drawText.S"
.thumb
DrawText:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #24
    add	r4, r3, #0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	sl, r2
    ldr	r3, .L_pool_1
    ldr	r5, .L_pool_2
    ldrb	r6, [r5, #8]
    lsl	r2, r6, #30
    lsr	r2, r2, #31
    lsl	r2, r2, #2
    add	r2, r2, r3
    ldr	r2, [r2, #0]
    str	r2, [sp, #0]
    mov	r8, r0
    mov	r9, r1
    str	r0, [sp, #4]
    str	r4, [sp, #8]
    movs	r0, #63	@ 0x3f
    ldrh	r1, [r5, #12]
    and	r0, r1
    strh	r0, [r5, #12]
    ldr	r0, .L_pool_3
    ldrh	r2, [r5, #14]
    and	r0, r2
    strh	r0, [r5, #14]
    b	.L_loop_test
.L_poolA:
.L_pool_1:
    .word font_desc_height
.L_poolA_2:
.L_pool_2:
    .word TextState
.L_poolA_3:
.L_pool_3:
    .word 0xFFFFFC00
.L_loop_body:
    lsl	r0, r0, #24
    cmp	r0, #0
    blt	.L_neg2
    ldrb	r2, [r4, #0]
    add	r1, r2, #0
    b	.L_pack
.L_neg2:
    ldrb	r0, [r4, #0]
    lsl	r1, r0, #8
    ldrb	r3, [r4, #1]
    orr	r1, r3
    add	r2, r0, #0
.L_pack:
    str	r1, [sp, #12]
    movs	r0, #0
    ldrsb	r0, [r4, r0]
    ldrb	r1, [r4, #0]
    cmp	r0, #0
    blt	.L_neg3
    movs	r0, #1
    ldrsb	r0, [r4, r0]
    cmp	r0, #0
    blt	.L_neg4
    ldrb	r0, [r4, #1]
    b	.L_width
.L_neg4:
    ldrb	r5, [r4, #1]
    lsl	r0, r5, #8
    ldrb	r6, [r4, #2]
    orr	r0, r6
    b	.L_width
.L_neg3:
    movs	r0, #2
    ldrsb	r0, [r4, r0]
    cmp	r0, #0
    blt	.L_neg5
    ldrb	r0, [r4, #2]
    b	.L_width
.L_neg5:
    ldrb	r3, [r4, #2]
    lsl	r0, r3, #8
    ldrb	r5, [r4, #3]
    orr	r0, r5
.L_width:
    add	r6, r0, #0
    add	r0, r2, #0
    cmp	r0, #10
    beq	.L_spec
    cmp	r0, #10
    bgt	.L_gt10
    cmp	r0, #9
    beq	.L_wrap
    b	.L_ctl
.L_gt10:
    cmp	r2, #13
    beq	.L_spec
    cmp	r2, #64	@ 0x40
    beq	.L_digit
    b	.L_ctl
.L_spec:
    ldr	r6, [sp, #4]
    mov	r8, r6
    ldr	r1, .L_pool_4
    ldrb	r1, [r1, #15]
    lsl	r0, r1, #25
    lsr	r0, r0, #27
    ldr	r2, [sp, #0]
    add	r0, r2, r0
    add	r9, r0
    b	.L_wrap
.L_poolB:
.L_pool_4:
    .word TextState
.L_digit:
    cmp	r6, #57	@ 0x39
    bgt	.L_wrap
    cmp	r6, #48	@ 0x30
    blt	.L_wrap
    ldr	r3, .L_pool_5
    add	r0, r3, #0
    mov	r5, sl
    and	r5, r0
    movs	r0, #15
    and	r0, r6
    orr	r5, r0
    mov	sl, r5
    add	r4, #1
.L_wrap:
    add	r4, #1
    b	.L_loop_test
    .hword 0x0000 @ pad to align pool
.L_poolC:
.L_pool_5:
    .word 0x0000FFF0
.L_ctl:
    lsl	r0, r1, #24
    cmp	r0, #0
    blt	.L_ctl_neg
    ldr	r1, .L_pool_6
    ldrb	r1, [r1, #8]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    add	r0, #5
    b	.L_ctl_common
    .hword 0x0000 @ pad to align pool
.L_poolD:
.L_pool_6:
    .word TextState
.L_ctl_neg:
    movs	r0, #2
    ldr	r2, .L_pool_7
    ldrb	r2, [r2, #8]
    and	r0, r2
    add	r0, #10
.L_ctl_common:
    str	r0, [sp, #16]
    ldr	r5, .L_pool_7
    movs	r0, #1
    ldrb	r3, [r5, #16]
    and	r0, r3
    cmp	r0, #0
    bne	.L_wrap_branch
    b	.L_1c0
.L_wrap_branch:
    movs	r0, #0
    str	r0, [sp, #20]
    movs	r0, #0
    ldrsb	r0, [r4, r0]
    cmp	r0, #0
    blt	.L_100
    add	r0, r4, #0
    bl	GetAsciiWordLength
    add	r1, r0, #0
    ldrb	r5, [r5, #8]
    lsl	r0, r5, #30
    lsr	r0, r0, #31
    add	r0, #5
    mul	r1, r0
    b	.L_104
    .hword 0x0000 @ pad to align pool
.L_poolE:
.L_pool_7:
    .word TextState
.L_100:
    movs	r0, #2
    ldrb	r5, [r5, #8]
    and	r0, r5
    add	r1, r0, #0
    add	r1, #10
.L_104:
    ldr	r5, .L_pool_8
    ldrh	r2, [r5, #10]
    lsl	r0, r2, #20
    lsr	r0, r0, #22
    mov	r3, r8
    add	r7, r3, r1
    cmp	r7, r0
    ble	.L_108
    movs	r0, #1
    str	r0, [sp, #20]
.L_108:
    ldr	r1, [sp, #12]
    cmp	r1, #128	@ 0x80
    bls	.L_120
    add	r0, r1, #0
    bl	IsLineEndForbidden
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_120
    ldrb	r2, [r5, #8]
    lsl	r0, r2, #30
    lsr	r0, r0, #31
    add	r0, #5
    cmp	r6, #128	@ 0x80
    bls	.L_114
    lsl	r0, r0, #1
.L_114:
    add	r1, r7, r0
    ldrh	r5, [r5, #10]
    lsl	r0, r5, #20
    lsr	r0, r0, #22
    cmp	r1, r0
    ble	.L_120
    movs	r3, #1
    str	r3, [sp, #20]
.L_120:
    add	r3, r6, #0
    movs	r0, #0
    ldrsb	r0, [r4, r0]
    movs	r5, #1
    cmp	r0, #0
    bge	.L_124
    movs	r5, #2
.L_124:
    add	r2, r4, r5
    b	.L_130
.L_poolF:
.L_pool_8:
    .word TextState
.L_128:
    add	r0, r4, r5
    movs	r1, #0
    ldrsb	r1, [r0, r1]
    add	r2, r0, #0
    cmp	r1, #0
    blt	.L_12c
    ldrb	r0, [r2, #0]
    b	.L_130a
.L_12c:
    ldrb	r6, [r2, #0]
    lsl	r0, r6, #8
    ldrb	r1, [r2, #1]
    orr	r0, r1
.L_130a:
    add	r3, r0, #0
.L_130:
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_140
    movs	r0, #0
    cmp	r3, #13
    beq	.L_134
    cmp	r3, #13
    ble	.L_13a
    cmp	r3, #64	@ 0x40
    bne	.L_13e
    add	r5, #2
    b	.L_13c
.L_13a:
    cmp	r3, #10
    bgt	.L_13e
    cmp	r3, #9
    blt	.L_13e
.L_134:
    add	r5, #1
    b	.L_13c
.L_13e:
    movs	r0, #1
.L_13c:
    cmp	r0, #1
    bne	.L_128
.L_140:
    cmp	r3, #128	@ 0x80
    bls	.L_150
    movs	r1, #2
    ldr	r2, .L_pool_9
    ldrb	r2, [r2, #8]
    and	r1, r2
    add	r1, #10
    add	r1, r7, r1
    ldr	r5, .L_pool_9
    ldrh	r5, [r5, #10]
    lsl	r0, r5, #20
    lsr	r0, r0, #22
    cmp	r1, r0
    ble	.L_150
    add	r0, r3, #0
    bl	IsLineStartForbidden
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_150
    movs	r6, #1
    str	r6, [sp, #20]
.L_150:
    ldr	r0, [sp, #20]
    cmp	r0, #0
    beq	.L_160
    ldr	r1, [sp, #4]
    mov	r8, r1
    ldr	r2, .L_pool_9
    ldrb	r2, [r2, #15]
    lsl	r0, r2, #25
    lsr	r0, r0, #27
    ldr	r3, [sp, #0]
    add	r0, r3, r0
    add	r9, r0
.L_160:
    ldr	r5, [sp, #4]
    cmp	r8, r5
    bne	.L_1c0
.L_160b:
    movs	r1, #0
    ldrb	r6, [r4, #0]
    cmp	r6, #32
    bne	.L_164
.L_162:
    add	r4, #1
    ldrb	r0, [r4, #0]
    cmp	r0, #32
    beq	.L_162
.L_164:
    ldrb	r0, [r4, #0]
    cmp	r0, #13
    beq	.L_168
    cmp	r0, #13
    bgt	.L_16c
    cmp	r0, #10
    bgt	.L_16e
    cmp	r0, #9
    blt	.L_16e
    b	.L_168
    .hword 0x0000 @ pad to align pool
.L_poolG:
.L_pool_9:
    .word TextState
.L_16c:
    cmp	r0, #64	@ 0x40
    bne	.L_16e
.L_168:
    movs	r1, #1
.L_16e:
    cmp	r1, #1
    beq	.L_loop_test
.L_1c0:
    mov	r1, sl
    lsr	r0, r1, #8
    movs	r1, #16
    and	r0, r1
    cmp	r0, #0
    beq	.L_1d6
    movs	r0, #15
    mov	r2, sl
    and	r0, r2
    cmp	r0, #6
    bhi	.L_1d6
    ldr	r3, .L_pool_10
    add	r0, r3, #0
    mov	r3, sl
    and	r3, r0
    movs	r0, #8
    orr	r3, r0
    movs	r0, #0
    ldrsb	r0, [r4, r0]
    cmp	r0, #0
    blt	.L_1d4
    ldrb	r0, [r4, #0]
    mov	r1, r8
    add	r1, #1
    mov	r2, r9
    add	r2, #1
    bl	DrawAsciiGlyph
    b	.L_1d6
.L_poolH:
.L_pool_10:
    .word 0x0000FFF7
.L_1d4:
    mov	r1, r8
    add	r1, #1
    mov	r2, r9
    add	r2, #1
    ldr	r0, [sp, #12]
    bl	DrawSjisGlyph
.L_1d6:
    movs	r0, #0
    ldrsb	r0, [r4, r0]
    cmp	r0, #0
    blt	.L_1da
    ldrb	r0, [r4, #0]
    mov	r1, r8
    mov	r2, r9
    mov	r3, sl
    bl	DrawAsciiGlyph
    add	r4, #1
    b	.L_1de
.L_1da:
    ldr	r0, [sp, #12]
    mov	r1, r8
    mov	r2, r9
    mov	r3, sl
    bl	DrawSjisGlyph
    add	r4, #2
.L_1de:
    ldr	r5, .L_pool_11
    ldrh	r2, [r5, #12]
    lsr	r0, r2, #6
    ldr	r3, [sp, #16]
    add	r3, r8
    cmp	r0, r3
    bge	.L_1e2
    lsl	r1, r3, #6
    movs	r0, #63	@ 0x3f
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #12]
.L_1e2:
    ldrh	r2, [r5, #14]
    lsl	r0, r2, #22
    lsr	r0, r0, #22
    ldr	r1, [sp, #0]
    add	r1, r9
    cmp	r0, r1
    bge	.L_1e8
    ldr	r6, .L_pool_12
    add	r0, r6, #0
    and	r1, r0
    ldr	r6, .L_pool_13
    add	r0, r6, #0
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #14]
.L_1e8:
    mov	r8, r3
.L_loop_test:
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_exit
    b	.L_loop_body
.L_exit:
    ldr	r1, [sp, #8]
    sub	r0, r4, r1
    add	sp, #24
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
.L_poolI:
.L_pool_11:
    .word TextState
.L_poolI_2:
.L_pool_12:
    .word 0x000003FF
.L_poolI_3:
.L_pool_13:
    .word 0xFFFFFC00
