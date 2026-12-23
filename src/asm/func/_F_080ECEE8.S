.file "_F_080ECEE8.S"
.thumb
F_080ECEE8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r4, =MapCharacterIcons
    movs	r5, #0
    movs	r6, #0
    movs	r7, #31
.L_loop:
    lsl	r1, r5, #20
    movs	r2, #128
    lsl	r2, r2, #13
    add	r1, r1, r2
    asr	r1, r1, #16
    movs	r2, #3
    and	r2, r5
    lsl	r2, r2, #2
    lsr	r0, r5, #2
    lsl	r0, r0, #6
    add	r0, #128
    add	r2, r2, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r0, #192
    neg	r0, r0
    bl	AllocateSprite
    str	r0, [r4, #0]
    movs	r1, #15
    ldrb	r2, [r0, #9]
    and	r1, r2
    strb	r1, [r0, #9]
    ldr	r1, [r4, #0]
    movs	r0, #128
    strh	r0, [r1, #10]
    ldr	r1, [r4, #0]
    movs	r0, #31
    ldrh	r2, [r1, #20]
    and	r0, r2
    strh	r0, [r1, #20]
    ldr	r2, [r4, #0]
    movs	r1, #96
    ldrh	r0, [r2, #20]
    and	r1, r0
    movs	r0, #7
    sub	r0, r0, r5
    lsl	r0, r0, #1
    add	r0, #2
    and	r0, r7
    orr	r1, r0
    strh	r1, [r2, #20]
    ldr	r1, [r4, #0]
    movs	r2, #128
    lsl	r2, r2, #2
    add	r0, r2, #0
    ldrh	r2, [r1, #12]
    orr	r0, r2
    strh	r0, [r1, #12]
    ldr	r1, [r4, #0]
    movs	r2, #128
    lsl	r2, r2, #6
    add	r0, r2, #0
    ldrh	r2, [r1, #12]
    orr	r0, r2
    strh	r0, [r1, #12]
    ldr	r1, [r4, #0]
    movs	r0, #16
    strh	r0, [r1, #4]
    ldr	r0, [r4, #0]
    strh	r6, [r0, #6]
    strh	r6, [r4, #6]
    strh	r6, [r4, #4]
    add	r4, #8
    add	r5, #1
    cmp	r5, #6
    bls	.L_loop
    ldr	r0, =OBJ_PLTT
    ldr	r1, =ui_pda_duelist_icons_pal
    movs	r2, #128
    lsl	r2, r2, #1
    bl	CopyData
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
