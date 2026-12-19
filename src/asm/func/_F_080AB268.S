.file "_F_080AB268.S"
.thumb
F_080AB268:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    ldr	r0, =CARD_LIST_HALF_SIZE
    add	r1, r7, #0
    mul	r1, r0
    ldr	r0, =CardListData
    add	r1, r1, r0
    str	r1, [sp, #4]
    ldr	r0, =0x000070BE
    add	r1, r1, r0
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r1, [sp, #4]
    ldr	r3, =0x000070BC
    add	r2, r1, r3
    sub	r0, #16
    ldrb	r4, [r2, #0]
    and	r0, r4
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =BaseMemoryAddr
    lsl	r0, r6, #3
    add	r0, r0, r6
    lsl	r0, r0, #2
    add	r1, r0, r2
    ldr	r5, =0x00004B08
    add	r0, r1, r5
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    movs	r4, #0
    cmp	r0, #0
    beq	.L_skip
    mov	r9, r2
    movs	r0, #198
    add	r5, r6, #0
    mul	r5, r0
    ldr	r0, =0x00004B08
    add	r0, r0, r1
    mov	r8, r0
.L_loop:
    ldr	r0, =UnkRam_02003858 - BaseMemoryAddr
    add	r0, r9
    add	r0, r5, r0
    ldrh	r0, [r0, #0]
    str	r0, [sp, #0]
    movs	r0, #0
    movs	r1, #0
    movs	r2, #0
    add	r3, r7, #0
    bl	F_080AAD88
    add	r5, #2
    add	r4, #1
    mov	r1, r8
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #25
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop
.L_skip:
    movs	r4, #0
    ldr	r3, =BaseMemoryAddr
    lsl	r1, r6, #3
    add	r0, r1, r6
    lsl	r0, r0, #2
    add	r2, r0, r3
    ldr	r5, =0x00004B08
    add	r0, r2, r5
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #28
    mov	r9, r1
    cmp	r4, r0
    bge	.L_skip_2
    mov	sl, r3
    movs	r0, #198
    add	r5, r6, #0
    mul	r5, r0
    ldr	r0, =0x00004B08
    add	r0, r0, r2
    mov	r8, r0
.L_loop_2:
    ldr	r0, =UnkRam_02003E88 - BaseMemoryAddr
    add	r0, sl
    add	r0, r5, r0
    ldrh	r0, [r0, #0]
    str	r0, [sp, #0]
    movs	r0, #0
    movs	r1, #0
    movs	r2, #1
    add	r3, r7, #0
    bl	F_080AAD88
    add	r5, #2
    add	r4, #1
    mov	r1, r8
    ldrh	r1, [r1, #0]
    lsl	r0, r1, #21
    lsr	r0, r0, #28
    cmp	r4, r0
    blt	.L_loop_2
.L_skip_2:
    movs	r4, #0
    ldr	r2, =BaseMemoryAddr
    mov	r3, r9
    add	r0, r3, r6
    lsl	r0, r0, #2
    add	r1, r0, r2
    ldr	r5, =0x00004B08
    add	r0, r1, r5
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #25
    cmp	r4, r0
    bge	.L_skip_3
    mov	r8, r2
    movs	r0, #198
    add	r5, r6, #0
    mul	r5, r0
    ldr	r0, =0x00004B08
    add	r6, r1, r0
.L_loop_3:
    ldr	r0, =UnkRam_020044B8 - BaseMemoryAddr
    add	r0, r8
    add	r0, r5, r0
    ldrh	r0, [r0, #0]
    str	r0, [sp, #0]
    movs	r0, #0
    movs	r1, #0
    movs	r2, #0
    add	r3, r7, #0
    bl	F_080AAD88
    add	r5, #2
    add	r4, #1
    ldr	r0, [r6, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop_3
.L_skip_3:
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_180C_0
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #28
    add	r0, r7, #0
    bl	F_080AA968
    ldr	r2, [sp, #4]
    ldr	r3, =0x000070C0
    add	r0, r2, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r1, r0, #24
    add	r0, r1, #0
    lsl	r0, r0, #1
    ldr	r4, =0x000070A8
    add	r2, r2, r4
    add	r2, r2, r0
    ldrh	r2, [r2, #0]
    add	r0, r7, #0
    movs	r3, #0
    bl	F_080B7568
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
