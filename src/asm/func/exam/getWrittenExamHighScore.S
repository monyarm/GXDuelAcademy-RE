.file "getWrittenExamHighScore.S"
.thumb
GetWrittenExamHighScore:
    push	{r4, lr}
    movs	r3, #0
    movs	r2, #0
    ldr	r0, =BaseMemoryAddr
    ldr	r4, =0x00005E44
    add	r1, r0, r4
.L_loop:
    ldrb	r4, [r1, #0]
    lsl	r0, r4, #30
    cmp	r0, #0
    bge	.L_skip
    add	r3, #1
.L_skip:
    add	r1, #4
    add	r2, #1
    cmp	r2, #99
    bls	.L_loop
    add	r0, r3, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
