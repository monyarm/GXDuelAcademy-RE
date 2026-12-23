// compiler: agbcc
#include "global.h"
#include "structs/Mixer.h"

void SetEchoVolume(s32 index, s32 volume, s32 now) {
    struct EchoUnit *unit = &EchoUnits[index];
    if (unit->buffer == NULL) {
        unit->volume = 0;
        unit->next_volume = 0;
    } else {
        if (unit->next_volume != volume) {
            do {
                unit->next_volume = volume;
            } while (0);
        }
        if (now) {
            u8 value = unit->next_volume;
            unit->volume = value;
            if (index == 2) (unit - 1)->volume = value;
        }
    }
}
