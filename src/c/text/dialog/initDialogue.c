#include "global.h"
#include "game/gfx.h"
#include "game/text.h"
#include "structs/Dialogue.h"
#include "structs/SysState.h"

void CallsFastClearMemory(void *dst, u32 size);
void CopyWords64(void *dst, const void *src, u32 size);
u32 GetDialogueTiles(void);
u16 GetTextColor(u16 number, u16 dark);

/* loads the window's tiles and palette and the text colors into it */
void InitDialogue(struct Dialogue *dialogue, void *canvas, u32 bg, u32 first_tile, u32 window_tile,
                  u32 palette) {
    u16 *colors;
    s32 i;

    SysState.dialogue = dialogue;
    CallsFastClearMemory(dialogue, sizeof(struct Dialogue));
    *(u16 *)&dialogue->bg = bg & 3 | (palette & 15) << 8;
    dialogue->first_tile = first_tile;
    dialogue->window_tile = window_tile;
    LoadDataInWordChuncks((void *)(GetDialogueTiles() + window_tile * 32), dialogue_window_tiles + 1,
                          *dialogue_window_tiles);
    colors = (u16 *)BG_PALETTE(palette);
    CopyWords64(colors, dialogue_window_palette, 32);
    colors[2] = GetTextColor(5, 0);
    colors[3] = GetTextColor(6, 0);
    colors[4] = GetTextColor(1, 0);
    colors[10] = GetTextColor(5, 1);
    colors[11] = GetTextColor(6, 1);
    colors[12] = GetTextColor(1, 1);
    for (i = 0; i < 10u; i++) {
        dialogue->functions[i] = NULL;
        dialogue->function_args[i] = 0;
    }
    dialogue->canvas = canvas;
    SetTextCanvas(canvas);
}
