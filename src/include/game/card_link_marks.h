#ifndef GAME_CARD_LINK_MARKS_H
#define GAME_CARD_LINK_MARKS_H

/* the marks on the cards that are linked with the card under the cursor (DrawCardLinkMarksLayout0..2): a green one for
   Equip Cards and the like, a red one for a card that holds or blocks something. Each layout says how it places and
   draws a mark: MARK_BLOCKER(place), MARK_LINKED(place, blocks), MARK_TARGET(place), and for the mark at the cursor
   MARK_CURSOR_BLOCKED(), MARK_CURSOR_LINKED(), MARK_CURSOR_TARGET(). */

#include "card_ids.h"
#include "game/card.h"
#include "game/field_marks.h"
#include "structs/Duelist.h"

#define LINK_MARK_TILE  DUEL_TILE_LINK_MARK
#define BLOCK_MARK_TILE (DUEL_TILE_LINK_MARK + 64)

u16 GetCursorPlace(void);

#define NUMBER(location) card_number_to_id[LOCATION_CARD(location).card]

static inline u8 PlayerBit(u8 location) {
    return location & LOCATION_PLAYER_BIT;
}

static inline u16 PlayerZone(u16 player, enum Zone zone) {
    return (u8)PLAYER_ZONE(player, zone);
}

/* the place a Ground Collapse or an Ojama King blocks, as it is in its links */
#define BLOCKED_PLACE(entry) (u16)(PlayerBit(entry) | LOCATION_SLOT((u8)(entry)) << 8)

/* what a link of this kind shows: a red mark (it blocks or holds the card) or a green one */
#define CHECK_LINK_KIND(kind)          \
    switch (kind) {                    \
        case CARD_LINK_EQUIP:          \
        case CARD_LINK_UNION:          \
        case CARD_LINK_ABSORBED:       \
        case CARD_LINK_UNK_7:          \
        case CARD_LINK_UNK_8:          \
            links = 1;                 \
            break;                     \
        case CARD_LINK_WHILE_ON_FIELD: \
        case 5:                        \
            blocks = 1;                \
            break;                     \
        case CARD_LINK_THIS_TURN:      \
            break;                     \
    }

/* an empty Monster Zone that cannot be used: marks the card that blocks it, and the zone */
#define MARK_BLOCKED_ZONE()                                                           \
    u32 player = PLACE_PLAYER(place);                                                 \
    s32 zone = ZONE_MONSTER;                                                          \
    s32 index = PLACE_INDEX(place) & 127;                                             \
                                                                                      \
    if (Duelist[player].blocked_monster_zones >> index & 1) {                         \
        for (i = 0; i < 2; i++) {                                                     \
            u16 at = (i & 1) << 7;                                                    \
            s32 found = 0;                                                            \
                                                                                      \
            for (j = 0; j < 10; j++) {                                                \
                s32 row = j > 4 ? ZONE_SPELL_TRAP : ZONE_MONSTER;                     \
                s32 slot = j - row;                                                   \
                s32 blocker, k;                                                       \
                                                                                      \
                at = LocationAndZone(at | row, slot);                                 \
                blocker = GetCardAtPlace(at);                                         \
                switch (NUMBER(blocker)) {                                            \
                    case CARD_GROUND_COLLAPSE:                                        \
                    case CARD_OJAMA_KING:                                             \
                        count = LOCATION_CARD(blocker).linked_by_count;               \
                        for (k = 0; k < count; k++) {                                 \
                            if (BLOCKED_PLACE(LOCATION_CARD(blocker).linked_by[k]) == \
                                (u16)(PlayerZone(player, zone) | (u8)index << 8)) {   \
                                MARK_BLOCKER(at);                                     \
                                found = 1;                                            \
                                break;                                                \
                            }                                                         \
                        }                                                             \
                        break;                                                        \
                }                                                                     \
                if (found) break;                                                     \
            }                                                                         \
            if (found) break;                                                         \
        }                                                                             \
        MARK_CURSOR_BLOCKED();                                                        \
    }

/* a monster: marks the cards linked to it, and itself */
#define MARK_LINKED_CARDS(any)                                                   \
    count = LOCATION_CARD(location).linked_by_count;                             \
    if (!count) return;                                                          \
    for (i = 0; i < count; i++) {                                                \
        if (LOCATION_CARD(location).linked_by[i]) {                              \
            s32 kind = HIGH_BYTE(LOCATION_CARD(location).linked_by[i]);          \
            u16 linked = (u8)LOCATION_CARD(location).linked_by[i];               \
            s32 index = LOCATION_CARD(linked).zone_index;                        \
            u16 zone = LOCATION_CARD(linked).zone;                               \
                                                                                 \
            switch (NUMBER(location)) {                                          \
                case CARD_GROUND_COLLAPSE:                                       \
                case CARD_OJAMA_KING:                                            \
                    index = linked & 127;                                        \
                    zone = linked & 128;                                         \
                    break;                                                       \
            }                                                                    \
            CHECK_LINK_KIND(kind)                                                \
            if ((any) && PLACE_ZONE(zone) <= (u32)ZONE_FIELD) {                  \
                MARK_LINKED(index << 8 | zone, kind == CARD_LINK_WHILE_ON_FIELD) \
            }                                                                    \
        }                                                                        \
    }                                                                            \
    MARK_CURSOR_LINKED();

/* a Spell or Trap: marks what it is linked to (Ground Collapse: each zone it blocks), and itself */
#define MARK_LINK_TARGET()                                                           \
    count = LOCATION_CARD(location).link_kind;                                       \
    if (count) {                                                                     \
        u16 target = LOCATION_CARD(location).link_target;                            \
        s32 index = LOCATION_CARD(target).zone_index;                                \
        u16 zone = LOCATION_CARD(target).zone;                                       \
        s32 marks = 1;                                                               \
                                                                                     \
        if (NUMBER(location) == CARD_GROUND_COLLAPSE) {                              \
            marks = LOCATION_CARD(location).linked_by_count;                         \
            if (TestCardFlagAt(location, CARD_FLAG_NEGATED)) marks = 0;              \
        }                                                                            \
        CHECK_LINK_KIND(count)                                                       \
        if (blocks || links) {                                                       \
            for (i = 0; i < marks; i++) {                                            \
                if (NUMBER(location) == CARD_GROUND_COLLAPSE) {                      \
                    index = LOCATION_SLOT((u8)LOCATION_CARD(location).linked_by[i]); \
                    zone = PlayerBit(LOCATION_CARD(location).linked_by[i]);          \
                }                                                                    \
                if (PLACE_ZONE(zone) <= (u32)ZONE_FIELD) {                           \
                    MARK_TARGET(index << 8 | zone)                                   \
                }                                                                    \
            }                                                                        \
            MARK_CURSOR_TARGET();                                                    \
        }                                                                            \
    }

/* `any`: blocks and links, in the order the layout tests them for a monster */
#define DRAW_CARD_LINK_MARKS(any)            \
    switch ((u8)PLACE_ZONE(place)) {         \
        case ZONE_MONSTER:                   \
            if (location == LOCATION_NONE) { \
                MARK_BLOCKED_ZONE()          \
            } else {                         \
                MARK_LINKED_CARDS(any)       \
            }                                \
            break;                           \
        case ZONE_SPELL_TRAP:                \
            MARK_LINK_TARGET()               \
            break;                           \
    }

#endif
