.file "_F_080C6B00.S"
.thumb
    push	{r4, lr}
    movs	r0, #0
    bl	GetCardCollectionCount
    add	r1, r0, #0
    ldr	r4, =PdaScreen
    lsl	r0, r1, #5
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r1
    lsl	r0, r0, #3
    ldr	r1, =card_total_number
    ldrh	r1, [r1, #0]
    bl	F_080F240C
    strh	r0, [r4, #12]
    bl	GetTimedDuelClearCount
    lsl	r1, r0, #2
    add	r1, r1, r0
    strh	r1, [r4, #14]
    movs	r0, #0
    movs	r1, #1
    bl	GetDuelStatByType
    strh	r0, [r4, #6]
    movs	r0, #0
    movs	r1, #2
    bl	GetDuelStatByType
    strh	r0, [r4, #8]
    movs	r0, #0
    movs	r1, #3
    bl	GetDuelStatByType
    strh	r0, [r4, #10]
    movs	r0, #224
    lsl	r0, r0, #19
    movs	r1, #128
    lsl	r1, r1, #3
    bl	FastClearMemory
    ldr	r0, =OBJ_VRAM + 0x61C0
    ldr	r1, =ui_pda_record_digits
    movs	r2, #11
    movs	r3, #2
    bl	F_080E3D74
    ldr	r0, =OBJ_PLTT + 0x100
    ldr	r1, =ui_pda_record_digits_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    bl	F_080C68AC
    bl	F_080C6A18
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
