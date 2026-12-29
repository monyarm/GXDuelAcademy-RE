#ifndef GAME_UNLINK_CARD_H
#define GAME_UNLINK_CARD_H

#include "game/duel.h"
#include "structs/Duelist.h"

static inline u8 LinkTarget(u16 target) {
    return target;
}

static inline u8 LinkKind(u16 kind) {
    return kind & 15;
}

/* ends the link this card has to another one, which forgets it if the link is of one of the kinds (case labels) */
#define DEFINE_UNLINK_CARD(name, kinds)                                                              \
    void name(u16 location) {                                                                        \
        s32 i, j;                                                                                    \
        u16 target = LinkTarget(LOCATION_CARD(location).link_target);                                \
        s32 kind = LinkKind(LOCATION_CARD(location).link_kind);                                      \
                                                                                                     \
        LOCATION_CARD(location).link_target = LOCATION_NONE;                                         \
        LOCATION_CARD(location).link_kind = 0;                                                       \
        for (i = 0; i < LOCATION_CARD(target).linked_by_count; i++) {                                \
            if (LOCATION_CARD(target).linked_by[i] == HALFWORD(location, kind)) {                    \
                switch (kind) {                                                                      \
                    kinds LOCATION_CARD(target).linked_by_count--;                                   \
                    for (j = i; j < LOCATION_CARD(target).linked_by_count; j++)                      \
                        LOCATION_CARD(target).linked_by[j] = LOCATION_CARD(target).linked_by[j + 1]; \
                    return;                                                                          \
                }                                                                                    \
            }                                                                                        \
        }                                                                                            \
    }

#endif
