#ifndef CARD_DETAIL_SCREEN_H
#define CARD_DETAIL_SCREEN_H

/* the screen that shows one card with its text (F_08003B5C sets it up) */
struct CardDetailScreen
{
    u8 unk_0_0:1;
    u8 is_token:1;
    u8 unk_0_2:1; /* the duel timer is shown too */
    u32 card:14;
    u32 unk_0_17:15;
    u8 unk_4[2];
    u16 unk_6;
    u32 unk_8;
    s32 atk;
    s32 def;
    s32 unk_14;
    s32 unk_18; /* REG_BG1HOFS */
    s32 unk_1C;
    s32 text_height;
    void *unk_24;
    void *text_canvas;
}; /* size 0x2C */

extern struct CardDetailScreen CardDetailScreen;

#endif
