#include "global.h"
#include "structs/SysState.h"
#include "structs/Dialogue.h"

static inline u32 Clamp(u32 x, u32 low, u32 high) {
    if (x < low) x = low;
    if (x > high) x = high;
    return x;
}

/* 1 to 255 */
void DialogSetSpeed(u32 speed) {
    struct Dialogue *dialogue = SysState.dialogue;

    if (dialogue != NULL)
        dialogue->speed = TEXT_SPEED((u16)Clamp(speed, 1, 255), TEXT_SPEED_DUE(dialogue->speed));
}
