.file "hideOamEntriesInTileRange.S"
.thumb
HideOamEntriesInTileRange:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    ldr	r0, =SysState + SysState_obj_affine
    ldr	r0, [r0, #0]
    mov	r8, r0
    ldr	r0, =0x000003FF
    mov	ip, r0
    movs	r0, #0
    movs	r1, #0
    movs	r2, #192
    lsl	r2, r2, #4
    mov	r9, r2
    movs	r6, #127
.L_loop:
    mov	r7, r8
    add	r3, r7, r1
    mov	r2, ip
    ldrh	r7, [r3, #4]
    and	r2, r7
    cmp	r5, r2
    bhi	.L_skip
    cmp	r2, r4
    bhi	.L_skip
    strh	r0, [r3, #0]
    add	r3, #2
    strh	r0, [r3, #0]
    mov	r2, r9
    strh	r2, [r3, #2]
.L_skip:
    movs	r7, #224
    lsl	r7, r7, #19
    add	r3, r1, r7
    mov	r2, ip
    ldrh	r7, [r3, #4]
    and	r2, r7
    cmp	r5, r2
    bhi	.L_skip_2
    cmp	r2, r4
    bhi	.L_skip_2
    strh	r0, [r3, #0]
    add	r3, #2
    strh	r0, [r3, #0]
    mov	r2, r9
    strh	r2, [r3, #2]
.L_skip_2:
    add	r1, #8
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loop
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
