#include "global.h"
#include "structs/Dialogue.h"
#include "structs/SysState.h"

void F_080BB8C0(u32 position, u32, u32);

#define LOW_BYTE(halfword) (*(u8 *)&(halfword))

void DrawDialogueWindow(void) {
    struct Dialogue *list = SysState.dialogue;

    if (list)
        F_080BB8C0(HALFWORD(LOW_BYTE(list->position), HIGH_BYTE(list->position)) |
                       HALFWORD(LOW_BYTE(list->size), HIGH_BYTE(list->size)) << 16,
                   0, 0);
}
