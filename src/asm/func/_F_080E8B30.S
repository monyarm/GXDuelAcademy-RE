.file "_F_080E8B30.S"
.thumb
F_080E8B30:
.L_loop:
    push	{r4, r5, lr}
    sub	sp, #4
    ldr	r0, =VRAM + 0x1900
    ldr	r1, =bg_title_logo_en
.ifdef REGION_JP
    ldr	r2, =0x000020A0
.else
    movs	r2, #135
    lsl	r2, r2, #6
.endif
    bl	LoadDataInWordChuncks
    ldr	r0, =PLTT + 0xC0
    ldr	r1, =bg_title_logo_en_pal_0
    movs	r2, #128
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0xD800
    ldr	r1, =bg_title_logo_en_map_0
    ldr	r5, =0x0000141E
    movs	r4, #199
    str	r4, [sp, #0]
    add	r2, r5, #0
    movs	r3, #0
    bl	CopyScreenMap
    ldr	r0, =VRAM + 0xD000
    ldr	r1, =bg_title_logo_en_map_1
    str	r4, [sp, #0]
    add	r2, r5, #0
    movs	r3, #0
    bl	CopyScreenMap
.ifdef REGION_JP
    ldr	r0, =0x060039A0
.else
    ldr	r0, =VRAM + 0x3AC0
.endif
    ldr	r1, =bg_title_castle
    movs	r2, #150
    lsl	r2, r2, #6
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0xE800
    ldr	r1, =bg_title_castle_map_0
.ifdef REGION_JP
    movs	r2, #230
    lsl	r2, r2, #1
.else
    ldr	r2, =0x000001D5
.endif
    str	r2, [sp, #0]
    add	r2, r5, #0
    movs	r3, #0
    bl	CopyScreenMap
    add	sp, #4
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
