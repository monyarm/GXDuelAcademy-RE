#include "global.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/FieldView.h"

void LoadArrivingCardAnimation(u16 card);
u32 GetPlacePositionLayout2(u32 cursor);
u32 PlaceToCursor(u32 place);
u8 ScrollViewToRow(u32 row);

/* first brings the place into view; 1 at the end */
s32 ShowCardArriveLayout2(u16 card) {
    u32 player = DuelState.screen_from.player;
    u32 zone = DuelState.screen_from.zone;
    u32 index = DuelState.screen_from.index;

    switch (DuelState.screen_step) {
        case 0: {
            u8 view;

            LoadArrivingCardAnimation(card);
            view =
                ScrollViewToRow((u16)PlaceToCursor(PLAYER_ZONE(player, PLACE_ZONE(zone)) | index << 8) >> 8);
            if (view) FieldView.view = view;
            if (FieldView.moving) DuelState.screen_step = 1;
            else DuelState.screen_step = 2;
            return 0;
        }
        case 1:
            if (!FieldView.moving) DuelState.screen_step++;
            return 0;
        case 2: {
            u32 position =
                GetPlacePositionLayout2(PlaceToCursor(PLAYER_ZONE(player, PLACE_ZONE(zone)) | index << 8));
            u16 x = position;
            u16 y = (position >> 16) + 8;

            ObjAnimeDraw(&DuelFieldState.objects[1], POSITION(x, y), 0, 0);
            if (!(u16)ObjAnimeUpdate(&DuelFieldState.objects[1])) DuelState.screen_step++;
            return 0;
        }
    }
    return 1;
}
