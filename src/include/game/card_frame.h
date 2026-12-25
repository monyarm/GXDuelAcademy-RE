#ifndef GAME_CARD_FRAME_H
#define GAME_CARD_FRAME_H

#include "card_frames.h"
#include "game/card.h"
#include "structs/CardStats.h"

/* for EACH_TYPE_FRAME in a switch over a card's type */
#define RETURN_FRAME_OF_TYPE(NAME, name, scene) \
    case TYPE_##NAME:                           \
        return CARD_FRAME_##NAME;
#define SET_FRAME_OF_TYPE(NAME, name, scene) \
    case TYPE_##NAME:                        \
        frame = CARD_FRAME_##NAME;           \
        break;

/* the same by CARD_KIND: a monster's kind is its category */
#define SET_FRAME_BY_KIND(frame, stats)                                      \
    switch ((s32)CARD_KIND(stats)) {                                         \
        case CARD_KIND_SPELL:                                                \
        case CARD_KIND_TRAP:                                                 \
            frame = CARD_KIND(stats) - (CARD_KIND_SPELL - CARD_FRAME_SPELL); \
            break;                                                           \
        default:                                                             \
            frame = CARD_KIND(stats);                                        \
            break;                                                           \
    }

#define RETURN_FOR_TYPE(NAME, name, scene, OF_FRAME) \
    case TYPE_##NAME:                                \
        return OF_FRAME(name, scene);
#define RETURN_FOR_CATEGORY(NAME, name, scene, OF_FRAME) \
    case CATEGORY_##NAME:                                \
        return OF_FRAME(name, scene);
#define FOR_OTHERS(NAME, name, scene, OF_FRAME) OF_FRAME(name, scene)

/* what belongs to the frame of a card, OF_FRAME(name, scene) */
#define DEFINE_GET_FOR_CARD_FRAME(type, Function, OF_FRAME)                                        \
    const type *Function(u16 card) {                                                               \
        s32 stats = card_stats[card];                                                              \
                                                                                                   \
        switch (CARD_STATS_RACE(stats)) { EACH_TYPE_FRAME_REVERSED(RETURN_FOR_TYPE, OF_FRAME) }    \
        switch (CARD_STATS_CATEGORY(stats)) { EACH_CATEGORY_FRAME(RETURN_FOR_CATEGORY, OF_FRAME) } \
        return DEFAULT_CATEGORY_FRAME(FOR_OTHERS, OF_FRAME);                                       \
    }

#endif
