#ifndef SYS_STATE_H
#define SYS_STATE_H

#include "structs/TextBox.h"

#include "structs/LayerManager.h"
#include "structs/EventQueue.h"
#include "structs/Unk1C8.h"

/* the parameters of one affine transformation lie between the attributes of four OAM entries */
struct ObjAffine
{
    u16 attributes_0[3];
    s16 pa;
    u16 attributes_1[3];
    s16 pb;
    u16 attributes_2[3];
    s16 pc;
    u16 attributes_3[3];
    s16 pd;
};

struct OamEntry
{
    u16 attribute_0;
    u16 attribute_1;
    u16 attribute_2;
    s16 affine;
};

/* the same as entries, which AddOamEntry fills */
struct OamBuffer
{
    struct OamEntry entries[128];
    u8 count;
    u8 unk_401[3];
};

#define OAM_BUFFER ((struct OamBuffer *)SysState.obj_affine)

typedef s32 (*ScreenFunc)(void);

/* skeleton from tools/struct_skeleton.py; fields unk_<offset>[_<bit>] until named */
struct SysState
{
    u32 unk_0;
    u8 unk_4[0x140];
    u16 unk_144_0:1;
    u16 unk_144_1:15;
    /* keys as KEYINPUT bits, set each frame by KeyHandling */
    u16 keys_held;
    u16 keys_pressed; /* that went down this frame, or are repeated */
    u16 keys_released;
    u16 repeat_keys_held; /* the keys held when the repeat timer started */
    u16 keys_repeated;    /* what the timer repeats once it runs out */
    u16 repeat_mask;      /* the keys that repeat */
    u16 repeat_timer:5;
    u16 repeat_delay:5;
    u16 key_log_next:6; /* only counts to 15 */
    u16 key_log[16];    /* the last keys pressed (IsKonamiCodeEntered) */
    u16 unk_174_0:1;
    u16 unk_174_1:11;
    u16 unk_174_12:1;
    u16 unk_174_13:3;
    u8 unk_176[0x46];
    struct ObjAffine *obj_affine; /* the OAM copy, seen as its affine parameters */
    struct LinkQueue *link_queue;
    struct EventQueue *unk_1C4;
    struct Unk1C8 *unk_1C8; /* F_080BB860 and F_080BB890 find its background's tiles and map */
    struct LayerManager *layers;
    struct TextBox *text_box; /* the one shown, or NULL */
    u32 unk_1D4;
    u32 unk_1D8;
    struct Unk1DC *unk_1DC;
    ScreenFunc screen; /* the one running (StartScreen) */
    u32 unk_1E4;
    u32 unk_1E8;
    u32 unk_1EC;
    u8 fade:6; /* 0 shown .. 31 black (FadeOut, FadeIn) */
    u16 unk_1F0_6:8 __attribute__((packed));
    /* the steps of the screens running inside each other (game/steps.h), outermost first */
    u16 step_0:8 __attribute__((packed));
    u16 step_1:8 __attribute__((packed));
    u16 step_2:8 __attribute__((packed));
    u16 step_3:8 __attribute__((packed));
    u16 step_4:8 __attribute__((packed));
    u16 unk_1F6_6:10;
    u8 unk_1F8[2];
    u16 frame_count;
    u16 unk_1FC;
    u16 unk_1FE_0:15;
    u16 unk_1FE_15:1;
    u16 unk_200;
    u8 unk_202_0:1;
    u8 unk_202_1:7;
    u8 unk_203[1];
    u32 unk_204;     /* the DuelRunner.run StartDuel picked */
    u16 duel_kind:3; /* the duel's type in duel_id_pairs (tools/gxda/duels.py) */
    u16 unk_208_3:1;
    u16 unk_208_4:6;
    u16 unk_208_10:6;
    u16 duel; /* enum Duel */
    u16 unk_20C;
    u16 written_exam_correct:4; /* 10 points each */
    u16 timed_duel_score:7;
    u16 practical_exam_grade:9 __attribute__((packed));
    u8 unk_210_4:4;
    u8 unk_211[1];
    u16 unk_212;
    u16 unk_214;
    u16 unk_216[4];
    u16 unk_21E;
    u16 unk_220;
    u8 unk_222_0:1;
    u8 unk_222_1:2;
    u8 unk_222_3:1;
    u8 unk_222_4:1;
    u8 unk_222_5:1;
    u8 unk_222_6:1;
    u16 unk_222_7:8;
    u16 unk_222_15:1;
    u32 unk_224_0:7;
    u16 unk_224_7:8;
    u32 unk_224_15:8;
    u8 unk_224_23:1;
    u8 unk_224_24:8;
    u32 unk_228_0:10;
    u16 duel_step:8 __attribute__((packed)); /* of the duel's DuelRunner (duel_runners) */
    u16 duel_substep:8 __attribute__((packed));
    u32 unk_228_26:6;
    u8 unk_22C[4];
    u32 unk_230;
    u32 unk_234;
    u16 unk_238;
    u8 unk_23A[0x102];
    u16 unk_33C;
    u8 unk_33E[0xA6];
    u16 unk_3E4_0:6;
    u16 unk_3E4_6:8;
    u16 unk_3E4_14:2;
    u8 unk_3E6[1];
    u8 unk_3E7_0:6;
    u8 unk_3E7_6:2;
    u16 unk_3E8_0:6;
    u16 unk_3E8_6:8;
    u16 unk_3E8_14:2;
    u8 unk_3EA[0xA];
    u8 unk_3F4;
    u8 unk_3F5[0x173];
    u8 unk_568;
    u8 unk_569[1];
    u8 unk_56A;
    u8 unk_56B[3];
    u8 unk_56E;
    u8 unk_56F;
    u8 unk_570;
    u8 unk_571;
    u16 unk_572;
    u8 unk_574;
    u8 unk_575[1];
    u16 unk_576;
    u8 unk_578[4];
    u32 unk_57C;
    u32 unk_580;
    u32 unk_584;
    u32 unk_588;
    u16 unk_58C;
    u16 unk_58E;
    u16 unk_590;
    u8 unk_592[0xA2];
    u32 unk_634;
    u32 unk_638;
    u32 unk_63C;
    u16 unk_640;
    u8 unk_642[2];
    u16 unk_644;
    u8 unk_646[2];
    u16 unk_648;
    u8 unk_64A[2];
    u32 unk_64C;
    u8 unk_650[8];
    u32 unk_658;
    u32 unk_65C_0:2;
    u32 unk_65C_2:1;
    u32 unk_65C_3:29;
    u8 unk_660[2];
    u16 unk_662_0:1;
    u16 unk_662_1:15;
    u16 unk_664;
    u8 unk_666[2];
}; /* size 0x668 */

extern struct SysState SysState;

#endif
