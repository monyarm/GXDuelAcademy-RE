#ifndef CARD_LIST_DATA_H
#define CARD_LIST_DATA_H

/* One card-list entry (CardListHalf.unk_0) */
struct CardListEntry
{
    u32 card:11;
    u32 location:8;
    u32 unk_0_19:2;
    u32 count:11; /* CostRemoveSpellCounters: the counters to take from this card */
};
ASSERT_SIZE(CardListEntry, 0x4);

/* One of the two lists (CARD_LIST_HALF_SIZE; the index is CardListData.unk_E188 bits 15..18) */
struct CardListHalf
{
    struct CardListEntry entries[1200];
    u16 unk_12C0[10];
    u16 unk_12D4[10];
    u16 unk_12E8[10][1200];
    u16 unk_70A8[10];
    u8 unk_70BC_0:4;
    u8 unk_70BC_4:4;
    u8 unk_70BD[1];
    u16 count;
    u32 unk_70C0_0:12;
    u16 unk_70C0_12:8 __attribute__((packed));
    u32 unk_70C0_20:12;
};
ASSERT_SIZE(CardListHalf, 0x70C4);

struct CardListData
{
    struct CardListHalf unk_0[2];
    u8 unk_E188_0:1;
    u16 unk_E188_1:1;
    u16 unk_E188_2:1;
    u16 step:8;
    u8 unk_E188_11:4;
    u16 unk_E188_15:4 __attribute__((packed));
    u16 deck:4;
    u32 unk_E188_23:9;
    u16 unk_E18C;
    u8 unk_E18E[2];
    u32 unk_E190;
    u8 unk_E194;
    u8 unk_E195;
    u8 unk_E196;
    u8 unk_E197[1];
    u16 unk_E198;
    u16 unk_E19A;
};
ASSERT_SIZE(CardListData, 0xE19C);

extern struct CardListData CardListData;

#endif
