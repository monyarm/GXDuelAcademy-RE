.file "_F_080C140C.S"
.thumb
    push	{r4, lr}
    ldr	r0, =0x05000220
    ldr	r1, =0x09514D40
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06016C00
    ldr	r1, =0x0945C958
    movs	r2, #12
    movs	r3, #5
    bl	F_080E3D74
    ldr	r0, =0x06015580
    ldr	r1, =0x0945D138
    movs	r2, #10
    movs	r3, #1
    bl	F_080E3D74
    ldr	r0, =0x05000280
    ldr	r1, =0x094592F8
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06010400
    ldr	r1, =0x09458978
    movs	r2, #19
    movs	r3, #4
    bl	F_080E3D74
    ldr	r0, =0x06015B00
    ldr	r1, =0x0945D278
    movs	r2, #5
    movs	r3, #2
    bl	F_080E3D74
    ldr	r0, =0x05000260
    ldr	r1, =0x09515840
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06015980
    ldr	r1, =0x09515540
    movs	r2, #12
    movs	r3, #2
    bl	F_080E3D74
    ldr	r0, =0x06016300
    ldr	r1, =ui_card_frame_small
    movs	r2, #8
    movs	r3, #8
    bl	F_080E3D74
.L_loop:
    ldr	r4, =0x05000200
    ldr	r1, =0x0944D1CC
    add	r0, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    movs	r0, #0
    strh	r0, [r4, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
