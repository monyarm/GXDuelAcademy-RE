#include "global.h"
#include "structs/Duelist.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

void RunDuelOverlay(void);
u16 RunDuelFrame(void);

/* TargetSelect.setup_done as part of a byte: read as a field it gives other code */
struct TargetSelectFlags
{
    struct Duelist duelists[2];
    u8 unk_0[0x20];
    u8 flags;
};

static inline u32 IsFlagSet(void) {
    u8 flag = ((struct TargetSelectFlags *)Duelist)->flags & MASK_BIT(1);

    return flag != 0;
}

u16 PlayLinkDuel(void) {
    u32 done;

    switch (DuelState.overlay) {
        case OVERLAY_SETUP:
            done = IsFlagSet();
            break;
        default:
            done = RunDuelFrame();
            break;
    }
    RunDuelOverlay();
    return done;
}
