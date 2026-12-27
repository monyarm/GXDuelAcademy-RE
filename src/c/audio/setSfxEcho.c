// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

void StartSfx(void);
void StartRequestedSfx(void);

void SetSfxEcho(s32 echo_volume, s32 echo_delay) {
    struct SoundDriver *driver = &SoundDriver;

    if (echo_delay > 127) echo_delay = 127;
    driver->echo_delay = echo_delay;
    driver->echo_volume = echo_volume;
}

void StartSfxNow(void) {
    StartSfx();
    StartRequestedSfx();
}
