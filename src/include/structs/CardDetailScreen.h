#ifndef CARD_DETAIL_SCREEN_H
#define CARD_DETAIL_SCREEN_H

#include "structs/Sprite.h"

/* the screen that shows one card with its text (OpenCardDetailScreen sets it up) */
struct CardDetailScreen
{
    u8 japanese_names:1; /* shows the Japanese card name */
    u8 is_token:1;
    u8 timer_shown:1;
    u32 card:14;
    u32 unused_0_17:15;
    u16 step;
    u16 frames_left; /* until it closes by itself; 0 for only by a key */
    u16 saved_dispcnt;
    u8 unused_A[2];
    s32 atk;
    s32 def;
    s32 text_width;   /* pixel width of the card name */
    s32 background_x; /* BG1HOFS, advances once the text is wide enough */
    s32 text_scroll;
    s32 text_height;
    struct SpriteList *sprites;
    void *text_canvas;
};
ASSERT_SIZE(CardDetailScreen, 0x2C);

extern struct CardDetailScreen CardDetailScreen;

/* its OBJ tiles */
#define CARD_DETAIL_STAR_TILE 1
#define CARD_DETAIL_ICON_TILE 0x3E2
#define CARD_DETAIL_MARK_TILE 0x3E6 /* of a Spell's or Trap's subtype */

#endif
