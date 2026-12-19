.file "_F_080EEA64.S"
.thumb
F_080EEA64:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    movs	r0, #0
    mov	r8, r0
    ldr	r4, =SysState
    ldr	r1, =0x000001F3
    add	r7, r4, r1
    ldrb	r2, [r7, #0]
    lsr	r1, r2, #6
    movs	r3, #250
    lsl	r3, r3, #1
    add	r6, r4, r3
    movs	r5, #63
    add	r0, r5, #0
    ldrb	r2, [r6, #0]
    and	r0, r2
    lsl	r0, r0, #2
    orr	r0, r1
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #1
    bne	.L_skip_3
    ldr	r0, =UnkRam_03002ED0
    ldrh	r1, [r0, #40]
    movs	r3, #136
    lsl	r3, r3, #2
    add	r0, r4, r3
    strh	r1, [r0, #0]
    ldrb	r3, [r7, #0]
    lsr	r0, r3, #6
    add	r1, r5, #0
    ldrb	r2, [r6, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    movs	r2, #3
    and	r2, r1
    lsl	r2, r2, #6
    add	r0, r5, #0
    and	r0, r3
    orr	r0, r2
    strb	r0, [r7, #0]
    lsr	r1, r1, #2
    and	r1, r5
    movs	r0, #64
    neg	r0, r0
    ldrb	r3, [r6, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r6, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =MapScreen
    mov	r1, r8
    str	r1, [r0, #12]
    ldr	r2, =MapScreen_unk_1538
    add	r0, r0, r2
    ldr	r1, =F_0809FE48+1
    str	r1, [r0, #0]
    movs	r3, #249
    lsl	r3, r3, #1
    add	r2, r4, r3
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r2, #0]
    and	r0, r1
    add	r3, #142
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r2, =BaseMemoryAddr
    ldr	r0, =0x0000384C
    add	r2, r2, r0
    ldr	r0, =0xFFFFF000
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #6
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r2, #1
    mov	r8, r2
.L_skip_3:
    mov	r0, r8
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
