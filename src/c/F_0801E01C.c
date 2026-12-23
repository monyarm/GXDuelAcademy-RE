#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

/* parameters: a card location and 1 to add it to Duelist.unk_2AAA or 0 to take it out */
void F_0801E01C(void) {
    u32 player = ACTION_PLAYER();
    s32 i, j;
    if (ActionQueue.current.params[1]) {
        s32 count = Duelist[player].unk_2AA8_7;
        if (count < 64) {
            Duelist[player].unk_2AAA[count] = ActionQueue.current.params[0];
            Duelist[player].unk_2AA8_7++;
        }
    } else {
        for (i = 0; i < (s32)Duelist[player].unk_2AA8_7; i++) {
            if (Duelist[player].unk_2AAA[i] == (u8)ActionQueue.current.params[0]) {
                Duelist[player].unk_2AA8_7 = (u8)(Duelist[player].unk_2AA8_7 - 1);
                for (j = i; j < (s32)Duelist[player].unk_2AA8_7; j++)
                    Duelist[player].unk_2AAA[j] = Duelist[player].unk_2AAA[j + 1];
                ActionQueue.running = 0;
                return;
            }
        }
    }
    ActionQueue.running = 0;
}
