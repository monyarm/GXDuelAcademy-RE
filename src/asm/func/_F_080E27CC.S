.file "_F_080E27CC.S"
.thumb
    push	{r4, r5, r6, lr}
    mov	r6, r8
    push	{r6}
    movs	r4, #160
    lsl	r4, r4, #19
    ldr	r0, =ui_system_debug_font_pal
    mov	r8, r0
    add	r0, r4, #0
    mov	r1, r8
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06004000
    ldr	r6, =ui_system_debug_font
    add	r1, r6, #0
    movs	r2, #128
    bl	LoadDataInWordChuncks
    movs	r5, #0
    strh	r5, [r4, #0]
    ldr	r4, =0x05000200
    add	r0, r4, #0
    mov	r1, r8
    movs	r2, #32
.L_loop:
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06010000
    add	r1, r6, #0
    movs	r2, #128
    bl	LoadDataInWordChuncks
    strh	r5, [r4, #0]
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
