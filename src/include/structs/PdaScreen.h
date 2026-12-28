#ifndef PDA_SCREEN_H
#define PDA_SCREEN_H

#include "structs/SaveData.h"

/* the entries of the link page */
enum PdaSlide
{
    PDA_SLIDES_IN,
    PDA_IN_PLACE,
    PDA_SLIDES_OUT,
    PDA_GONE,
} __attribute__((packed));

struct PdaScreen
{
    u8 on_ds:1; /* no Link page then */
    u8 text_box_shown:1;
    u16 entry:8 __attribute__((packed)); /* chosen in the menu */
    u8 link_entry:1;
    u8 entry_bottom:1; /* the menu cursor is on the bottom icon of an outer column */
    u8 link_entry_running:1;
    enum PdaSlide slide:2;
    u16 slide_distance:6 __attribute__((packed));
    u32 unused_0_21:11;
    u16 slide_frames; /* since the last step */
    u16 wins;
    u16 losses;
    u16 draws;
    u16 cards_collected;      /* in 0.1% */
    u16 exam_questions_right; /* in 0.1% */
    u8 page_step:4;
    u8 link_duel_step:4;
    u8 unused_11[1];
    u16 substep;
    void (*page)(void); /* the open page, NULL in the menu */
    u8 unused_18[8];
    enum Dorm dorm:2; /* the player's; the colours are its */
    u8 unused_20_2:6;
    u8 unused_21[0xF];
    /* from +0x30 the memory is shared with the screens below (their own headers name the fields):
       DebugMenu at +0x30, ScriptedDuel at +0x50, DemoDuel/LaterScreen at +0x60, CardDetailScreen at +0x70 */
    u8 unk_30_0:3;
    u8 unused_30_3:5;
    u8 unused_31[1];
    u16 unk_32;
    u16 unk_34;
    u8 unk_36[0xA];
    u16 unk_40;
    u8 unk_42[0xE];
    u32 unk_50;
    u16 unk_54;
    u8 unk_56;
    u8 unk_57;
    u8 unk_58_0:2;
    u8 unk_58_2:6;
    u8 unused_59[7];
    u8 unk_60;
    u8 unk_61_0:1;
    u8 unused_61_1:7;
    u16 unk_62;
    u8 unused_64[0xC];
    u32 unk_70_0:3;
    u32 unk_70_3:14;
    u32 unused_70_17:15;
    u16 unk_74;
    u16 unk_76;
    u16 unk_78;
    u8 unused_7A[2];
    u32 unk_7C;
    u32 unk_80;
    u32 unk_84;
    u32 unk_88;
    u32 unk_8C;
    u32 unk_90;
    u32 unk_94;
    u32 unk_98;
};
ASSERT_SIZE(PdaScreen, 0x9C);

extern struct PdaScreen PdaScreen;

#endif
