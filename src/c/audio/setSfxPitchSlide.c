#include "global.h"
#include "structs/SoundDriver.h"
void SetSfxPitchSlide(u32 start_pitch, u32 target_pitch, u32 frames) {
    SoundDriver.sfx_target_pitch = target_pitch;
    SoundDriver.sfx_pitch_step = Div(target_pitch - start_pitch, frames);
}
