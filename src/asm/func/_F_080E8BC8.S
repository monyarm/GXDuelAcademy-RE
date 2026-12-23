.file "_F_080E8BC8.S"
.thumb
F_080E8BC8:
    push	{r4, r5, lr}
    sub	sp, #4
    ldr	r0, =VRAM + 0x1900
    ldr	r1, =bg_title_logo_jp
    ldr	r2, =0x000024E0
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0xD800
    ldr	r1, =bg_title_logo_jp_map_0
    ldr	r5, =0x0000141E
    movs	r4, #199
    str	r4, [sp, #0]
    add	r2, r5, #0
    movs	r3, #0
    bl	CopyScreenMap
    ldr	r0, =PLTT + 0xC0
    ldr	r1, =bg_title_logo_jp_pal_0
    movs	r2, #128
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0xD000
    ldr	r1, =bg_title_logo_jp_map_1
    str	r4, [sp, #0]
    add	r2, r5, #0
    movs	r3, #0
    bl	CopyScreenMap
    add	sp, #4
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
