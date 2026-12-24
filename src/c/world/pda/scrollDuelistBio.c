#include "global.h"
#include "structs/PdaRecordScreen.h"
#include "structs/PdaScreen.h"
#include "structs/SysState.h"

void SetLayerAnim(u32, u32, u32);
void DrawBioProgress(u16, u16);
void F_080C20DC(u32);
void UpdateLayers(void);
void F_080C21EC(void);
void F_080C2160(u32, u32);
void F_080C22B8(u16);

/* scrolls a duelist's bio, twice as fast while A is held; 1 at its end or when R is pressed */
u32 ScrollDuelistBio(void) {
    u16 row, frame;

    PdaScreen.substep++;
    if (SysState.keys_held & KEY_A) PdaScreen.substep++;
    row = PdaScreen.substep / 48u;
    if (row >= PdaRecordScreen.text_height >> 1 || SysState.keys_pressed & KEY_R) {
        PdaScreen.substep = 0;
        REG_DISPCNT &= ~DISPCNT_WIN0 & 0xFFFF;
        SetLayerAnim(0, 4, 1);
        DrawBioProgress(1, 1);
        F_080C20DC(6);
        UpdateLayers();
        return 1;
    }
    if (row - (PdaRecordScreen.unk_8 >> 1) > 6) {
        F_080C21EC();
        F_080C21EC();
    }
    DrawBioProgress(PdaScreen.substep / 6u, (PdaRecordScreen.text_height >> 1) * 8);
    if (row > 6) row = 6;
    F_080C2160(PdaScreen.substep / 6u & 7, row);
    F_080C20DC(row);
    UpdateLayers();
    frame = SysState.vblank_count & 255;
    if (!((u8)SysState.vblank_count & 7)) F_080C22B8(frame >> 3);
    return 0;
}
