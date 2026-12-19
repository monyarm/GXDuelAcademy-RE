.file "_F_08005BFC.S"
.thumb
F_08005BFC:
    ldr	r0, =SysState
    ldr	r1, =SysState_unk_20A
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #6
    bhi	.L_skip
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
.L_case:
    ldr	r2, =PlayerDuelData
    ldr	r1, =0x00002B14
    add	r0, r2, r1
    ldr	r1, [r0, #0]
    ldr	r0, =0x00001F3F
    cmp	r1, r0
    bls	.L_skip
    ldr	r1, =0x00002B1A
    add	r0, r2, r1
    ldrh	r0, [r0, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r0, =PlayerDuelData
    ldrh	r0, [r0, #20]
    lsl	r0, r0, #18
    b	.L_skip_3
    .ltorg
.L_case_3:
    ldr	r0, =PlayerDuelData
    ldr	r0, [r0, #20]
    lsl	r0, r0, #11
    b	.L_skip_3
    .ltorg
.L_case_4:
    ldr	r0, =PlayerDuelData
    ldr	r2, =0x00002B10
    add	r1, r0, r2
    add	r2, #4
    add	r0, r0, r2
    ldr	r1, [r1, #0]
    ldr	r0, [r0, #0]
    sub	r1, r1, r0
    ldr	r0, =0x00001F3F
    cmp	r1, r0
    bls	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r0, =PlayerDuelData
    ldrh	r0, [r0, #22]
    lsl	r0, r0, #20
    lsr	r0, r0, #25
    cmp	r0, #5
    bls	.L_skip
    movs	r0, #1
    b	.L_return
    .ltorg
.L_case_6:
    ldr	r0, =PlayerDuelData
    ldrb	r1, [r0, #23]
    lsr	r2, r1, #4
    movs	r1, #7
    ldrb	r0, [r0, #24]
    and	r1, r0
    lsl	r1, r1, #4
    orr	r1, r2
    cmp	r1, #4
    bls	.L_skip
    movs	r0, #1
    b	.L_return
    .ltorg
.L_case_7:
    ldr	r0, =PlayerDuelData
    ldrh	r0, [r0, #24]
    lsl	r0, r0, #22
.L_skip_3:
    lsr	r0, r0, #25
.L_skip_2:
    cmp	r0, #9
    bls	.L_skip
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    bx	lr
