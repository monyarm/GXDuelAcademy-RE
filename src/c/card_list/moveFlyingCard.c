#include "global.h"
#include "game/gfx.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

s32 AddNextRelatedCard(void);
void FastClearMemory(void *dst, u32 size);
u32 GetCardListCard(u32 list, u32 index);
void DrawChosenCardInfo();
void DrawChosenCardCounts(u32 list, u32 entry);
void LoadChosenCardPicture(struct CardListEntry *entry);
void SetCardMotion(u32 motion);
#define ACTIVE_LIST CardListData.lists[CardListData.active_list]

/* the card that moves over to the other list; at the end the chosen card is shown again */
void MoveFlyingCard(void) {
    s32 x = 0;
    s32 y = 0;
    u16 move;
    u16 card;

    if (!(CardListScreen.card_motion & CARD_FLYING_MASK)) return;
    CardListScreen.motion_frame++;
    if (!CardListScreen.scroll[CardListData.active_list].as_pictures) {
        x = 0x1FD;
        y = 0xFF;
    }
    move = (CardListScreen.flight_speed_x & CARD_FLIGHT_SPEED) * CardListScreen.motion_frame / 8;
    if (CardListScreen.flight_speed_x >> 15) REG_BG1HOFS = (move + x) & 0x1FF;
    else REG_BG1HOFS = (x - (move - 512)) & 0x1FF;
    move = (CardListScreen.flight_speed_y & CARD_FLIGHT_SPEED) * CardListScreen.motion_frame / 8;
    if (CardListScreen.flight_speed_y >> 15) REG_BG1VOFS = (move + y) & 0xFF;
    else REG_BG1VOFS = (y - (move - 256)) & 0xFF;
    if (CardListScreen.motion_frame <= 7u) return;
    CardListScreen.card_motion &= ~CARD_FLYING_MASK;
    CardListScreen.motion_frame = 0;
    FastClearMemory((u8 *)&VRAM + 0x1800, 0x1000);
    REG_DISPCNT &= ~DISPCNT_BG1;
    if (CardListScreen.adding_related) {
        if (AddNextRelatedCard()) return;
        CardListScreen.adding_related = 0;
    }
    if (CardListScreen.mode == LIST_MODE_EMPTY) {
        DrawChosenCardInfo(0, 0);
        SetCardMotion(CARD_MOTION_LEAVE);
        return;
    }
    card = GetCardListCard(CardListData.active_list, ACTIVE_LIST.chosen);
    if (card != CardListScreen.card) {
        struct CardListEntry *entry = &ACTIVE_LIST.entries[ACTIVE_LIST.chosen];

        LoadChosenCardPicture(entry);
        DrawChosenCardInfo(entry);
        SetCardMotion(CARD_MOTION_UNCOVER);
    }
    DrawChosenCardCounts(CardListData.active_list, ACTIVE_LIST.chosen);
}
