#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

/* AiWork lies behind DuelState */
struct AiDuelState
{
    u8 unk_0[0xE3E];
    u8 unk_E3E;
};

/* finds the opponent's strongest face-up monster for the attack cursor */
void F_08008624(void) {
    s32 i;
    u32 best, location, atk;

    DuelState.unk_63C = 0;
    for (i = 0; i < 15; i++) DuelState.unk_63E[i] |= 0xFF;
    best = 0;
    location = 0xFF;
    for (i = 0; i < 5; i++) {
        u8 at = DUEL_FIELD->select.field[1][i];

        if (at == LOCATION_NONE) continue;
        if (IS_TOKEN_SLOT_U32(LOCATION_SLOT(at))) continue;
        if (!LOCATION_U8_CARD(at).face_up) continue;
        atk = LOCATION_U8_CARD(at).atk;
        if (atk > best && LOCATION_U8_PLAYER(at) == 1) {
            best = atk;
            location = at;
        }
    }
    ((struct AiDuelState *)&DuelState)->unk_E3E = location;
    DuelState.unk_63E[8] = location;
}
