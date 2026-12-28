.file "drawPackListInfo.S"
.thumb
DrawPackListInfo:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r0, =CardListData
    mov	r8, r0
    ldr	r0, =CardListHalf_chosen
    add	r0, r8
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    mov	sl, r0
    ldr	r1, =CardListScreen
    ldr	r0, =2 * CardListHalf_SIZE
    add	r0, r8
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r1, =CardListScreen_scroll
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r7, r0, #20
    movs	r2, #5
    mov	r9, r2
    ldr	r1, =PackOpening
    movs	r3, #189
    lsl	r3, r3, #5
    add	r0, r1, r3
    ldrb	r4, [r0, #0]
    cmp	r4, #46
    bhi	.L_skip
    lsl	r0, r4, #1
    movs	r2, #186
    lsl	r2, r2, #5
    add	r1, r1, r2
    add	r0, r0, r1
    ldrh	r4, [r0, #0]
    cmp	r4, #99
    bls	.L_skip_2
    ldr	r0, =0x00600010
    movs	r1, #129
    lsl	r1, r1, #7
    ldr	r2, =0x00003A78
    bl	AddOamEntry
    ldr	r0, =0x00600030
    movs	r1, #128
    lsl	r1, r1, #8
    ldr	r2, =0x00003A7C
    bl	AddOamEntry
    movs	r4, #100
.L_skip_2:
    movs	r5, #0
    movs	r6, #0
.L_loop:
    add	r0, r4, #0
    movs	r1, #10
    bl	__umodsi3
    add	r2, r0, #0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r0, #220
    sub	r0, r0, r6
    movs	r1, #128
    lsl	r1, r1, #11
    orr	r0, r1
    movs	r3, #163
    lsl	r3, r3, #2
    add	r2, r2, r3
    movs	r3, #240
    lsl	r3, r3, #7
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #0
    bl	AddOamEntry
    add	r0, r4, #0
    movs	r1, #10
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #0
    beq	.L_skip_3
    add	r6, #7
    add	r5, #1
    cmp	r5, #2
    ble	.L_loop
.L_skip_3:
    ldr	r0, =0x000400E5
    movs	r1, #128
    lsl	r1, r1, #7
    ldr	r2, =0x00007A96
    bl	AddOamEntry
.L_skip:
    ldr	r0, =SysState
    movs	r4, #254
    lsl	r4, r4, #1
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #4
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_return
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_scroll
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    mov	r9, r0
.L_skip_4:
    mov	r3, r9
    add	r2, r7, r3
    ldr	r1, =CardListData
    ldr	r4, =CardListHalf_chosen
    add	r0, r1, r4
    ldr	r0, [r0, #0]
    lsl	r3, r0, #12
    lsr	r0, r3, #24
    lsl	r0, r0, #1
    movs	r4, #150
    lsl	r4, r4, #5
    add	r1, r1, r4
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r2, r0
    ble	.L_skip_5
    lsr	r0, r3, #24
    lsl	r0, r0, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    sub	r0, r0, r7
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
.L_skip_5:
    mov	r0, r9
    cmp	r0, #0
    beq	.L_return
    mov	r2, sl
    lsl	r1, r2, #2
    add	r1, sl
    ldr	r3, =SaveData
    mov	sl, r3
    movs	r6, #128
    lsl	r6, r6, #14
    lsl	r4, r7, #1
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r7, r0, #5
    mov	r5, r9
.L_loop_2:
    add	r0, r4, r7
    ldr	r1, =CardListHalf_groups
    add	r1, r8
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    ldr	r0, =CardListHalf_count
    add	r0, r8
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bcs	.L_skip_6
    lsl	r0, r1, #2
    add	r0, r8
    ldr	r1, [r0, #0]
    lsl	r1, r1, #21
    lsr	r1, r1, #21
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, sl
    ldrh	r1, [r0, #4]
    lsr	r0, r1, #3
    lsl	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_6
    movs	r0, #64
    orr	r0, r6
    movs	r1, #128
    lsl	r1, r1, #7
    ldr	r2, =0x00003ABB
    bl	AddOamEntry
.L_skip_6:
    movs	r2, #128
    lsl	r2, r2, #13
    add	r6, r6, r2
    add	r4, #2
    sub	r5, #1
    cmp	r5, #0
    bne	.L_loop_2
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
