.file "_F_080E089C.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    add	r7, r1, #0
    add	r4, r3, #0
    lsl	r2, r2, #16
    lsr	r6, r2, #16
.L_loop:
    add	r0, r4, #0
    movs	r1, #10	@ 0xa
    bl F_080F24A4
    ldr	r1, [pc, #36]
    add	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r1, r5, #0
    add	r2, r7, #0
    add	r3, r6, #0
    bl F_080DFB34
    sub	r5, r5, r0
    add	r0, r4, #0
    movs	r1, #10	@ 0xa
    bl F_080F240C
    add	r4, r0, #0
    cmp	r4, #0
    bne .L_loop
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
.L_pool:
    .word 0xffff824f
