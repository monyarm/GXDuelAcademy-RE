#include "global.h"

extern u16 (*const table_17D6FAC[])(const u16 *args);

s32 RunEventCommand(u32 opcode, const u16 *args) {
    return table_17D6FAC[opcode](args);
}
