#include "global.h"
#include "game/card_animation.h"
#include "structs/FieldPosition.h"

u32 GetCardAtPlace(u16 place);
enum CardFrame GetCardFrame(s32 location);
u16 PlaceToCursor(u16 place);
u8 ScrollViewToRow(u32 row);

/* first brings the zone into view; 1 at the end */
s32 ShowCardPutDownLayout2(void) {
    u32 player = DuelState.screen_to.player;
    u32 zone = DuelState.screen_to.zone;
    u32 index = DuelState.screen_to.index;
    u16 x = field_positions_7[player][zone + index].x;
    u16 y = field_positions_7[player][zone + index].y;

    if (player) {
        x -= 32;
        y -= 32;
    }
    if (FieldView.view == FIELD_VIEW_MIDDLE) {
        switch (player) {
            case 0:
                y += 32;
                break;
            case 1:
                y -= 48;
                break;
        }
    }
    switch (DuelState.screen_substep) {
        case 0: {
            u16 place = PLACE(player, zone, index);
            u8 view = ScrollViewToRow(CURSOR_ROW(PlaceToCursor(place)));
            u8 frame;

            if (view) FieldView.view = view;
            frame = GetCardFrame(GetCardAtPlace(place));
            LOAD_CARD_OBJECT(c, FIELD_CARDS_C_VANISH, 4, OBJ_TILE_PALETTE(0x1F0, FRAME_OBJ_PALETTE(frame)));
            CARD_OBJECT->reverse = 1;
            SET_CARD_OBJECT_SPEED();
            ObjAnimeSetAnim(CARD_OBJECT, 0, 0);
            DuelFieldState.frames = 0;
            if (FieldView.moving) DuelState.screen_substep = 1;
            else {
                DuelState.screen_substep = 2;
                PlaySfx(SOUND_CARD_ACTIVATE);
            }
            break;
        }
        case 1:
            if (!FieldView.moving) {
                DuelState.screen_substep++;
                PlaySfx(SOUND_CARD_ACTIVATE);
            }
            break;
        case 2:
            ObjAnimeDraw(CARD_OBJECT, POSITION(x, y), 0, 0);
            if (!(u16)ObjAnimeUpdate(CARD_OBJECT)) return 1;
            break;
    }
    return 0;
}
