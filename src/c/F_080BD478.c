#include "global.h"
#include "structs/Dialogue.h"
#include "structs/SysState.h"

void F_080BB8C0(u32 position, u32, u32);

#define LOW_BYTE(halfword) (*(u8 *)&(halfword))

void F_080BD478(void) {
    struct Dialogue *list = SysState.dialogue;

    if (list)
        F_080BB8C0((HIGH_BYTE(list->position) << 8 | LOW_BYTE(list->position)) |
                       (HIGH_BYTE(list->size) << 8 | LOW_BYTE(list->size)) << 16,
                   0, 0);
}
