#include "global.h"
#include "structs/TimedDuelScreen.h"

void F_080EA7B8(u8 *map, u16 level);

/* the numbers of the five levels shown */
void F_080EA7DC(void) {
    u8 *map = (u8 *)&VRAM + 0x900;
    s32 i;

    for (i = 0; i < 5; i++) {
        F_080EA7B8(map, (TimedDuelScreen.first_entry + i) % TimedDuelScreen.entry_count);
        map += 0xC0;
    }
}
