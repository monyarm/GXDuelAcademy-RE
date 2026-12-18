.file "_F_08002334.S"
.thumb
F_08002334:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r5, r0, #0
    ldr	r0, [sp, #32]
    lsl	r1, r1, #16
    lsl	r2, r2, #16
    lsl	r3, r3, #16
    lsl	r0, r0, #16
    lsr	r1, r1, #15
    add	r5, r5, r1
    movs	r7, #0
    lsr	r4, r3, #17
    lsr	r1, r0, #20
    mov	ip, r1
    lsr	r2, r2, #14
    mov	r8, r2
    lsr	r3, r3, #11
    mov	r9, r3
    lsl	r0, r0, #8
    mov	sl, r0
.L_loop_2:
    movs	r3, #0
    add	r6, r5, #0
    add	r6, #64
.L_loop:
    lsl	r2, r3, #1
    add	r2, r2, r5
    add	r1, r4, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    strh	r1, [r2, #0]
    add	r0, r3, #1
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    cmp	r3, #9
    bls	.L_loop
    add	r5, r6, #0
    add	r0, r7, #1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    cmp	r7, #9
    bls	.L_loop_2
    mov	r4, ip
    lsl	r0, r4, #5
    movs	r1, #160
    lsl	r1, r1, #19
    add	r0, r0, r1
    ldr	r4, =token_pointer_table
    add	r4, r8
    ldr	r1, [r4, #0]
    movs	r2, #128
    bl	F_080E1CBC
    ldr	r5, =VRAM + 0x4000
    add	r5, r9
    ldr	r1, [r4, #0]
    add	r1, #128
    movs	r2, #200
    lsl	r2, r2, #5
    add	r0, r5, #0
    bl	F_080E1CBC
    movs	r7, #0
    ldr	r3, =0x00003F3F
    mov	r1, sl
    lsr	r0, r1, #24
    lsl	r1, r0, #8
    orr	r1, r0
    ldr	r2, =0x00000C7F
.L_loop_3:
    add	r0, r3, #0
    ldrh	r4, [r5, #0]
    and	r0, r4
    add	r0, r0, r1
    strh	r0, [r5, #0]
    add	r5, #2
    add	r0, r7, #1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    cmp	r7, r2
    bls	.L_loop_3
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
