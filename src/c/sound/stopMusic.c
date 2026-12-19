#include "global.h"

extern u16 UnkRam_0200A1C0;

void StopMusic(void) {
    UnkRam_0200A1C0 = 65535;
    F_080F1D08();
}
