#ifndef GAME_CARD_TRAVEL_H
#define GAME_CARD_TRAVEL_H

/* A card on its way from one place of the field to another (ShowCardTravelLayout0..2). DuelFieldState.scratch is the
   frame it is drawn with, scratch_2 and scratch_3 are the way it goes, in pixels. The macros use the functions'
   locals `position` and `done`. */

#include "audio_ids.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "game/save.h"
#include "structs/ActionQueue.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"

u32 GetCursorPlace(void);
u32 GetCardAtPlace(u32 place);
u32 GetPileCard(s32 player, s32 zone, s32 index);
s32 GetCardFrame(s32 location);

/* the frame a travelling card is drawn with; without a card, or in no zone, there is nothing to draw */
#define GET_TRAVEL_FRAME(frame, card, player, zone, index)                  \
    {                                                                       \
        u16 place = (player) << 7 | (zone) | (u8)(index) << 8;              \
                                                                            \
        switch (zone) {                                                     \
            case ZONE_MONSTER:                                              \
            case ZONE_SPELL_TRAP:                                           \
            case ZONE_FIELD:                                                \
            case ZONE_HAND:                                                 \
                frame = GetCardFrame(GetCardAtPlace(place));                \
                break;                                                      \
            case ZONE_FUSION_DECK:                                          \
            case ZONE_DECK:                                                 \
            case ZONE_GRAVEYARD:                                            \
            case ZONE_REMOVED:                                              \
                frame = GetCardFrame((u8)GetPileCard(player, zone, index)); \
                break;                                                      \
            default:                                                        \
                frame = 0;                                                  \
                break;                                                      \
        }                                                                   \
        if ((card) == 0) frame = CARD_FRAME_TOKEN;                          \
    }

#define HAS_CARD (DuelFieldState.scratch != CARD_FRAME_TOKEN)

/* the tile of a card's sprite in the colors of its frame */
#define FRAME_TILE(tile, frame) OBJ_TILE(tile, 1, (frame) == CARD_FRAME_TOKEN ? 0 : ((frame) & 15) + 1)

/* in its own block, which the register allocation of the original needs */
#define GET_POSITION(call) \
    do {                   \
        position = call;   \
    } while (0)

/* on its way to the Graveyard or out of play the card leaves the field first, unless the action says otherwise */
#define START_CARD_TRAVEL(zone, leave_step, travel_step, SHOW, SHOW_ELSEWHERE) \
    if ((zone) > ZONE_FUSION_DECK && (zone) != ZONE_HAND) {                    \
        switch (ActionQueue.current.params[1] & 3) {                           \
            case 1:                                                            \
            case 2:                                                            \
                DuelState.screen_substep = leave_step;                         \
                break;                                                         \
            default: {                                                         \
                SHOW                                                           \
            }                                                                  \
                DuelState.screen_substep = travel_step;                        \
                break;                                                         \
        }                                                                      \
    } else {                                                                   \
        SHOW_ELSEWHERE                                                         \
        DuelState.screen_substep = travel_step;                                \
    }                                                                          \
    DuelFieldState.step = 0;                                                   \
    DuelFieldState.frames = 0;

/* faster with the animation speed */
#define NEXT_TRAVEL_FRAME()                                  \
    {                                                        \
        s32 next = DuelFieldState.frames;                    \
                                                             \
        next++;                                              \
        DuelFieldState.frames = SAVE_ANIMATION_SPEED + next; \
        if (DuelFieldState.frames > 11) {                    \
            DuelFieldState.frames = 0;                       \
            DuelState.screen_substep++;                      \
        }                                                    \
    }

/* when the last card has left a hand the cursor was in, it goes to the row beside it */
#define KEEP_CURSOR_IN_HAND(player, step)                                                             \
    if (Duelist[player].hand_count) DuelFieldState.cursor_hand_card = Duelist[player].hand_count - 1; \
    else {                                                                                            \
        DuelFieldState.cursor_hand_card = 0;                                                          \
        DuelFieldState.cursor_row step;                                                               \
    }
#define KEEP_CURSOR_ON_CARD()                                                 \
    if ((DuelFieldState.cursor_row == 0 || DuelFieldState.cursor_row == 5) && \
        GetCardAtPlace(GetCursorPlace()) == LOCATION_NONE) {                  \
        switch (DuelFieldState.cursor_row) {                                  \
            case 0:                                                           \
                KEEP_CURSOR_IN_HAND(0, ++)                                    \
                break;                                                        \
            case 5:                                                           \
                KEEP_CURSOR_IN_HAND(1, --)                                    \
                break;                                                        \
        }                                                                     \
    }

#endif
