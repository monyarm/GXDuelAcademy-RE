.file "_F_080BE32C.S"
.thumb
F_080BE32C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #4
    mov	r9, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #0
    mov	r8, r1
    cmp	r0, #47
    bls	.L_skip
    movs	r0, #0
    b	.L_skip_2
.L_skip:
    lsl	r1, r0, #4
    ldr	r0, =shop_pack_dorothy_s_gift_dir + 0x28
    add	r3, r1, r0
    movs	r2, #0
.L_loop_2:
    ldr	r0, [r3, #0]
    lsl	r1, r2, #3
    add	r0, r1, r0
    ldrh	r5, [r0, #4]
    movs	r4, #0
    add	r6, r1, #0
    add	r7, r2, #1
    cmp	r4, r5
    bge	.L_skip_3
.L_loop:
    ldr	r0, [r3, #0]
    add	r0, r6, r0
    ldr	r1, [r0, #0]
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    str	r3, [sp, #0]
    bl	CardIdToNumber
    mov	r2, r8
    add	r1, r2, #1
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r8, r1
    lsl	r2, r2, #1
    add	r2, r9
    strh	r0, [r2, #0]
    add	r4, #1
    ldr	r3, [sp, #0]
    cmp	r4, r5
    blt	.L_loop
.L_skip_3:
    add	r2, r7, #0
    cmp	r2, #4
    ble	.L_loop_2
    mov	r0, r8
.L_skip_2:
    add	sp, #4
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
