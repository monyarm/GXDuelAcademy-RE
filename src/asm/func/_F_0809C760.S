.file "_F_0809C760.S"
.thumb
    push	{r4, lr}
    add	r4, r1, #0
    lsl	r0, r0, #5
    ldr	r1, =0x06010000
    add	r0, r0, r1
    ldr	r1, =ui_pda_mail_icon
    movs	r2, #4
    movs	r3, #2
    bl	F_080E3D74
    lsl	r4, r4, #5
    ldr	r0, =0x05000200
    add	r4, r4, r0
    ldr	r1, =ui_pda_mail_icon_pal
    add	r0, r4, #0
    movs	r2, #32
    bl	F_080E1CBC
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
