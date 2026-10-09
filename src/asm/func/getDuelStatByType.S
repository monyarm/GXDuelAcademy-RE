.file "getDuelStatByType.S"
.thumb
GetDuelStatByType:
    add	r2, r0, #0
    cmp	r2, #35
    bls	.L_skip
    movs	r2, #35
.L_skip:
    cmp	r1, #6
    bhi	.L_case_5
    lsl	r0, r1, #2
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
    .word .L_case_5
    .word .L_case_6
.L_case:
    ldr	r0, =BaseMemoryAddr
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r0, =0x00004CF6
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r0, =BaseMemoryAddr
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r2, =0x00004CF0
    add	r1, r1, r2
    ldrh	r0, [r1, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r0, =BaseMemoryAddr
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r3, =0x00004CF2
    add	r1, r1, r3
    ldrh	r0, [r1, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r0, =BaseMemoryAddr
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r0, =0x00004CF4
.L_skip_2:
    add	r1, r1, r0
    ldrh	r0, [r1, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    ldr	r0, =BaseMemoryAddr
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r3, =0x00004CF0
    add	r2, r1, r3
    add	r3, #2
    add	r0, r1, r3
    ldrh	r0, [r0, #0]
    ldrh	r2, [r2, #0]
    add	r0, r0, r2
    ldr	r2, =0x00004CF4
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    add	r0, r1, r0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    movs	r0, #0
.L_return:
    bx	lr
