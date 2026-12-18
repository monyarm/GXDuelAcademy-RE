.file "_F_080C29F4.S"
.thumb
F_080C29F4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r0, =UnkRam_0203B710
    movs	r1, #7
    ldrb	r2, [r0, #3]
    and	r1, r2
    strb	r1, [r0, #3]
    movs	r1, #8
    neg	r1, r1
    ldrb	r3, [r0, #4]
    and	r1, r3
    strb	r1, [r0, #4]
    movs	r4, #0
    mov	r9, r4
    mov	r8, r0
.L_loop:
    ldr	r1, =table_17F322C
    mov	r2, r9
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldrh	r5, [r0, #0]
    movs	r3, #0
    mov	sl, r3
    ldr	r1, =BaseMemoryAddr
    lsl	r0, r5, #1
    add	r0, r0, r5
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r4, =0x00004CEC
    add	r0, r0, r4
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #30
    cmp	r0, #0
    bge	.L_skip
    lsl	r0, r1, #29
    cmp	r0, #0
    bge	.L_skip
    mov	r0, r8
    ldrb	r4, [r0, #3]
    lsr	r0, r4, #3
    movs	r1, #7
    mov	r2, r8
    ldrb	r2, [r2, #4]
    and	r1, r2
    lsl	r1, r1, #5
    orr	r1, r0
    movs	r3, #1
    mov	r0, r9
    lsl	r3, r0
    orr	r1, r3
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    movs	r0, #31
    and	r2, r0
    lsl	r2, r2, #3
    movs	r0, #7
    and	r0, r4
    orr	r0, r2
    mov	r2, r8
    strb	r0, [r2, #3]
    lsr	r1, r1, #21
    movs	r4, #7
    and	r1, r4
    movs	r2, #8
    neg	r2, r2
    add	r0, r2, #0
    mov	r4, r8
    ldrb	r4, [r4, #4]
    and	r0, r4
    orr	r0, r1
    mov	r1, r8
    strb	r0, [r1, #4]
    ldrh	r2, [r1, #2]
    lsr	r0, r2, #3
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    orr	r0, r3
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #3
    ldr	r3, =0xFFFFF807
    and	r2, r3
    orr	r2, r0
    mov	r4, r8
    strh	r2, [r4, #2]
    add	r0, r5, #0
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    lsl	r0, r5, #1
    add	r0, r0, r5
    lsl	r0, r0, #2
    ldr	r1, =BaseMemoryAddr
    add	r0, r0, r1
    ldr	r2, =0x00004CEC
    add	r0, r0, r2
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #29
    cmp	r0, #0
    blt	.L_skip_3
    lsl	r0, r1, #30
    cmp	r0, #0
    bge	.L_skip_4
.L_skip_3:
    mov	r3, r8
    ldrh	r2, [r3, #2]
    lsr	r1, r2, #3
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    movs	r0, #1
    mov	r4, r9
    lsl	r0, r4
    orr	r1, r0
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #3
    ldr	r0, =0xFFFFF807
    and	r2, r0
    orr	r2, r1
    strh	r2, [r3, #2]
    add	r0, r5, #0
    b	.L_skip_5
    .ltorg
.L_skip_4:
    cmp	r5, #6
    bne	.L_skip_6
    movs	r0, #18
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_6
    mov	r3, r8
    ldrh	r2, [r3, #2]
    lsr	r1, r2, #3
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    mov	r4, r9
    lsl	r0, r4
    orr	r1, r0
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #3
    ldr	r0, =0xFFFFF807
    and	r2, r0
    orr	r2, r1
    strh	r2, [r3, #2]
    movs	r0, #6
.L_skip_5:
    bl	F_080C28F0
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    movs	r1, #2
    mov	sl, r1
    b	.L_skip_7
    .ltorg
.L_skip_6:
    movs	r0, #36
.L_skip_2:
    bl	F_080C28F0
    lsl	r0, r0, #16
    lsr	r7, r0, #16
.L_skip_7:
    mov	r0, r9
    cmp	r0, #0
    bge	.L_skip_8
    add	r0, #3
.L_skip_8:
    asr	r0, r0, #2
    lsl	r4, r0, #2
    mov	r2, r9
    sub	r4, r2, r4
    lsl	r4, r4, #19
    lsr	r4, r4, #16
    lsl	r5, r0, #3
    lsl	r0, r0, #19
    lsr	r0, r0, #11
    add	r0, r4, r0
    add	r0, #8
    lsl	r0, r0, #5
    ldr	r6, =OBJ_VRAM
    add	r0, r0, r6
    mov	r1, sl
    add	r2, r7, #0
    bl	F_080C2940
    add	r5, #4
    lsl	r5, r5, #16
    lsr	r5, r5, #11
    add	r4, r4, r5
    add	r4, #8
    lsl	r4, r4, #5
    add	r4, r4, r6
    mov	r1, sl
    add	r1, #1
    add	r0, r4, #0
    add	r2, r7, #0
    bl	F_080C2940
    movs	r3, #1
    add	r9, r3
    mov	r4, r9
    cmp	r4, #6
    bgt	.L_skip_9
    b	.L_loop
.L_skip_9:
    ldr	r0, =OBJ_PLTT + 0x40
    ldr	r1, =ui_pda_duelist_icons_gray_pal
    movs	r2, #144
    lsl	r2, r2, #1
    bl	LoadDataInWordChuncks
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
