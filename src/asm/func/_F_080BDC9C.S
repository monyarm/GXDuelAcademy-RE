.file "_F_080BDC9C.S"
.thumb
F_080BDC9C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #0
    mov	r9, r1
    movs	r7, #0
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
    add	r2, #1
    mov	r8, r2
    cmp	r4, r5
    bge	.L_skip_3
    ldr	r2, =BaseMemoryAddr
.L_loop:
    ldr	r0, [r3, #0]
    add	r0, r6, r0
    ldr	r1, [r0, #0]
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    str	r2, [sp, #0]
    str	r3, [sp, #4]
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r2, [sp, #0]
    add	r1, r1, r2
    ldrh	r1, [r1, #4]
    lsr	r0, r1, #3
    lsl	r0, r0, #24
    ldr	r3, [sp, #4]
    cmp	r0, #0
    beq	.L_skip_4
    add	r0, r7, #1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
.L_skip_4:
    add	r4, #1
    cmp	r4, r5
    blt	.L_loop
.L_skip_3:
    mov	r1, r9
    add	r0, r1, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    mov	r2, r8
    cmp	r2, #4
    ble	.L_loop_2
    lsl	r0, r7, #5
    sub	r0, r0, r7
    lsl	r0, r0, #2
    add	r0, r0, r7
    lsl	r0, r0, #3
    mov	r1, r9
    bl	__divsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_skip_2:
    add	sp, #8
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
