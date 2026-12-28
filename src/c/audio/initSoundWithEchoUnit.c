#include "global.h"
#include "structs/Mixer.h"

void InitSoundWithEchoUnit(s32 code, s32 unused, s8 *echo_buffer) {
    InitSoundDriver();
    InitEchoUnit(echo_buffer);
}
