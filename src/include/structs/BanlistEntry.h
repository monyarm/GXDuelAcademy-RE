#ifndef BANLIST_ENTRY_H
#define BANLIST_ENTRY_H

/* a card of the ban lists */
struct BanlistEntry
{
    u16 card;      /* a card id; the list is sorted by it */
    u16 copies[3]; /* how many are allowed, by ban list */
};
ASSERT_SIZE(BanlistEntry, 8);

#define BANLIST_LAST 62

extern const struct BanlistEntry banlist[];

const struct BanlistEntry *GetBanlistEntry(u16 index);

#endif
