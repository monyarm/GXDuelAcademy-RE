#include "global.h"
#include "structs/ActionQueue.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "game/card_travel.h"
#include "structs/SaveData.h"

extern const u16 sine_table[];
u32 GetZonePositionLayout0(s32 player, s32 zone, s32 index);
u16 ShowCardLeaveLayout0(u8 screen);

/* the card stands: 16 x 32 and 8 x 32 pixels beside each other */
#define DRAW_CARD(frame)                                                                       \
    {                                                                                          \
        AddOamEntry(POSITION(x, y), OBJ_16x32, FRAME_TILE(face_up == 1 ? 57 : 54, frame));     \
        AddOamEntry(POSITION(x + 16, y), OBJ_8x32, FRAME_TILE(face_up == 1 ? 59 : 56, frame)); \
        DuelFieldState.flags |= FIELD_CARD_AT_BACK;                                            \
    }

static inline s16 Sine(u16 angle) {
    return sine_table[angle & 127];
}

/* 1 at the end */
s32 ShowCardTravelLayout0(void) {
    u32 from_player = DuelState.screen_from.player;
    s32 from_zone = DuelState.screen_from.zone;
    s32 from_index = DuelState.screen_from.index;
    u32 player = DuelState.screen_to.player;
    s32 zone = DuelState.screen_to.zone;
    s32 index = DuelState.screen_to.index;
    u32 face_up = DuelState.screen_to.face_up;
    u32 card = DuelState.screen_card;
    s32 done = 0;
    u32 position;
    u16 x, y;

    switch (DuelState.screen_substep) {
        case 0: {
            u8 frame;
            s32 height;

            GET_TRAVEL_FRAME(frame, card, player, zone, index)
            DuelFieldState.scratch = frame;
            position = GetZonePositionLayout0(player, zone, index);
            DuelFieldState.scratch_2 = position;
            DuelFieldState.scratch_3 = position >> 16;
            position = GetZonePositionLayout0(from_player, from_zone, from_index);
            x = position;
            y = position >> 16;
            DuelFieldState.scratch_2 -= x;
            height = DuelFieldState.scratch_3;
            height -= 16;
            DuelFieldState.scratch_3 = height - y;
            START_CARD_TRAVEL(
                zone, 1, 2,
                {
                    if (HAS_CARD) DRAW_CARD(frame)
                },
                {
                    if (HAS_CARD || zone == ZONE_HAND) DRAW_CARD(frame)
                })
            PlaySfx(SOUND_CARD_SLIDE);
            break;
        }
        case 1:
            if (ShowCardLeaveLayout0(ActionQueue.current.params[1] & 3)) {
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
                DuelFieldState.frames = 0;
            }
            break;
        case 2: {
            u16 angle, step;
            s32 height;

            if (DuelFieldState.scratch == CARD_FRAME_TOKEN && zone > ZONE_FIELD && zone <= ZONE_HAND) {
                DuelFieldState.frames = 0;
                return 1;
            }
            if (SAVE_ANIMATION_SPEED) angle = 0; /* has no effect */
            position = GetZonePositionLayout0(from_player, from_zone, from_index);
            x = position;
            y = position >> 16;
            do {
                if ((s16)DuelFieldState.scratch_3 <= 0) angle = 0;
                else y += DuelFieldState.scratch_3;
            } while (0);
            step = DuelFieldState.frames * 4;
            angle = (s16)DuelFieldState.scratch_3 > 0 ? step + 16 : step;
            height = 256 / (s16)DuelFieldState.scratch_3;
            if (height < 0) height = -height;
            y += (s16)-Sine(angle) / (s16)height;
            x += (s16)DuelFieldState.scratch_2 * DuelFieldState.frames / 12;
            DRAW_CARD(DuelFieldState.scratch)
            NEXT_TRAVEL_FRAME()
            break;
        }
        case 3:
            position = GetZonePositionLayout0(player, zone, index);
            x = position;
            y = position >> 16;
            DRAW_CARD(DuelFieldState.scratch)
            DuelState.screen_substep++;
            done = 1;
            KEEP_CURSOR_ON_CARD()
            break;
    }
    return done;
}
