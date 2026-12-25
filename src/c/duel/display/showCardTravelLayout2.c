#include "global.h"
#include "structs/ActionQueue.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/FieldView.h"
#include "game/card_travel.h"
#include "game/field_view.h"

u32 GetZonePositionLayout2(s32 player, s32 zone, s32 index, u32 view);
u16 ShowCardLeaveLayout2(u8 screen);
u16 PlaceToCursor(u32 place);
u8 ScrollViewToRow(u8 row);
u32 ScrollFieldView(void);

#define DRAW_CARD(frame, scale_rotation)                                                               \
    AddRotatedOamEntry(POSITION(x - 4, y + 512), OBJ_32x32, FRAME_TILE(face_up == 1 ? 56 : 52, frame), \
                       scale_rotation);

#define SHOW_CARD(visible, frame, scale_rotation) \
    if (visible) DRAW_CARD(frame, scale_rotation) \
    DuelFieldState.flags |= FIELD_CARD_AT_BACK;

/* a place on the duel field, as FIELD_PLACE */
static inline u16 Place(u8 player, u8 zone, u8 index) {
    return PLACE(player, zone, index);
}

/* first brings the card into view, then scrolls with it; 1 at the end */
s32 ShowCardTravelLayout2(void) {
    u32 from_player = DuelState.screen_from.player;
    s32 from_zone = DuelState.screen_from.zone;
    s32 from_index = DuelState.screen_from.index;
    u32 from_defense = DuelState.screen_from.defense_position;
    u32 player = DuelState.screen_to.player;
    s32 zone = DuelState.screen_to.zone;
    s32 index = DuelState.screen_to.index;
    u32 face_up = DuelState.screen_to.face_up;
    u32 defense = DuelState.screen_to.defense_position;
    u32 card = DuelState.screen_card;
    s32 done = 0;
    u32 position;
    u16 x, y;
    s32 rotation; /* 128 is a full turn */

    switch (DuelState.screen_substep) {
        case 0: {
            u8 view = ScrollViewToRow(CURSOR_ROW(PlaceToCursor(Place(from_player, from_zone, from_index))));

            if (view) FieldView.view = view;
            if (FieldView.moving) DuelState.screen_substep = 1;
            else DuelState.screen_substep = 2;
            break;
        }
        case 1:
            if (ScrollFieldView()) DuelState.screen_substep++;
            break;
        case 2: {
            u8 frame;
            u8 view;
            s32 speed;

            GET_TRAVEL_FRAME(frame, card, player, zone, index)
            DuelFieldState.scratch = frame;
            view = ScrollViewToRow(CURSOR_ROW(PlaceToCursor(Place(player, zone, index))));
            speed = GetScrollSpeed();
            position = GetZonePositionLayout2(player, zone, index, FieldView.view);
            DuelFieldState.scratch_2 = position;
            DuelFieldState.scratch_3 = position >> 16;
            GET_POSITION(GetZonePositionLayout2(from_player, from_zone, from_index, FieldView.view));
            x = position;
            y = position >> 16;
            DuelFieldState.scratch_2 -= x;
            DuelFieldState.scratch_3 -= y;
            rotation = 0;
            if (from_defense) {
                rotation = 32;
                if (from_player) rotation = 96;
            }
            START_CARD_TRAVEL(zone, 3, 4, SHOW_CARD(HAS_CARD, frame, SCALE_ROTATION(256, rotation)),
                              SHOW_CARD(HAS_CARD, frame, SCALE_ROTATION(256, rotation)))
            if (FieldView.moving) {
                PLAN_VIEW_SCROLL(view, speed)
                FieldView.moving = 0;
            }
            PlaySfx(SOUND_CARD_SLIDE);
            break;
        }
        case 3:
            if (ShowCardLeaveLayout2(ActionQueue.current.params[1] & 3)) {
                u8 view;
                s32 speed;

                DuelFieldState.step = 0;
                DuelFieldState.show_step = 0;
                switch (ActionQueue.current.params[1] & 3) {
                    case 1:
                        DuelFieldState.frames = 0;
                        return 1;
                    case 2:
                        if (DuelFieldState.scratch == CARD_FRAME_TOKEN) {
                            DuelFieldState.frames = 0;
                            return 1;
                        }
                        DuelState.screen_substep++;
                        break;
                }
                view = ScrollViewToRow(CURSOR_ROW(PlaceToCursor(Place(player, zone, index))));
                speed = GetScrollSpeed();
                if (FieldView.moving) {
                    PLAN_VIEW_SCROLL(view, speed)
                    FieldView.moving = 0;
                }
            }
            break;
        case 4: {
            s32 speed, turns, dx, dy, scale;
            u16 frames;

            if (DuelFieldState.scratch == CARD_FRAME_TOKEN && zone > ZONE_FIELD && zone <= ZONE_HAND) {
                DuelFieldState.frames = 0;
                return 1;
            }
            GET_POSITION(GetZonePositionLayout2(from_player, from_zone, from_index, FieldView.view));
            x = position;
            y = position >> 16;
            speed = GetScrollSpeed();
            turns = 0;
            dx = (s16)DuelFieldState.scratch_2 * DuelFieldState.frames / 12;
            dy = (s16)DuelFieldState.scratch_3 * DuelFieldState.frames / 12;
            frames = DuelFieldState.frames;
            if (frames > 5) frames = 11 - frames;
            /* smaller half way */
            scale = frames * 170 / 6;
            scale = 256 - scale;
            rotation = player ? 64 : 0;
            if (from_defense != defense) {
                if (from_defense) rotation += 32;
                turns = 1;
            }
            x += dx;
            y += dy;
            DRAW_CARD(DuelFieldState.scratch,
                      SCALE_ROTATION(scale, turns ? rotation + DuelFieldState.frames * 32 / 12 : rotation))
            DuelFieldState.flags |= FIELD_CARD_AT_BACK;
            if (FieldView.far && speed == 4) speed = 8;
            if (FieldView.left) {
                if ((s16)FieldView.left < 0) {
                    FieldView.scroll -= speed;
                    FieldView.left += speed;
                    FieldView.frames++;
                } else {
                    FieldView.scroll += speed;
                    FieldView.left -= speed;
                    FieldView.frames--;
                }
            }
            NEXT_TRAVEL_FRAME()
            break;
        }
        case 5: {
            u8 view = ScrollViewToRow(CURSOR_ROW(PlaceToCursor(Place(player, zone, index))));

            if (view) FieldView.view = view;
            rotation = player ? 64 : 0;
            if (defense) rotation += 32;
            position = GetZonePositionLayout2(player, zone, index, FieldView.view);
            x = position;
            y = position >> 16;
            DRAW_CARD(DuelFieldState.scratch, SCALE_ROTATION(256, rotation))
            DuelFieldState.flags |= FIELD_CARD_AT_BACK;
            FieldView.moving = 0;
            DuelState.screen_substep++;
            done = 1;
            KEEP_CURSOR_ON_CARD()
            break;
        }
    }
    return done;
}
