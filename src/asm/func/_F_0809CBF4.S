.file "_F_0809CBF4.S"
.thumb
F_0809CBF4:
    push	{r4, r5, r6, r7, lr}
    ldr	r6, =VRAM + 0xE000
    movs	r7, #128
    lsl	r7, r7, #1
    ldr	r5, =VRAM + 0xA000
    ldr	r4, =clock_day_icons
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =WeekDay - BaseMemoryAddr
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #7
    bl	__umodsi3
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    add	r1, r0, #4
    ldr	r2, [r0, #0]
    add	r0, r5, #0
    bl	LoadDataInWordChuncks
    movs	r0, #0
    movs	r1, #208
    lsl	r1, r1, #8
    add	r3, r1, #0
.L_loop_2:
    movs	r1, #0
    add	r2, r0, #1
.L_loop:
    add	r0, r7, #0
    orr	r0, r3
    strh	r0, [r6, #0]
    add	r6, #2
    add	r0, r7, #1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    add	r1, #1
    cmp	r1, #2
    bls	.L_loop
    add	r6, #58
    add	r0, r2, #0
    cmp	r0, #2
    bls	.L_loop_2
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
