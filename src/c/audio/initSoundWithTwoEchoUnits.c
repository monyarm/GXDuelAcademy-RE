#include "global.h"
#include "structs/Mixer.h"

void InitSoundWithTwoEchoUnits(s32 code, s32 unused, s8 *echo_buffer) {
    InitSoundDriver();
    InitTwoEchoUnits(echo_buffer);
}
