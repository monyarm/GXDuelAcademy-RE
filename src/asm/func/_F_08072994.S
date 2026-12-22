.file "_F_08072994.S"
.thumb
F_08072994:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r7, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r8, r1
    ldr	r2, =Duelist
    ldr	r1, =DUELIST_SIZE + Duelist_slots_used
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r4, r0, #25
    cmp	r4, r7
    ble	.L_skip
    lsl	r0, r4, #2
    add	r0, r0, r4
    lsl	r0, r0, #4
    ldr	r3, =0x00002ADC
    add	r1, r0, r3
    add	r6, r1, r2
    ldr	r1, =0x00002B2C
    add	r0, r0, r1
    add	r5, r0, r2
.L_loop:
    sub	r4, #1
    add	r0, r5, #0
    add	r1, r6, #0
    movs	r2, #80
    .ifdef REGION_JP
    .hword 0xF07F, 0xFDFA
    .else
    .hword 0xF07F, 0xFE6E   @ bl	0x80f26ac
    .endif
    sub	r6, #80
    sub	r5, #80
    cmp	r4, r7
    bgt	.L_loop
.L_skip:
    ldr	r4, =Duelist
    ldr	r0, =DUELIST_SIZE + Duelist_slots_used
    add	r3, r4, r0
    ldrb	r2, [r3, #0]
    lsl	r1, r2, #25
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    movs	r0, #128
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
    lsl	r1, r7, #2
    add	r1, r1, r7
    lsl	r1, r1, #4
    add	r1, r1, r4
    ldr	r3, =0x00002B2C
    add	r1, r1, r3
    ldr	r2, =0x00007FFF
    mov	r0, r8
    and	r2, r0
    ldr	r0, =0xFFFF8000
    ldrh	r3, [r1, #0]
    and	r0, r3
    orr	r0, r2
    strh	r0, [r1, #0]
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
