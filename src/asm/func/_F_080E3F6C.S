.file "_F_080E3F6C.S"
.thumb
F_080E3F6C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #4
    add	r3, r0, #0
    add	r6, r1, #0
    str	r3, [r6, #0]
    str	r3, [r6, #4]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r1, #64
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =OBJ_PLTT + 0x1E0
    add	r1, r3, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, [r6, #4]
    ldrh	r2, [r0, #32]
    add	r0, #34
    strh	r2, [r6, #14]
    lsl	r1, r2, #2
    add	r0, r0, r1
    str	r0, [r6, #4]
    ldrh	r1, [r6, #8]
    lsl	r0, r1, #5
    ldr	r4, =OBJ_VRAM
    add	r3, r0, r4
    mov	r8, r1
    movs	r7, #0
    cmp	r7, r2
    bcs	.L_skip
.L_loop:
    ldr	r1, [r6, #4]
    ldrh	r4, [r1, #0]
    add	r1, #2
    str	r1, [r6, #4]
    lsl	r5, r4, #5
    add	r0, r3, #0
    add	r2, r5, #0
    str	r3, [sp, #0]
    bl	LoadDataInWordChuncks
    ldr	r3, [sp, #0]
    add	r3, r3, r5
    ldr	r0, [r6, #4]
    add	r0, r0, r5
    str	r0, [r6, #4]
    add	r4, r8
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    mov	r8, r4
    add	r0, r7, #1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    ldrh	r0, [r6, #14]
    cmp	r7, r0
    bcc	.L_loop
.L_skip:
    ldr	r0, [r6, #4]
    ldrh	r1, [r0, #0]
    add	r0, #2
    str	r0, [r6, #4]
    movs	r0, #0
    strh	r1, [r6, #10]
    strh	r0, [r6, #12]
    add	r0, r6, #0
    bl	F_080E401C
    ldr	r0, =str_objanime_loadano_use_d_d_n
    ldrh	r1, [r6, #8]
    mov	r2, r8
    bl	Adds4RegistersInStackAndReturns
    bl	JustReturnsToo
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
