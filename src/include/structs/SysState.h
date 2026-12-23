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
    /* 1: a VBlank came, 2: its handler is running (VBlankIntr); the doubled reads of the original's
       code show a volatile bitfield */
    volatile u16 vblank_flags:16;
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
    ScreenFunc screen;             /* the one running (StartScreen) */
    void (*vblank_callback)(void); /* the screen's, run by VBlankIntr */
    void (*vblank_callback_2)(void);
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
    u16 vblank_count;
    u16 vblank_timer:15; /* counts while the next bit is set */
    u16 vblank_timer_on:1;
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
}; /* size 0x230 */

extern struct SysState SysState;

#endif
