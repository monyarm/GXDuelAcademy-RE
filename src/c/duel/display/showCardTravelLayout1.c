#include "global.h"
#include "structs/ActionQueue.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "game/card_travel.h"

u32 GetZonePositionLayout1(s32 player, s32 zone, s32 index);
u16 ShowCardLeaveLayout1(u8 screen);

#define DRAW_CARD(frame, scale_rotation)                                                           \
    AddRotatedOamEntry(POSITION(x, y + 512), OBJ_16x32, FRAME_TILE(face_up == 1 ? 58 : 56, frame), \
                       scale_rotation);

#define SHOW_CARD(visible, frame, scale_rotation) \
    if (visible) DRAW_CARD(frame, scale_rotation) \
    DuelFieldState.flags |= FIELD_CARD_AT_BACK;

/* 1 at the end */
s32 ShowCardTravelLayout1(void) {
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
            u8 frame;

            GET_TRAVEL_FRAME(frame, card, player, zone, index)
            DuelFieldState.scratch = frame;
            GET_POSITION(GetZonePositionLayout1(player, zone, index));
            DuelFieldState.scratch_2 = position;
            DuelFieldState.scratch_3 = position >> 16;
            position = GetZonePositionLayout1(from_player, from_zone, from_index);
            x = position;
            y = position >> 16;
            DuelFieldState.scratch_2 -= x;
            DuelFieldState.scratch_3 -= y;
            rotation = 0;
            if (from_defense) {
                rotation = 32;
                if (from_player) rotation = 96;
            }
            START_CARD_TRAVEL(zone, 1, 2, SHOW_CARD(HAS_CARD, frame, SCALE_ROTATION(256, rotation)),
                              SHOW_CARD(HAS_CARD || zone == ZONE_HAND, frame, SCALE_ROTATION(256, rotation)))
            PlaySfx(SOUND_CARD_SLIDE);
            break;
        }
        case 1:
            if (ShowCardLeaveLayout1(ActionQueue.current.params[1] & 3)) {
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
            }
            break;
        case 2: {
            s32 dx, dy, scale, turns;
            u16 frames;

            if (DuelFieldState.scratch == CARD_FRAME_TOKEN && zone > ZONE_FIELD && zone <= ZONE_HAND) {
                DuelFieldState.frames = 0;
                return 1;
            }
            position = GetZonePositionLayout1(from_player, from_zone, from_index);
            x = position;
            y = position >> 16;
            dx = (s16)DuelFieldState.scratch_2 * DuelFieldState.frames / 12;
            dy = (s16)DuelFieldState.scratch_3 * DuelFieldState.frames / 12;
            frames = DuelFieldState.frames;
            turns = 0;
            if (frames > 5) frames = 11 - frames;
            rotation = player ? 64 : 0;
            if (from_defense != defense) {
                if (from_defense) rotation += 32;
                turns = 1;
            }
            /* smaller half way */
            scale = frames * 170 / 6;
            scale = 256 - scale;
            x += dx;
            y += dy;
            DRAW_CARD(DuelFieldState.scratch,
                      SCALE_ROTATION(scale, turns ? rotation + DuelFieldState.frames * 32 / 12 : rotation))
            DuelFieldState.flags |= FIELD_CARD_AT_BACK;
            NEXT_TRAVEL_FRAME()
            break;
        }
        case 3:
            GET_POSITION(GetZonePositionLayout1(player, zone, index));
            x = position;
            y = position >> 16;
            rotation = player ? 64 : 0;
            if (defense) rotation += 32;
            DRAW_CARD(DuelFieldState.scratch, SCALE_ROTATION(256, rotation))
            DuelFieldState.flags |= FIELD_CARD_AT_BACK;
            DuelState.screen_substep++;
            done = 1;
            KEEP_CURSOR_ON_CARD()
            break;
    }
    return done;
}
