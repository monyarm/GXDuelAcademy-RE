#include "global.h"

void ClearQuestionLine(void) {
    u16 *map = BG_MAP_CELL(14, 0, 7);
    u32 i;

    for (i = 0; i < 64; i++) *map++ = 0;
}
