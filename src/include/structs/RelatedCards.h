#ifndef RELATED_CARDS_H
#define RELATED_CARDS_H

#include "card_ids.h"

/* What a card's related cards are to it (tools/gxda/card_tables.py RELATED_KINDS). The code tells
   three groups apart (OpenRelatedCards): any_of, partner, and the rest; the names within the rest come
   from the data. */
enum RelatedCardsKind
{
    RELATED_CARDS_FUSION_LINEAGE = 1, /* the Fusion Materials, and theirs in turn */
    RELATED_CARDS_RITUAL = 2,         /* a Ritual Spell and its monsters */
    RELATED_CARDS_REQUIREMENT = 3,    /* needed to summon or use the card (Toon World) */
    RELATED_CARDS_REFERENCE = 4,      /* named by its text, or the same set (Exodia) */
    RELATED_CARDS_PARTNER = 5,        /* works with the card; OpenRelatedCards checks nothing */
    RELATED_CARDS_ANY_OF = 6, /* one of these is enough: FindRelatedCardsInList lists the available ones */
};

/* A record of the related_cards_* tables, the list behind the card list's "Related Cards" option:
   sorted by card, binary searched by FindRelatedCards. */
struct RelatedCards
{
    enum RelatedCardsKind kind:4;
    enum CardId card:16;
    u32 count:4;
    u32 unused_2_8:8;
    u32 cards[6];
};
ASSERT_SIZE(RelatedCards, 0x1C);

#endif
