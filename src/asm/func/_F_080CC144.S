.file "_F_080CC144.S"
.thumb
F_080CC144:
    push	{lr}
    movs	r1, #0
    sub	r0, #1
    cmp	r0, #24
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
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
    .word .L_case_11
    .word .L_case_12
    .word .L_case_13
    .word .L_case_14
    .word .L_case_15
    .word .L_case_16
    .word .L_case_17
    .word .L_case_18
    .word .L_case_19
    .word .L_case_20
    .word .L_case_21
    .word .L_case_22
    .word .L_case_23
    .word .L_case_24
    .word .L_case_25
.L_case:
    movs	r1, #250
    lsl	r1, r1, #1
    b	.L_skip_2
.L_case_2:
    ldr	r1, =0x000001F5
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    movs	r1, #251
    lsl	r1, r1, #1
    b	.L_skip_2
.L_case_4:
    ldr	r1, =0x000001F7
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    movs	r1, #252
    lsl	r1, r1, #1
    b	.L_skip_2
.L_case_6:
    ldr	r1, =0x000001F9
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_7:
    movs	r1, #253
    lsl	r1, r1, #1
    b	.L_skip_2
.L_case_8:
    ldr	r1, =0x000001FB
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_9:
    movs	r1, #254
    lsl	r1, r1, #1
    b	.L_skip_2
.L_case_10:
    ldr	r1, =0x000001FD
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_11:
    bl	GetPlayerRoom
    movs	r1, #255
    lsl	r1, r1, #1
    cmp	r0, #11
    bne	.L_skip_2
    movs	r1, #0
    b	.L_skip_2
.L_case_12:
    ldr	r1, =0x000001FF
    b	.L_skip_2
    .ltorg
.L_case_13:
    movs	r1, #128
    lsl	r1, r1, #2
    b	.L_skip_2
.L_case_14:
    ldr	r1, =0x00000201
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_15:
    ldr	r1, =0x00000202
    b	.L_skip_2
    .ltorg
.L_case_16:
    ldr	r1, =0x00000203
    b	.L_skip_2
    .ltorg
.L_case_17:
    bl	GetPlayerRoom
    movs	r1, #129
    lsl	r1, r1, #2
    cmp	r0, #17
    bne	.L_skip_2
    movs	r1, #0
    b	.L_skip_2
.L_case_18:
    ldr	r1, =0x00000205
    b	.L_skip_2
    .ltorg
.L_case_19:
    ldr	r1, =0x00000206
    b	.L_skip_2
    .ltorg
.L_case_20:
    bl	GetPlayerRoom
    ldr	r1, =0x00000207
    cmp	r0, #20
    bne	.L_skip_2
    movs	r1, #0
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_21:
    movs	r1, #130
    lsl	r1, r1, #2
    b	.L_skip_2
.L_case_22:
    ldr	r1, =0x00000209
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_23:
    ldr	r1, =0x0000020A
    b	.L_skip_2
    .ltorg
.L_case_24:
    ldr	r1, =0x0000020B
    b	.L_skip_2
    .ltorg
.L_case_25:
    movs	r1, #131
    lsl	r1, r1, #2
.L_skip_2:
    add	r0, r1, #0
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
