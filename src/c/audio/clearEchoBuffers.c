#include "global.h"
#include "structs/Mixer.h"

void ClearEchoBuffers(s32 index) {
    if (index < 0) {
        ClearEchoBuffer(0);
        ClearEchoBuffer(1);
        ClearEchoBuffer(2);
    } else {
        ClearEchoBuffer(index);
    }
}
