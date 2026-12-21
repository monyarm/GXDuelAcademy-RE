#include "global.h"
#include "structs/SoundDriver.h"
void F_080F1130(u32 a0, u32 a1, u32 a2) {
    SoundDriver.unk_370 = a1;
    SoundDriver.unk_372 = Div(a1 - a0, a2);
}
