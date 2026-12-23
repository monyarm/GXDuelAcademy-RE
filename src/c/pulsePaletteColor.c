#include "global.h"
#include "structs/TextState.h"

extern const u16 table_17EDD54[];

void PulsePaletteColor(u16 palette, u16 color, u16 time) {
    u16 *entry = (u16 *)&OBJ_PLTT + palette * 16;
    u16 step;

    entry += color;
    step = time % 14u;
    *entry = table_17EDD54[step];
}
