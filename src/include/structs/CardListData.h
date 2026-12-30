#ifndef CARD_LIST_DATA_H
#define CARD_LIST_DATA_H

#include "card_ids.h"

struct CardListEntry
{
    u32 card:11;
    u32 location:8;
    u32 mark:2;   /* of a deck: the copies in the side deck; of a duel: chosen; of the ban list: its row */
    u32 count:11; /* CostRemoveSpellCounters: the counters to take from this card */
};
ASSERT_SIZE(CardListEntry, 0x4);

/* what a list holds */
enum CardListSource
{
    CARD_LIST_TRUNK = 0,
    CARD_LIST_DECK = 1,
    CARD_LIST_SAVED_DECK = 2,
    CARD_LIST_SIDE_DECK = 3,
    CARD_LIST_DUEL = 4,
    CARD_LIST_OTHER = 5,
} __attribute__((packed));

/* the columns of a list; a card is in every group it fits */
enum CardListGroup
{
    CARD_GROUP_ALL = 0,
    CARD_GROUP_LOW_LEVEL = 1, /* up to 4 */
    CARD_GROUP_MID_LEVEL = 2, /* up to 6 */
    CARD_GROUP_HIGH_LEVEL = 3,
    CARD_GROUP_SPELL = 4,
    CARD_GROUP_TRAP = 5,
    CARD_GROUP_NORMAL = 6,
    CARD_GROUP_EFFECT = 7,
    CARD_GROUP_FUSION = 8,
    CARD_GROUP_RITUAL = 9,
    CARD_GROUPS = 10,
    /* the last ones of a list of Fusion Monsters (HasFusionGroups) */
    CARD_GROUP_TWO_MATERIALS = 4,
    CARD_GROUP_MORE_MATERIALS = 5,
    CARD_GROUP_EFFECT_FUSION = 6,
    FUSION_CARD_GROUPS = 7,
    /* of a duel's list */
    CARD_GROUP_DUEL_MONSTERS = 6,
    CARD_GROUP_TWO_BYTES = 0xFFF, /* no value: gives the packed enum its size */
} __attribute__((packed));
typedef enum CardListGroup CardListGroup32 __attribute__((mode(SI)));

/* what a list can be sorted by (card_list_sorts) */
enum CardListOrder
{
    SORT_BY_NUMBER,
    SORT_BY_NAME,
    SORT_BY_ATK,
    SORT_BY_DEF,
    SORT_BY_KIND, /* monster, Spell or Trap */
    SORT_BY_RACE,
    SORT_BY_ATTRIBUTE,
    SORT_BY_SUBTYPE, /* of a Spell or Trap */
    SORT_BY_LEVEL,
    SORT_BY_ENTRY,
    SORT_BY_LIST_ORDER,
    SORT_BY_UNOWNED,
    SORT_ORDERS,
};
typedef enum CardListOrder CardListOrder16 __attribute__((mode(HI)));

/* One of the two lists */
struct CardListHalf
{
    struct CardListEntry entries[CARD_COUNT];
    u16 group_counts[CARD_GROUPS];             /* entries */
    u16 group_card_counts[CARD_GROUPS];        /* with every copy */
    u16 groups[CARD_GROUPS][CARD_COUNT];       /* places in `entries` */
    CardListOrder16 group_orders[CARD_GROUPS]; /* what each is sorted by */
    enum CardListSource source:4;
    u8 unused_70BC_4:4;
    u8 unused_70BD[1];
    u16 count;
    u32 chosen:12;                                      /* place in `entries`, or NO_LIST_ENTRY */
    enum CardListGroup group:8 __attribute__((packed)); /* the one shown */
    u32 unused_70C0_20:12;
};

#define ADD_TO_GROUP(list, group, entry) (list)->groups[group][(list)->group_counts[group]++] = entry

enum CardListScreenKind
{
    LIST_SCREEN_DECK_EDITOR = 1,
    LIST_SCREEN_SIDE_DECK_EDITOR = 3,
    LIST_SCREEN_TRUNK_LIST = 4,
    LIST_SCREEN_DUEL = 5,
    LIST_SCREEN_TRUNK = 6,
    LIST_SCREEN_OPENED_CARDS = 7,
} __attribute__((packed));

struct CardListData
{
    struct CardListHalf lists[2];
    u8 tutorial:1;        /* the lists of the deck edit tutorial */
    u16 limits_checked:1; /* the deck editor is not left while the deck breaks the ban list */
    u16 must_choose:1;    /* a card, before leaving */
    u16 step:8;
    enum CardListScreenKind screen:4;
    u16 active_list:4 __attribute__((packed));
    u16 deck:4;
    u32 unused_E188_23:9;
    u16 sort_order_mask; /* available sort orders, a bit per enum CardListOrder */
    u8 unused_E18E[2];
    u32 compare;
    u8 main_count; /* of the edited deck (CountListedCards) */
    u8 side_count;
    u8 fusion_count;
    u8 unused_E197[1];
    /* when the side deck editor was opened */
    u16 main_count_before;
    u16 side_count_before;
};

extern struct CardListData CardListData;

#define NO_LIST_ENTRY 0xFFF /* CardListHalf.chosen of an empty list */
#define LIST_PLACE(place) \
    ((place) % (NO_LIST_ENTRY + 1u)) /* as much of a place in `entries` as `chosen` holds */

/* the other one of the two lists: the trunk of a deck, the deck of the trunk */
#define OTHER_LIST_OF(list) (((list) + 1) & 1)

#endif
