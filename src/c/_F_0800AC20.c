#include "global.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

s32 F_0808D060(u32);
struct DB
{
    u8 a;
    u8 b;
};

void RunBattlePhaseScreen(void) {
    if (F_0808D060(DUEL_FIELD->select.phase) != 0) {
        struct DB *p = (struct DB *)&DuelState;
        u32 mask = ~16;
        p->b &= mask;
    }
}
