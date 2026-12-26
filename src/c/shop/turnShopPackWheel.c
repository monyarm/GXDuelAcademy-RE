#include "global.h"
#include "structs/ShopState.h"

extern const u16 sine_table[];
void DrawPackArt(u32 x, u32 y, u32 index, u32);
void PulseChosenPalette(u16 chosen);
void DrawChosenAndNeighbors(void);
void ShowPackName(u16 pack);

/* a quarter turn of the wheel takes this many frames */
#define TURN_FRAMES 16
#define SINE        sine_table[ShopState.text_box_offset * 2]
#define COSINE      sine_table[ShopState.text_box_offset * 2 + 32]

/* how far a pack has turned: across and along the quarter turn, scaled to pixels and percent */
#define SET_TURNED(across, along, width, shrinks) \
    x = (across) * (width);                       \
    y = (along) * 56;                             \
    shrink = (shrinks) * 50;                      \
    x >>= 8;                                      \
    y >>= 8;                                      \
    shrink >>= 8

/* the packs from the chosen place (32, 80) at full size to its neighbors (76, 24 and 136) at half size... */
#define DRAW_FRONT_PACK(across, along, sign, place) \
    SET_TURNED(across, along, 44, along);           \
    DrawPackArt(76 - x, 80 sign y, place, 100 - shrink)

/* ...and from there to the back, where they are too small to see */
#define DRAW_BACK_PACK(across, along, sign, place) \
    SET_TURNED(across, along, 20, across);         \
    if (shrink < 45) DrawPackArt(76 + x, 80 sign y, place, 50 - shrink)

#define NEXT_PLACE     ((ShopState.pack_place + 1) % 4)
#define OPPOSITE_PLACE ((ShopState.pack_place + 2) & 3)
#define PREVIOUS_PLACE ((ShopState.pack_place + 3) % 4)

/* draws the wheel of four packs and turns it by a quarter; 1 while it turns */
s32 TurnShopPackWheel(void) {
    u16 x, y, shrink;

    switch (ShopState.turn_direction) {
        case SHOP_TURN_PREVIOUS:
            DRAW_FRONT_PACK(SINE, COSINE, -, PREVIOUS_PLACE);
            DRAW_FRONT_PACK(COSINE, SINE, +, ShopState.pack_place);
            DRAW_BACK_PACK(SINE, COSINE, +, NEXT_PLACE);
            DRAW_BACK_PACK(COSINE, SINE, -, OPPOSITE_PLACE);
            ShopState.text_box_offset++;
            if (ShopState.text_box_offset >= TURN_FRAMES) {
                ShopState.pack_place = PREVIOUS_PLACE;
                break;
            }
            return 1;
        case SHOP_TURN_NEXT:
            DRAW_FRONT_PACK(SINE, COSINE, +, NEXT_PLACE);
            DRAW_FRONT_PACK(COSINE, SINE, -, ShopState.pack_place);
            DRAW_BACK_PACK(SINE, COSINE, -, PREVIOUS_PLACE);
            DRAW_BACK_PACK(COSINE, SINE, +, OPPOSITE_PLACE);
            ShopState.text_box_offset++;
            if (ShopState.text_box_offset >= TURN_FRAMES) {
                ShopState.pack_place = NEXT_PLACE;
                break;
            }
            return 1;
        default:
            PulseChosenPalette(ShopState.pack_place);
            DrawChosenAndNeighbors();
            return 0;
    }
    ShopState.turn_direction = SHOP_TURN_IDLE;
    ShopState.text_box_offset = 0;
    ShopState.pack = ShopState.next_pack;
    ShowPackName(ShopState.pack);
    return 0;
}
