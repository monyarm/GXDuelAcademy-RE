.file "_F_080C0FCC.S"
.thumb
F_080C0FCC:
    push	{r4, r5, r6, r7, lr}
    ldr	r7, =CardListData
    movs	r3, #0
    ldr	r1, =CardListHalf_unk_70BE_0
    add	r0, r7, r1
    b	.L_skip
    .ltorg
.L_loop_3:
    lsl	r0, r3, #2
    add	r5, r7, r0
    ldr	r1, [r5, #0]
    lsl	r0, r1, #13
    lsr	r2, r0, #24
    lsl	r1, r1, #11
    lsr	r0, r1, #30
    add	r6, r3, #1
    cmp	r2, r0
    ble	.L_skip_2
    sub	r4, r2, r0
    b	.L_skip_3
.L_loop:
    sub	r4, #1
.L_skip_3:
    cmp	r4, #0
    ble	.L_skip_4
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #1]
    lsl	r0, r0, #26
    lsr	r0, r0, #27
    ldr	r1, [r5, #0]
    lsl	r1, r1, #21
    lsr	r1, r1, #21
    bl	F_080E5EDC
    cmp	r0, #0
    bne	.L_loop
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_2:
    sub	r4, #1
.L_skip_4:
    cmp	r4, #0
    ble	.L_skip_5
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #1]
    lsl	r0, r0, #26
    lsr	r0, r0, #27
    ldr	r1, [r5, #0]
    lsl	r1, r1, #21
    lsr	r1, r1, #21
    bl	F_080E5D4C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_loop_2
.L_skip_5:
    ldr	r2, [r5, #0]
    lsl	r1, r2, #11
    lsr	r1, r1, #30
    lsl	r1, r1, #11
    ldr	r0, =0xFFF807FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r5, #0]
.L_skip_2:
    add	r3, r6, #0
    ldr	r2, =CardListHalf_unk_70BE_0
    add	r0, r7, r2
.L_skip:
    ldrh	r0, [r0, #0]
    cmp	r3, r0
    blt	.L_loop_3
    ldr	r0, =CardListData
    ldr	r1, =CardListHalf_unk_70C0_0
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #20
    bl	F_080C1654
    ldr	r2, =BaseMemoryAddr
    ldrb	r0, [r2, #1]
    lsl	r1, r0, #26
    lsr	r1, r1, #27
    lsl	r0, r1, #3
    add	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r1, =0x00004B08
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #25
    cmp	r0, #39
    bhi	.L_return
    ldr	r1, =UnkRam_02019DA8
    movs	r0, #2
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
