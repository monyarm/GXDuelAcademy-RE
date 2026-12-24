#include "global.h"
#include "game/duel.h"
#include "game/objanime.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"

void LoadArrivingCardAnimation(u16 card);
s32 GetPlacePoint(u32 cursor);
u32 PlaceToCursor(u32 place);

/* plays the animation of a card arriving at its place; returns 1 at the end */
s32 ShowCardArriveLayout0(u16 card) {
    u32 player = DuelState.screen_from.player;
    u32 zone = DuelState.screen_from.zone;
    u32 index = DuelState.screen_from.index;

    switch (DuelState.screen_step) {
        case 0:
            LoadArrivingCardAnimation(card);
            DuelState.screen_step++;
            break;
        case 1: {
            u32 position = GetPlacePoint(PlaceToCursor(player << 7 | zone | index << 8));
            u16 left = position;
            u32 x = left + 8;
            u32 y = (position >> 16) + 4;

            if (zone == ZONE_SPELL_TRAP && player == 0) x = left + 6;
            ObjAnimeDraw(&DuelFieldState.screen_object, x | y << 16, 0, 0);
            if (!ObjAnimeUpdate(&DuelFieldState.screen_object)) DuelState.screen_step++;
            break;
        }
        default:
            return 1;
    }
    return 0;
}
