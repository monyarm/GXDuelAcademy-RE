#ifndef PDA_SCREEN_H
#define PDA_SCREEN_H

#include "structs/CardDetailScreen.h"
#include "structs/DebugMenu.h"
#include "structs/DemoDuel.h"
#include "structs/LaterScreen.h"
#include "structs/SaveData.h"
#include "structs/ScriptedDuel.h"

/* the entries of the link page */
enum PdaSlide
{
    PDA_SLIDES_IN,
    PDA_IN_PLACE,
    PDA_SLIDES_OUT,
    PDA_GONE,
} __attribute__((packed));
typedef enum PdaSlide PdaSlide16 __attribute__((mode(HI)));

/* the pages of the PDA, in the order of the menu's places */
enum PdaEntry
{
    PDA_STATUS,
    PDA_LIMITATION,
    PDA_CALENDAR,
    PDA_EDIT_DECK,
    PDA_SAVE,
    PDA_SEND_MAIL,
    PDA_OPTION,
    PDA_TRANSMIT,
};
typedef enum PdaEntry PdaEntry16 __attribute__((mode(HI)));

/* DemoDuel and LaterScreen share the same 4 bytes */
union PdaDuelOverlay
{
    struct DemoDuel demo_duel;
    struct LaterScreen later_screen;
};

struct PdaScreen
{
    u8 on_ds:1; /* no PDA_TRANSMIT then */
    u8 text_box_shown:1;
    PdaEntry16 entry:8 __attribute__((packed)); /* chosen in the menu */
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
    /* from +0x30 the memory is shared with other screens; each field sits at the same address as its globals */
    struct DebugMenu debug_menu; /* +0x30: DebugMenu */
    u8 unused_44[0xC];
    struct ScriptedDuel scripted_duel; /* +0x50: ScriptedDuel */
    u8 unused_5C[4];
    union PdaDuelOverlay duel; /* +0x60: DemoDuel / LaterScreen */
    u8 unused_64[0xC];
    struct CardDetailScreen card_detail; /* +0x70: CardDetailScreen */
};
ASSERT_SIZE(PdaScreen, 0x9C);

extern struct PdaScreen PdaScreen;

#endif
