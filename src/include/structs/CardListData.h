#ifndef CARD_LIST_DATA_H
#define CARD_LIST_DATA_H

/* One card-list entry (CardListHalf.unk_0); fields unk_<offset>[_<bit>] until named */
struct CardListEntry
{
    u32 card:11;    /* enum CardId */
    u32 location:8; /* card-location byte (GetCardListLocation) */
    u32 unk_0_19:2;
    u32 count:11; /* CostRemoveSpellCounters: the counters to take from this card */
}; /* size 0x4 */

/* One of the two lists (CARD_LIST_HALF_SIZE; the index is CardListData.unk_E188 bits 15..18) */
struct CardListHalf
{
    struct CardListEntry entries[1200];
    u16 unk_12C0[10]; /* _F_080AAA5C clears it (FastClearMemory, 20 bytes) */
    u16 unk_12D4[10];
    u16 unk_12E8[10][1200]; /* _F_08088B58: k * 0x960 + 0x12E8 */
    u16 unk_70A8[10];
    u8 unk_70BC_0:4;
    u8 unk_70BC_4:4;
    u8 unk_70BD[1];
    u16 count; /* of entries */
    u32 unk_70C0_0:12;
    u32 unk_70C0_12:8;
    u32 unk_70C0_20:12;
}; /* size 0x70C4 */

/* fields unk_<offset>[_<bit>] until named */
struct CardListData
{
    struct CardListHalf unk_0[2];
    u8 unk_E188_0:1;
    u16 unk_E188_1:2;
    u16 step:8;
    u8 unk_E188_11:4;
    u16 unk_E188_15:4 __attribute__((packed)); /* which of the two lists is shown */
    u32 deck:4;                                /* the saved deck being edited */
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
}; /* size 0xE19C */

extern struct CardListData CardListData;

#endif
