.file "_F_080D47C8.S"
.thumb
    push	{r4, lr}
    ldr	r0, =0x06015980
    ldr	r1, =0x09458458
    movs	r2, #10
    movs	r3, #2
    bl	F_080E3D74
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
    ldr	r0, =0x06014F00
    ldr	r1, =0x095350CC
    movs	r2, #5
    movs	r3, #3
    bl	F_080E3D74
    ldr	r0, =0x05000260
    ldr	r1, =ui_ui_elements_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06016300
    ldr	r1, =ui_card_frame_small
    movs	r2, #8
    movs	r3, #8
    bl	F_080E3D74
    ldr	r0, =0x05000240
    ldr	r1, =0x0945C938
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x050002E0
    ldr	r1, =0x09529E48
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06015180
    ldr	r4, =ui_ui_elements
    movs	r2, #160
    lsl	r2, r2, #1
    add	r1, r4, #0
    bl	LoadDataInWordChuncks
    ldr	r0, =0x060152C0
    movs	r1, #184
    lsl	r1, r1, #3
    add	r4, r4, r1
    add	r1, r4, #0
    movs	r2, #64
    bl	LoadDataInWordChuncks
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
    .ltorg
