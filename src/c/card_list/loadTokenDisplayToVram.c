#include "global.h"
#include "structs/CardListScreen.h"
#include "game/list_card_picture.h"

extern const u16 token_thumb_palettes[][32], token_thumbs[][512];

/* the small picture of a Token */
void LoadTokenDisplayToVram(u16 token) {
    u8 unused[0x400];
    u32 frame = CARD_FRAME_PALETTE_TOKEN;

    CardListScreen.card = token;
    LOAD_LIST_CARD_PICTURE(frame,
                           LOAD_SHEET(OBJ_TILE_ADDRESS(LIST_TILE_CARD_FRAMES), ui_card_info_frame_small),
                           token_thumbs, token_thumb_palettes, token)
}
