.file "handBackEntryCounts.S"
.thumb
HandBackEntryCounts:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #4
    ldr	r3, =CardListData
    ldr	r2, =CardListParams
    ldr	r1, [r2, #0]
    lsl	r1, r1, #11
    ldrh	r4, [r2, #0]
    lsl	r0, r4, #21
    lsr	r1, r1, #22
    lsr	r0, r0, #22
    cmp	r1, r0
    bhi	.L_skip
    movs	r5, #0
    ldr	r1, =0x000070BE
    add	r0, r3, r1
    ldrh	r0, [r0, #0]
    cmp	r5, r0
    bge	.L_skip_2
    mov	r8, r2
    mov	r7, r8
    add	r7, #12
    add	r6, r3, #0
.L_loop:
    lsl	r0, r5, #2
    mov	r2, r8
    ldr	r4, [r2, #4]
    add	r4, r4, r0
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #4
    str	r3, [sp, #0]
    bl	LoadDataInWordChuncks
    ldrh	r0, [r7, #0]
    lsl	r1, r0, #5
    movs	r0, #31
    ldrh	r2, [r4, #2]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #2]
    add	r7, #2
    add	r6, #4
    add	r5, #1
    ldr	r3, [sp, #0]
    ldr	r4, =0x000070BE
    add	r0, r3, r4
    ldrh	r0, [r0, #0]
    cmp	r5, r0
    blt	.L_loop
.L_skip_2:
    ldr	r2, =CardListParams
    ldr	r1, =0x000070BE
    add	r0, r3, r1
    ldr	r1, =0x000003FF
    ldrh	r0, [r0, #0]
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFF801
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    b	.L_skip_3
    .ltorg
.L_skip:
    movs	r0, #0
.L_skip_3:
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
