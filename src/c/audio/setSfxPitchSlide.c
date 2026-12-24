#include "global.h"
#include "structs/SoundDriver.h"
void SetSfxPitchSlide(u32 a0, u32 a1, u32 a2) {
    SoundDriver.sfx_target_pitch = a1;
    SoundDriver.sfx_pitch_step = Div(a1 - a0, a2);
}
