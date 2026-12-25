#include "global.h"
#include "audio_ids.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/Tutorial.h"

const char *FindHelpText(u32 id);
u16 GetCardListCard(u32 list, u32 entry);
void PushCardListCommand(u32 command, u32 a, u32 b, u32 c);
void PlaySfx(u32 sound);

static inline u16 GetWhat(const struct TutorialStep *script, u8 step) {
    return script[step].what;
}

static inline u16 GetArg(const struct TutorialStep *script, u8 step) {
    return script[step].arg;
}

static inline u16 GetArg2(const struct TutorialStep *script, u8 step) {
    return script[step].arg2;
}

static inline u8 GetKind(const struct TutorialStep *script, u8 step) {
    return script[step].kind;
}

static inline u8 GetState(void) {
    return Tutorial.state;
}

u32 RunTutorialStep(void) {
    const struct TutorialStep *script;
    u16 what, arg, arg2;

    if (CardListQueue.unk_0_2) return 0;
    script = tutorial_scripts[Tutorial.script];
    what = GetWhat(script, Tutorial.step);
    arg = GetArg(script, Tutorial.step);
    arg2 = GetArg2(script, Tutorial.step);
    switch (GetKind(script, Tutorial.step)) {
        case TUTORIAL_TEXT:
            PushCardListCommand(LIST_COMMAND_START_TUTORIAL, (u16)(u32)FindHelpText(arg2),
                                (u32)FindHelpText(arg2) >> 16, what);
            break;
        case TUTORIAL_HAND:
            PushCardListCommand(LIST_COMMAND_SHOW_TUTORIAL_HAND, what, arg2, 0);
            break;
        case TUTORIAL_WAIT:
            switch (GetState()) {
                case 0:
                    Tutorial.state++;
                    Tutorial.frames = 0;
                    return 1;
                case 1:
                    if (Tutorial.frames++ > arg2) {
                        Tutorial.state = 0;
                        Tutorial.frames = 0;
                        break;
                    }
                    return 1;
            }
            break;
        case TUTORIAL_WAIT_FOR_LIST:
            if (CHOSEN_CARD_MOVES) return 1;
            if (CardListScreen.scroll[0].drawing_names || CardListScreen.scroll[1].drawing_names) return 1;
            break;
        case TUTORIAL_SOUND:
            PlaySfx(what);
            break;
        case TUTORIAL_LIST_COMMAND:
        default:
            switch (what) {
                case LIST_COMMAND_SORT:
                case LIST_COMMAND_SHOW_DECK_PART:
                case LIST_COMMAND_CHOOSE_CARD:
                case LIST_COMMAND_OPEN_MENU:
                    PlaySfx(SOUND_CONFIRM);
                    break;
                case LIST_COMMAND_CHOOSE_GROUP:
                    PlaySfx(SOUND_CANCEL);
                    break;
                case LIST_COMMAND_ADD_TO_DECK:
                case LIST_COMMAND_REMOVE_FROM_DECK:
                    arg = GetCardListCard(CardListData.active_list, ACTIVE_LIST.chosen);
                    break;
            }
            PushCardListCommand(what, arg, 0, 0);
            break;
        case TUTORIAL_NOTHING:
            break;
    }
    Tutorial.step++;
    return 1;
}
