.file "_F_0808C5F4.S"
.thumb
F_0808C5F4:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    ldr	r6, =ScreenWork
    add	r0, r6, #0
    movs	r1, #28
    bl	FastClearMemory
    ldr	r1, =0x00000FFF
    and	r1, r4
    ldr	r0, =~ScreenWork_unk_8_0_MASK
    ldrh	r2, [r6, #8]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #8]
    add	r0, r4, #0
    bl	F_0800F898
    str	r0, [r6, #12]
    str	r5, [r6, #16]
    add	r0, r4, #0
    bl	F_0800DB44
    cmp	r0, #0
    bne	.L_return
    ldr	r1, [r6, #12]
    ldr	r2, =~ScreenWork_unk_C_17_MASK
    and	r1, r2
    ldr	r0, [r6, #16]
    and	r0, r2
    ldr	r2, =0xFFFBFFFF
    and	r1, r2
    str	r1, [r6, #12]
    and	r0, r2
    str	r0, [r6, #16]
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
