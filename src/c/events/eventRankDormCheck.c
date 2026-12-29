#include "global.h"
#include "structs/EventWork.h"
#include "structs/RoomState.h"
#include "characters.h"
#include "flags.h"
#include "game/event.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

extern const u16 rank_texts_up[], rank_texts_same[], rank_texts_down[];

void SetFlag(enum Flag flag);
void ClearFlag(enum Flag flag);
void SetPlayerDormFlags(enum Dorm dorm);
void SetPlayerRankBits(u32 rank, u16 set_dorm);
Rank32 CalculatePlayerRank(void);
void UpdateHeadChecksum(void);

#define EXAM_POINTS \
    (SysState.written_exam_correct * 10 + SysState.timed_duel_score + SysState.practical_exam_grade)
#define POINTS_TO_PASS 300

/* of the text pool */
enum DormCheckText
{
    TEXT_OBELISK_DORM = 45,
    TEXT_RA_DORM = 46,
    TEXT_SLIFER_DORM = 47,
    TEXT_SELECT_NEW_DORM = 62,
    TEXT_CHOOSE_OF_3_DORMS = 237,
    TEXT_CHOOSE_OF_2_DORMS = 238,
    TEXT_DORM_IS_SLIFER = 239,
    TEXT_STAY_IN_SLIFER = 240,
    TEXT_STAY_IN_RA = 241,
    TEXT_STAY_IN_OBELISK = 242,
    TEXT_MOVE_TO_SLIFER = 243,
    TEXT_MOVE_TO_RA = 244,
    TEXT_MOVE_TO_OBELISK = 245,
    TEXT_PASSED = 262,
    TEXT_FAILED = 263,
};

enum DormCheckStep
{
    DORM_CHECK_START,
    DORM_CHECK_PROCTOR_COMES,
    DORM_CHECK_RESULT,
    DORM_CHECK_RANK,
    DORM_CHECK_CHOOSE_OF_3,
    DORM_CHECK_CHOOSE_OF_2,
    DORM_CHECK_SLIFER,
    DORM_CHECK_FLAGS,
};

/* these run each frame until they are 1 */
#define RUN(command)       (RunSubCommand(command, args) == 1)
#define PROCTOR_SAYS(text) (args[0] = (text), args[1] = CHARACTER_PROCTOR, RUN(COMMAND_SAY))

#define ENTER_DORM(DORM)                                                                                 \
    if (PROCTOR_SAYS(SaveData.player.dorm == DORM_##DORM ? TEXT_STAY_IN_##DORM : TEXT_MOVE_TO_##DORM)) { \
        SetPlayerDormFlags(DORM_##DORM);                                                                 \
        CommandWork.step = DORM_CHECK_FLAGS;                                                             \
    }                                                                                                    \
    break

/* after the exams: the proctor tells the result and the new rank, and the player chooses one of the dorms
   the rank is good enough for */
s32 EventRankDormCheck(void) {
    s32 done = 0;
    u16 args[8];

    if (!RoomState.work_cleared) {
        CommandWork.step = DORM_CHECK_START;
        CommandWork.substep = 0;
        RoomState.work_cleared = 1;
    }
    switch (CommandWork.step) {
        case DORM_CHECK_START:
            CommandWork.step++;
            break;
        case DORM_CHECK_PROCTOR_COMES:
            switch (CommandWork.substep) {
                case 0:
                    if (RUN(COMMAND_WINDOW_OPEN)) CommandWork.substep++;
                    break;
                case 1:
                    args[0] = HALFWORD(CHARACTER_PROCTOR, POSITION_CENTER) | 0x8000;
                    args[1] = 20;
                    if (RUN(COMMAND_NPC_MOVE)) CommandWork.substep++;
                    break;
                default:
                    CommandWork.substep = 0;
                    CommandWork.step++;
                    break;
            }
            break;
        case DORM_CHECK_RESULT:
            args[1] = CHARACTER_PROCTOR;
            if (EXAM_POINTS >= POINTS_TO_PASS) args[0] = TEXT_PASSED;
            else args[0] = TEXT_FAILED;
            if (RUN(COMMAND_SAY)) CommandWork.step++;
            break;
        case DORM_CHECK_RANK: {
            u32 old_rank = SaveData.player.rank;
            u32 dorms;
            Rank32 rank;

            if (EXAM_POINTS >= POINTS_TO_PASS) rank = CalculatePlayerRank();
            else rank = RANK_DROPOUT_BOY;
            args[1] = CHARACTER_PROCTOR;
            dorms = 3;
            if (rank > RANK_SUPERIOR_DUELIST) {
                dorms = 1;
                if (rank <= RANK_AVERAGE_DUELIST) dorms = 2;
            }
            if (old_rank > rank) args[0] = rank_texts_up[rank];
            else if (old_rank < rank) args[0] = rank_texts_down[rank];
            else {
                args[0] = rank_texts_same[rank];
                if (CommandWork.substep == 0 && rank == RANK_PRINCE_OF_GAMES) {
                    if (!SaveData.characters[CHARACTER_ZANE].present &&
                        GetFlag(FLAG_HEARD_SYRUS_IN_THE_MORNING) == 1)
                        ClearFlag(FLAG_HEARD_SYRUS_IN_THE_MORNING);
                    else if (!SaveData.characters[CHARACTER_BLAIR_1].present &&
                             !SaveData.characters[CHARACTER_BLAIR].present &&
                             GetFlag(FLAG_HEARD_BLAIR_LOOKS_LIKE_A_GIRL) == 1)
                        ClearFlag(FLAG_HEARD_BLAIR_LOOKS_LIKE_A_GIRL);
                    else if (!SaveData.characters[CHARACTER_GERARD].present &&
                             GetFlag(FLAG_HEARD_GERARD_LOOKS_OLD) == 1)
                        ClearFlag(FLAG_HEARD_GERARD_LOOKS_OLD);
                }
            }
            CommandWork.substep = 1;
            if (RUN(COMMAND_SAY)) {
                switch (dorms) {
                    case 3:
                        CommandWork.step = DORM_CHECK_CHOOSE_OF_3;
                        break;
                    case 2:
                        CommandWork.step = DORM_CHECK_CHOOSE_OF_2;
                        break;
                    case 1:
                        CommandWork.step = DORM_CHECK_SLIFER;
                        break;
                }
                SetPlayerRankBits(rank, 0);
                CommandWork.substep = 0;
            }
            break;
        }
        case DORM_CHECK_CHOOSE_OF_3:
            switch (CommandWork.substep) {
                case 0:
                    if (PROCTOR_SAYS(TEXT_CHOOSE_OF_3_DORMS)) CommandWork.substep++;
                    break;
                case 1:
                    args[0] = 4;
                    args[1] = TEXT_SELECT_NEW_DORM;
                    args[2] = TEXT_OBELISK_DORM;
                    args[3] = TEXT_RA_DORM;
                    args[4] = TEXT_SLIFER_DORM;
                    if (RUN(COMMAND_MENU)) CommandWork.substep++;
                    break;
                case 2:
                    switch (EventWork.result) {
                        case 0:
                            ENTER_DORM(OBELISK);
                        case 1:
                            ENTER_DORM(RA);
                        case 2:
                            ENTER_DORM(SLIFER);
                    }
                    break;
            }
            break;
        case DORM_CHECK_CHOOSE_OF_2:
            switch (CommandWork.substep) {
                case 0:
                    if (PROCTOR_SAYS(TEXT_CHOOSE_OF_2_DORMS)) CommandWork.substep++;
                    break;
                case 1:
                    args[0] = 3;
                    args[1] = TEXT_SELECT_NEW_DORM;
                    args[2] = TEXT_RA_DORM;
                    args[3] = TEXT_SLIFER_DORM;
                    if (RUN(COMMAND_MENU)) CommandWork.substep++;
                    break;
                case 2:
                    switch (EventWork.result) {
                        case 0:
                            ENTER_DORM(RA);
                        case 1:
                            ENTER_DORM(SLIFER);
                    }
                    break;
            }
            break;
        case DORM_CHECK_SLIFER:
            switch (CommandWork.substep) {
                case 0:
                    if (PROCTOR_SAYS(TEXT_DORM_IS_SLIFER)) CommandWork.substep++;
                    break;
                case 1:
                    SetPlayerDormFlags(DORM_SLIFER);
                    CommandWork.step++;
                    break;
            }
            break;
        case DORM_CHECK_FLAGS:
            if (!GetFlag(FLAG_HINT_RA_UNLOCKED)) SetFlag(FLAG_HINT_RA_UNLOCKED);
            if (SaveData.today >= 92 && SaveData.today <= 122 && !GetFlag(FLAG_HINT_OBELISK_UNLOCKED))
                SetFlag(FLAG_HINT_OBELISK_UNLOCKED);
            if (SaveData.player.rank == RANK_KING_OF_GAMES && !GetFlag(FLAG_BECAME_KING_OF_GAMES))
                SetFlag(FLAG_KING_OF_GAMES_CEREMONY);
            UpdateHeadChecksum();
            CommandWork.step++;
            break;
        default:
            done = 1;
            break;
    }
    return done;
}
