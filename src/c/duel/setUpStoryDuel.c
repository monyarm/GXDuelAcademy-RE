#include "global.h"
#include "structs/SysState.h"
#include "structs/DuelField.h"

u16 F_08009E90(void);
void ClearDuel(void);
void F_080061E8(void);
void SetUpCharacterDuel(u16 duel);
void F_0807A564(u16 duel);
void F_0807A378(void);
void ForgetCurrentMusic(void);
void F_0801F4C0(void);

/* a step of a DuelRunner */
u16 SetUpStoryDuel(void) {
    if (SysState.duel_substep == 0) {
        ClearDuel();
        F_080061E8();
        SetUpCharacterDuel(SysState.duel);
        F_0807A564(SysState.duel);
        F_0807A378();
        DUEL_FIELD->select.unk_1E_0 = 1;
        ForgetCurrentMusic();
        F_0801F4C0();
        SysState.duel_substep++;
        return 0;
    }
    return F_08009E90();
}
