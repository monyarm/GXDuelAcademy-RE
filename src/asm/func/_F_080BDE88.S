.file "_F_080BDE88.S"
.thumb
F_080BDE88:
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    ldr	r1, =BaseMemoryAddr
    ldr	r2, =0x00004CE8
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
    add	r2, r1, #0
    cmp	r0, #7
    bhi	.L_skip
    b	.L_skip_2
.L_skip:
    add	r0, r3, #0
    sub	r0, #12
    cmp	r0, #9
    bls	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
.L_case:
    ldr	r0, =0x00005FD8
    add	r1, r2, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    ldr	r1, =0x00004CE8
    add	r0, r2, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #6
    lsr	r1, r1, #21
    movs	r0, #1
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r0, =0x00006084
    add	r1, r2, r0
    movs	r3, #2
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
    b	.L_skip_2
.L_skip_9:
    ldr	r1, =0x00004CE8
    add	r0, r2, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #6
    lsr	r1, r1, #21
    add	r0, r3, #0
    b	.L_skip_8
    .ltorg
.L_case_3:
    ldr	r0, =0x00006074
    add	r1, r2, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    b	.L_skip_2
.L_skip_10:
    ldr	r1, =0x00004CE8
    add	r0, r2, r1
.L_skip_6:
    ldr	r1, [r0, #0]
    lsl	r1, r1, #6
    lsr	r1, r1, #21
    movs	r0, #4
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r0, =0x00005FE0
    add	r1, r2, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    b	.L_skip_2
.L_skip_11:
    ldr	r1, =0x00004CE8
    add	r0, r2, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #6
    lsr	r1, r1, #21
    movs	r0, #8
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r0, =0x00005FDC
    add	r1, r2, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r1, =0x00004CE8
    add	r0, r2, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #6
    lsr	r1, r1, #21
.L_skip_7:
    movs	r0, #16
    b	.L_skip_8
    .ltorg
.L_case_6:
    ldr	r0, =0x00006078
    add	r1, r2, r0
    movs	r3, #2
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r0, =0x00006094
    add	r1, r2, r0
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
.L_skip_12:
    ldr	r1, =0x00004CE8
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    movs	r1, #192
    lsl	r1, r1, #14
    and	r0, r1
    cmp	r0, r1
    bne	.L_skip_4
    b	.L_skip_2
    .ltorg
.L_case_7:
    ldr	r0, =0x00005FE4
    add	r1, r2, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r1, =0x00004CE8
    add	r0, r2, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #6
    lsr	r1, r1, #21
    movs	r0, #128
    b	.L_skip_8
    .ltorg
.L_case_8:
    ldr	r0, =0x00005FE4
    add	r1, r2, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r1, =0x00004CE8
    add	r0, r2, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #6
    lsr	r1, r1, #21
    movs	r0, #128
    lsl	r0, r0, #1
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_9:
    ldr	r0, =0x00005FE8
    add	r1, r2, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r1, =0x00004CE8
    add	r0, r2, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #6
    lsr	r1, r1, #21
    movs	r0, #128
    lsl	r0, r0, #2
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_10:
    ldr	r0, =0x00005FE8
    add	r1, r2, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r1, =0x00004CE8
    add	r0, r2, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #6
    lsr	r1, r1, #21
    movs	r0, #128
    lsl	r0, r0, #3
.L_skip_8:
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
.L_skip_2:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_return:
    bx	lr
