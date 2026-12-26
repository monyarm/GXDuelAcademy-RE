#include "global.h"
#include "structs/PdaDuelistsScreen.h"
#include "structs/PdaScreen.h"
#include "structs/SysState.h"

void SetLayerAnim(u32, u32, u32);
void DrawBioProgress(u16, u16);
void DrawRecordRowPattern(u32);
void UpdateLayers(void);
void ScrollMailTextDown(void);
void SetPdaRowWindow(u32, u32);
void DrawBioPattern(u16);

/* twice as fast while A is held; 1 at its end or when R is pressed */
u32 ScrollDuelistBio(void) {
    u16 row, frame;

    PdaScreen.substep++;
    if (SysState.keys_held & KEY_A) PdaScreen.substep++;
    row = PdaScreen.substep / 48u;
    if (row >= PdaDuelistsScreen.text_height >> 1 || SysState.keys_pressed & KEY_R) {
        PdaScreen.substep = 0;
        REG_DISPCNT &= ~DISPCNT_WIN0 & 0xFFFF;
        SetLayerAnim(0, 4, 1);
        DrawBioProgress(1, 1);
        DrawRecordRowPattern(6);
        UpdateLayers();
        return 1;
    }
    if (row - (PdaDuelistsScreen.unk_8 >> 1) > 6) {
        ScrollMailTextDown();
        ScrollMailTextDown();
    }
    DrawBioProgress(PdaScreen.substep / 6u, (PdaDuelistsScreen.text_height >> 1) * 8);
    if (row > 6) row = 6;
    SetPdaRowWindow(PdaScreen.substep / 6u & 7, row);
    DrawRecordRowPattern(row);
    UpdateLayers();
    frame = SysState.vblank_count & 255;
    if (!(LOW_BYTE(SysState.vblank_count) & 7)) DrawBioPattern(frame >> 3);
    return 0;
}
