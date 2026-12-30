#include "global.h"
#include "audio_ids.h"
#include "game/objanime.h"
#include "game/pack_cards.h"
#include "structs/PackOpening.h"
#include "structs/ShopState.h"
#include "structs/SysState.h"

void PlaySfx(enum Sound);
s32 SlideShopWindow(void);
void PlaceShopWindow(u32 position);
void DrawBasketWindowArrow(void);
enum Pack GetNextPackInBasket(u16 pack);
void RenderCardPackLayoutType1(u32 pack);
void LoadSmallCardObj(u32 card, u32 place);
void DrawOpenedPackCard(u32 x, u32 y, u32 glow);

#define CARDS_IN_ROW  ((s32)ARRAY_SIZE(PackOpening.glow_slots))
#define SLIDE_FRAMES  18 /* of the pack, first to the left, then up */
#define MOVE_FRAMES   16
#define COME_FRAMES   24
#define COME_DISTANCE 64
#define PACK_TOP      140
#define PACK_AWAY     44

#define TAKE_FIRST_PACK()                                   \
    PackOpening.pack = GetNextPackInBasket(PACK_COUNT - 1); \
    REG_BG1HOFS = 80

/* leaves after the last pack */
#define TAKE_NEXT_PACK()                          \
    PackOpening.pack = GetNextPackInBasket(pack); \
    PackOpening.current_card = 0;                 \
    if (PackOpening.pack <= pack) return 1

/* the packs of the basket are opened one after the other, each card comes in from below: faster while A is held, R skips
   the pack, SELECT shows the window with the basket. 1 at the end */
s32 RunPackOpeningAnimation(void) {
    u16 speed = 1;
    u16 time;
    s32 y;
    u16 pack = PackOpening.pack;
    s32 i;

    if (SysState.keys_pressed & KEY_SELECT) {
        switch ((s32)ShopState.slide) {
            case SHOP_WINDOW_COMES:
            case SHOP_WINDOW_SHOWN:
                ShopState.slide = SHOP_WINDOW_GOES;
                break;
            default:
                ShopState.slide = SHOP_WINDOW_COMES;
                break;
        }
    }
    if (SlideShopWindow()) PlaceShopWindow(ShopState.slide_position);
    DrawBasketWindowArrow();
    if (SysState.keys_held & KEY_A) speed = 2;
    if (SysState.keys_pressed & KEY_R) {
        if (PackOpening.animation_state != PACK_OPENING_START) {
            TAKE_NEXT_PACK();
        } else {
            TAKE_FIRST_PACK();
        }
        PackOpening.animation_state = PACK_OPENING_LOAD_PACK;
        PackOpening.animation_timer = 0;
    }
    switch (PackOpening.animation_state) {
        case PACK_OPENING_START:
            PackOpening.animation_timer += speed;
            if (PackOpening.animation_timer > 80) {
                PackOpening.animation_timer = 0;
                PackOpening.animation_state = PACK_OPENING_LOAD_PACK;
                TAKE_FIRST_PACK();
            } else REG_BG1HOFS = PackOpening.animation_timer;
            break;
        case PACK_OPENING_LOAD_PACK:
            REG_BG2HOFS = 64;
            REG_BG2VOFS = 220;
            RenderCardPackLayoutType1(PackOpening.pack);
            for (i = 0; i < CARDS_IN_ROW; i++) PackOpening.glow_slots[i] = NO_GLOW;
            PackOpening.animation_timer = 0;
            PackOpening.animation_state = PACK_OPENING_PACK_COMES;
            break;
        case PACK_OPENING_PACK_COMES: {
            u16 frames = SLIDE_FRAMES;

            time = PackOpening.animation_timer;
            PackOpening.animation_timer += speed;
            if (time < frames) REG_BG2HOFS = (512 + 64 - time * 4) % 512;
            else {
                REG_BG2HOFS = 512 + 64 - SLIDE_FRAMES * 4;
                time = PackOpening.animation_timer - frames;
                if (time < frames) REG_BG2VOFS = (256 + 220 - time * 4) % 256;
                else {
                    REG_BG2VOFS = PACK_TOP;
                    PackOpening.animation_timer = 0;
                    PackOpening.animation_state = PACK_OPENING_MOVE_CARDS;
                    PlaySfx(SOUND_CARD_SLIDE);
                }
            }
            break;
        }
        case PACK_OPENING_MOVE_CARDS:
            PackOpening.animation_timer += speed;
            if (PackOpening.animation_timer > MOVE_FRAMES) {
                /* the new card takes the place in video memory of the one that left the row */
                u16 glow = PackOpening.glow_slots[CARDS_IN_ROW - 1];

                if (glow == NO_GLOW) {
                    if (PackOpening.glow_slots[0] != NO_GLOW) glow = PackOpening.glow_slots[0] + 1;
                    else glow = 0;
                }
                for (i = CARDS_IN_ROW - 1; i > 0; i--)
                    PackOpening.glow_slots[i] = PackOpening.glow_slots[i - 1];
                PackOpening.animation_timer = 0;
                for (i = PackOpening.current_card; i < PackOpening.card_count; i++) {
                    if (PackOpening.cards[i].pack == PackOpening.pack) {
                        u16 rarity = PackOpening.cards[i].rarity;

                        LoadSmallCardObj(PackOpening.cards[i].card, glow);
                        if (rarity == 0) PackOpening.glows[glow].ended = 1;
                        else ObjAnimeSetAnim(&PackOpening.glows[glow], (u16)(rarity - 1), 1);
                        PackOpening.glow_slots[0] = glow;
                        PackOpening.animation_state = PACK_OPENING_CARD_COMES;
                        DrawFloatingPackCards(CARDS_IN_ROW - 1, 0, 0);
                        PackOpening.current_card = i;
                        return 0;
                    }
                }
                /* no more cards: goes on until the row is empty */
                PackOpening.current_card = PackOpening.card_count;
                PackOpening.glow_slots[0] = NO_GLOW;
                DrawFloatingPackCards(CARDS_IN_ROW - 1, 0, 0);
                for (i = 0; i < CARDS_IN_ROW; i++)
                    if (PackOpening.glow_slots[i] != NO_GLOW) return 0;
                PackOpening.animation_state = PACK_OPENING_PACK_GOES;
            } else DrawFloatingPackCards(CARDS_IN_ROW, PackOpening.animation_timer, MOVE_FRAMES);
            return 0;
        case PACK_OPENING_CARD_COMES:
            if (PackOpening.animation_timer > COME_FRAMES) {
                PackOpening.animation_timer = 0;
                PackOpening.current_card++;
                PackOpening.animation_state = PACK_OPENING_MOVE_CARDS;
                DrawFloatingPackCards(CARDS_IN_ROW, 0, 0);
                PlaySfx(SOUND_CARD_SLIDE);
            } else {
                PackOpening.animation_timer += speed;
                DrawFloatingPackCards(CARDS_IN_ROW - 1, 0, 0);
                time = PackOpening.animation_timer * COME_DISTANCE / COME_FRAMES;
                if (time > COME_DISTANCE) time = COME_DISTANCE;
                y = WAVE_Y(0) + COME_DISTANCE;
                y -= (s16)time;
                DrawOpenedPackCard(FIRST_CARD_X, (u16)y, PackOpening.glow_slots[0]);
            }
            return 0;
        case PACK_OPENING_PACK_GOES:
            if (PackOpening.animation_timer > 4) {
                TAKE_NEXT_PACK();
                PackOpening.animation_state = PACK_OPENING_LOAD_PACK;
            } else {
                PackOpening.animation_timer += speed;
                time = PackOpening.animation_timer * (PACK_AWAY / 4);
                if (time > PACK_AWAY) time = PACK_AWAY;
                REG_BG2VOFS = PACK_TOP - time;
            }
            return 0;
    }
    return 0;
}
