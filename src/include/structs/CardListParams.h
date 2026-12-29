#ifndef CARD_LIST_PARAMS_H
#define CARD_LIST_PARAMS_H

#include "structs/CardListData.h"

/* what a list in a duel is opened for */
enum CardListPurpose
{
    LIST_SHOWN = 0,
    LIST_CHOOSE = 1,          /* exactly the required number */
    LIST_CHOOSE_2 = 2,        /* the same; no list is opened with it, nor with LIST_CHOOSE_ANY */
    LIST_CHOOSE_SOME = 3,     /* one up to the required number */
    LIST_CHOOSE_ANY = 4,      /* or none */
    LIST_CHOOSE_TRIBUTES = 5, /* of a Ritual Summon: the required number is of their stars */
    LIST_CHOOSE_MATERIALS = 6,
    LIST_PUT_IN_ORDER = 7,
    LIST_ADD_COUNTERS = 8,
    LIST_REMOVE_COUNTERS = 9,
    LIST_PURPOSE_TWO_BYTES = 0xFFF, /* no value: gives the packed enum its size */
} __attribute__((packed));
/* what StartEffectCardList fills the card list with before */
enum EffectListSource
{
    EFFECT_LIST_FUSION_DECK = 1,
    EFFECT_LIST_DECK = 2,
    EFFECT_LIST_GRAVEYARD = 3,
    EFFECT_LIST_REMOVED = 4,
    EFFECT_LIST_HAND = 5,
    EFFECT_LIST_EMPTY = 6,
};
typedef enum EffectListSource EffectListSource16 __attribute__((mode(HI)));

/* the purpose LIST_SHOWN with the pile that is shown (enum EffectListSource) and whose it is */
#define LIST_SHOWN_PILE(pile, player) (((player) & 1) << 15 | ((pile) & 15) << 11)
/* the parts of what InitCardListScreen is given, and of CardListParams.pile */
#define LIST_KIND_PURPOSE(kind) ((kind) & 0x7FF)
#define LIST_KIND_PILE(kind)    ((kind) >> 11)
#define LIST_PILE(pile)         ((pile) & 15)
#define LIST_PILE_PLAYER(pile)  ((pile) / 16)

/* what the card list screen is opened for (InitCardListScreen) */
struct CardListParams
{
    u8 marks_changed:1;
    u16 chosen_count:10; /* cards chosen so far, in DuelState.chosen */
    u16 required_count:10 __attribute__((packed));
    u32 unused_0_21:11;
    struct CardListEntry *chosen_entries;
    enum CardListPurpose purpose:12;
    u16 pile:5 __attribute__((packed)); /* LIST_SHOWN_PILE; the player in bit 4 */
    u32 unused_8_17:15;
    u16 counters[16];  /* by entry: to add or to remove */
    u8 prompt_shown:1; /* what to do is written above the list, not the name of the pile */
    u8 unused_2C_1:7;
    u8 unused_2D[3];
};
ASSERT_SIZE(CardListParams, 0x30);

extern struct CardListParams CardListParams;

/* how many (or how many stars) are still to be chosen */
#define CARDS_LEFT                                                     \
    (CardListParams.required_count >= CardListParams.chosen_count      \
         ? CardListParams.required_count - CardListParams.chosen_count \
         : 0)

#endif
