#include "global.h"
#include "structs/Duelist.h"
#include "game/card.h"
#include "game/duel.h"

s32 Random(void);
extern const u16 ai_group_recycling_monsters[3];

u32 PickDiscardForAi(u32 unused, s32 except) {
    s32 best = 255;
    s32 rank = 999;
    s32 i;
    u32 j;
    u32 location;

    for (i = 0; i < Duelist[1].hand_count; i++) {
        u32 card;
        location = Duelist[1].hand[i];
        card = LOCATION_U8_CARD(location).card;
        for (j = 0; j < 3; j++) {
            if (card_number_to_id[card] == ai_group_recycling_monsters[j] && location != except &&
                rank > (s32)j) {
                rank = j;
                best = i;
            }
        }
    }
    if (best != 255) {
        best = Duelist[1].hand[best];
        return best;
    }
    switch (Duelist[1].hand_count) {
        case 0:
            return LOCATION_NONE;
        case 1:
            if (Duelist[1].hand[0] == except) return LOCATION_NONE;
            return Duelist[1].hand[0];
        case 2:
            if (Duelist[1].hand[0] == except) return Duelist[1].hand[1];
            return Duelist[1].hand[0];
    }
    while (1) {
        u32 place = Random() % Duelist[1].hand_count;
        u32 pick = Duelist[1].hand[place];

        if (pick != except) return pick;
    }
}
