#include "global.h"
#include "structs/Mixer.h"

void F_080F1B5C(s32 index) {
    if (index < 0) {
        ClearEchoBuffer(0);
        ClearEchoBuffer(1);
        ClearEchoBuffer(2);
    } else {
        ClearEchoBuffer(index);
    }
}
