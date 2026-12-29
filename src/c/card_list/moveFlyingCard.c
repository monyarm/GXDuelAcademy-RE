#include "global.h"
#include "game/card_list.h"
#include "game/gfx.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

s32 AddNextRelatedCard(void);
void FastClearMemory(void *dst, u32 size);
u32 GetCardListCard(u32 list, u32 index);
void DrawChosenCardInfo();
void DrawChosenCardCounts(u32 list, u32 entry);
void LoadChosenCardPicture(struct CardListEntry *entry);
void SetCardMotion(enum CardMotion motion);

/* a background repeats after its map: 64 x 32 cells */
#define MAP_WIDTH     512
#define MAP_HEIGHT    256
#define FLIGHT_FRAMES 8

/* the card that moves over to the other list; at the end the chosen card is shown again */
void MoveFlyingCard(void) {
    s32 x = 0;
    s32 y = 0;
    u16 move;
    u16 card;

    if (!(CardListScreen.card_motion & CARD_FLYING_MASK)) return;
    CardListScreen.motion_frame++;
    if (!CardListScreen.scroll[CardListData.active_list].as_pictures) {
        x = MAP_WIDTH - 3;
        y = MAP_HEIGHT - 1;
    }
    move = (CardListScreen.flight_speed_x & CARD_FLIGHT_SPEED) * CardListScreen.motion_frame / FLIGHT_FRAMES;
    if (CardListScreen.flight_speed_x >> 15) REG_BG1HOFS = (move + x) & (MAP_WIDTH - 1);
    else REG_BG1HOFS = (x - (move - MAP_WIDTH)) & (MAP_WIDTH - 1);
    move = (CardListScreen.flight_speed_y & CARD_FLIGHT_SPEED) * CardListScreen.motion_frame / FLIGHT_FRAMES;
    if (CardListScreen.flight_speed_y >> 15) REG_BG1VOFS = (move + y) & (MAP_HEIGHT - 1);
    else REG_BG1VOFS = (y - (move - MAP_HEIGHT)) & (MAP_HEIGHT - 1);
    if (CardListScreen.motion_frame < FLIGHT_FRAMES) return;
    CardListScreen.card_motion &= ~CARD_FLYING_MASK;
    CardListScreen.motion_frame = 0;
    FastClearMemory(BG_MAP(3), 0x1000);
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
