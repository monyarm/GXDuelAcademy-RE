.file "costRedEyesBChick.S"
.thumb
CostRedEyesBChick:
    push	{lr}
    add	r1, r0, #0
    ldrb	r2, [r1, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrh	r1, [r1, #0]
    lsl	r2, r1, #23
    lsr	r1, r2, #24
    add	r2, r1, #0
    bl	F_08018518
    movs	r0, #1
    pop	{r1}
    bx	r1
