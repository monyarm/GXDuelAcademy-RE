#ifndef UNION_PARTNERS_H
#define UNION_PARTNERS_H

/* the monsters a Union Monster can be equipped to */
struct UnionPartners
{
    u16 monster; /* a card id, as the partners */
    u16 partners[2];
    u16 unused_6;
};
ASSERT_SIZE(UnionPartners, 8);

extern const struct UnionPartners union_partners[];

#endif
