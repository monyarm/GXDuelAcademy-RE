#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

/* same code as F_08087454 */
extern u8 UnkRam_0203B520;
extern u8 CardListScreen_[] asm("CardListScreen");
extern u16 SysState_[] asm("SysState");

void F_080B3C08(void);
void F_080B3D88(void);
void F_080B3FC8(void);
void F_080B4200(void);
void F_080B440C(void);
u16 F_080B4678(void);
u16 F_080B47AC(void);
u16 F_080B48A0(void);
u16 F_080B4934(void);
u16 F_080B49C8(void);
u16 F_080B4A8C(void);
u16 F_080B4AD8(void);
u16 F_080B4B78(void);
u16 F_080B4C58(void);

void F_080B4C8C(void) {
    if (1 & UnkRam_0203B520) return;
    if (1 & CardListScreen_[0x18EE]) return;
    if (BIT(UnkRam_0203B520, 1)) return;
    F_080B3C08();
    if (*(u16 *)(CardListScreen_ + 0x18DE) > 1) return;
    if (BIT(SysState_[0xA4], 9) && F_080B49C8() != 0) return;
    if (BIT(SysState_[0xA5], 8) && F_080B4B78() != 0) return;
    if (BIT(SysState_[0xA4], 8) && F_080B4A8C() != 0) return;
    if (BIT(CardListScreen_[0x180D], 2) && BIT(SysState_[0xA3], 8) && F_080B4AD8() != 0) return;
    if ((1 & SysState_[0xA4]) && F_080B4678() != 0) return;
    if (BIT(SysState_[0xA5], 1) && F_080B4934() != 0) return;
    if (BIT(CardListScreen_[0x180D], 1) && BIT(SysState_[0xA3], 1) && F_080B48A0() != 0) return;
    if (BIT(SysState_[0xA4], 1) && F_080B47AC() != 0) return;
    if (BIT(SysState_[0xA4], 3) && F_080B4C58() != 0) return;
    if (BIT(SysState_[0xA4], 6)) F_080B3D88();
    if (BIT(SysState_[0xA4], 7)) F_080B3FC8();
    if (BIT(SysState_[0xA4], 5)) F_080B4200();
    if (BIT(SysState_[0xA4], 4)) F_080B440C();
}
