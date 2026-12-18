#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

extern u8 UnkRam_0203B520;
extern u8 CardListScreen_[] asm("CardListScreen");
extern u16 SysState_[] asm("SysState");

void F_080866B0(void);
void F_080867D0(void);
void F_08086990(void);
void F_08086B44(void);
void F_08086D2C(void);
u16 F_08086F74(void);
u16 F_0808707C(void);
u16 F_08087114(void);
u16 F_080871A8(void);
u16 F_08087258(void);
u16 F_080872C0(void);
u16 F_0808730C(void);
u16 F_080873AC(void);
u16 F_08087420(void);

void F_08087454(void) {
    if (1 & UnkRam_0203B520)
        return;
    if (1 & CardListScreen_[0x18EE])
        return;
    if (2 & UnkRam_0203B520)
        return;
    F_080866B0();
    if (*(u16 *)(CardListScreen_ + 0x18DE) > 1)
        return;
    if ((0x200 & SysState_[0xA4]) && F_08087258() != 0)
        return;
    if ((0x100 & SysState_[0xA5]) && F_080873AC() != 0)
        return;
    if ((0x100 & SysState_[0xA4]) && F_080872C0() != 0)
        return;
    if ((4 & CardListScreen_[0x180D]) && (0x100 & SysState_[0xA3]) && F_0808730C() != 0)
        return;
    if ((1 & SysState_[0xA4]) && F_08086F74() != 0)
        return;
    if ((2 & SysState_[0xA5]) && F_080871A8() != 0)
        return;
    if ((2 & CardListScreen_[0x180D]) && (2 & SysState_[0xA3]) && F_08087114() != 0)
        return;
    if ((2 & SysState_[0xA4]) && F_0808707C() != 0)
        return;
    if ((8 & SysState_[0xA4]) && F_08087420() != 0)
        return;
    if (0x40 & SysState_[0xA4])
        F_080867D0();
    if (0x80 & SysState_[0xA4])
        F_08086990();
    if (0x20 & SysState_[0xA4])
        F_08086B44();
    if (0x10 & SysState_[0xA4])
        F_08086D2C();
}
