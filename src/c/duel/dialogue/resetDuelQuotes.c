#include "global.h"
#include "characters.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

/* the original also stores the location far behind DuelState, in the copy of the Duelists the AI keeps; nothing reads
   it there */
struct BehindDuelState
{
    u8 unused_0[0xE3E];
    u8 strongest_monster;
};

/* the duelists may say everything again; "direct attack" is for the opponent's strongest monster */
void ResetDuelQuotes(void) {
    s32 i;
    u32 best, location, atk;

    DuelState.shown_quotes = 0;
    for (i = 0; i < (s32)ARRAY_SIZE(DuelState.quote_cards); i++) DuelState.quote_cards[i] |= LOCATION_NONE;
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
    ((struct BehindDuelState *)&DuelState)->strongest_monster = location;
    DuelState.quote_cards[QUOTE_DIRECT_ATTACK] = location;
}
