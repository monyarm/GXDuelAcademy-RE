.file "effectActivationGatekeeper.S"
.thumb
EffectActivationGatekeeper:
    push	{lr}
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    bl	CheckPlayerCanActivateEffects
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
