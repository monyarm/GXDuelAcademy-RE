#include "main.h"
.section .rom
.arm
.align 4
_start:
.include "const.inc"
L_080000000:
    .include "boot/header.S"
    .include "func/crt0.S"
F_08000230:
    .include "func/_F_08000230.S"
F_080002DC:
    .include "func/_F_080002DC.S"
F_08000328:
    .include "func/_F_08000328.S"
F_0800040C:
    .include "func/_F_0800040C.S"
F_080005D4:
    .include "func/_F_080005D4.S"
F_080009DC:
    .include "func/_F_080009DC.S"
F_08000B14:
    .include "func/_F_08000B14.S"
F_08000BFC:
    .include "func/_F_08000BFC.S"
F_08000C4C:
    .include "func/_F_08000C4C.S"
F_08000C7C:
    .include "func/_F_08000C7C.S"
F_08000E04:
    .include "func/_F_08000E04.S"
F_08000E28:
    .include "func/_F_08000E28.S"
F_08000E58:
    .include "func/_F_08000E58.S"
F_08000E88:
    .include "func/_F_08000E88.S"
F_08001094:
    .include "func/_F_08001094.S"
F_080012E8:
    .include "func/_F_080012E8.S"
F_0800130C:
    .include "func/_F_0800130C.S"
F_08001328:
    .include "func/_F_08001328.S"
F_080013B0:
    .include "func/_F_080013B0.S"
F_08001438:
    .include "func/_F_08001438.S"
F_080014B0:
    .include "func/_F_080014B0.S"
F_08001518:
    .include "func/_F_08001518.S"
F_0800169C:
    .include "func/_F_0800169C.S"
F_080017E8:
    .include "func/_F_080017E8.S"
F_08001958:
    .include "func/_F_08001958.S"
F_08001990:
    .include "func/_F_08001990.S"
F_080019CC:
    .include "func/_F_080019CC.S"
F_08001A08:
    .include "func/_F_08001A08.S"
F_08001A60:
    .include "func/_F_08001A60.S"
    .include "func/returnsTwo.S"
F_08001AA4:
    .include "func/_F_08001AA4.S"
F_08001B04:
    .include "func/_F_08001B04.S"
F_08001B44:
    .include "func/_F_08001B44.S"
F_08001C78:
    .include "func/_F_08001C78.S"
F_08001D7C:
    .include "func/_F_08001D7C.S"
F_08001D90:
    .include "func/_F_08001D90.S"
F_08001DCC:
    .include "func/_F_08001DCC.S"
F_08001E28:
    .include "func/_F_08001E28.S"
F_08001F60:
    .include "func/_F_08001F60.S"
F_08002024:
    .include "func/_F_08002024.S"
F_08002090:
    .include "func/_F_08002090.S"
F_08002120:
    .include "func/_F_08002120.S"
F_08002138:
    .include "func/_F_08002138.S"
F_080021CC:
    .include "func/_F_080021CC.S"
F_08002254:
    .include "func/_F_08002254.S"
F_08002334:
    .include "func/_F_08002334.S"
F_080023F8:
    .include "func/_F_080023F8.S"
F_08002468:
    .include "func/_F_08002468.S"
F_0800250C:
    .include "func/_F_0800250C.S"
F_08002628:
    .include "func/_F_08002628.S"
F_0800263C:
    .include "func/_F_0800263C.S"
F_080026DC:
    .include "func/_F_080026DC.S"
F_080028F0:
    .include "func/_F_080028F0.S"
F_08002AB8:
    .include "func/_F_08002AB8.S"
F_08002B14:
    .include "func/_F_08002B14.S"
F_08002B88:
    .include "func/_F_08002B88.S"
F_08002C4C:
    .include "func/_F_08002C4C.S"
F_08002CB0:
    .include "func/_F_08002CB0.S"
F_08002DAC:
    .include "func/_F_08002DAC.S"
F_08002E18:
    .include "func/_F_08002E18.S"
F_08003004:
    .include "func/_F_08003004.S"
F_080030A8:
    .include "func/_F_080030A8.S"
F_080034C4:
    .include "func/_F_080034C4.S"
F_080034FC:
    .include "func/_F_080034FC.S"
F_08003588:
    .include "func/_F_08003588.S"
F_0800360C:
    .include "func/_F_0800360C.S"
F_08003988:
    .include "func/_F_08003988.S"
F_080039B4:
    .include "func/_F_080039B4.S"
F_080039E8:
    .include "func/_F_080039E8.S"
F_08003AD8:
    .include "func/_F_08003AD8.S"
F_08003B5C:
    .include "func/_F_08003B5C.S"
F_08003BDC:
    .include "func/_F_08003BDC.S"
F_08003CFC:
    .include "func/_F_08003CFC.S"
F_08003F24:
    .include "func/_F_08003F24.S"
F_08004078:
    .include "func/_F_08004078.S"
F_08004244:
    .include "func/_F_08004244.S"
F_08004334:
    .include "func/_F_08004334.S"
F_080044A0:
    .include "func/_F_080044A0.S"
F_08004548:
    .include "func/_F_08004548.S"
F_0800457C:
    .include "func/_F_0800457C.S"
F_08004604:
    .include "func/_F_08004604.S"
F_08004638:
    .include "func/_F_08004638.S"
F_080046C4:
    .include "func/_F_080046C4.S"
F_08004768:
    .include "func/_F_08004768.S"
F_0800496C:
    .include "func/_F_0800496C.S"
F_080049B0:
    .include "func/_F_080049B0.S"
F_08004A24:
    .include "func/_F_08004A24.S"
F_08004F1C:
    .include "func/_F_08004F1C.S"
    .include "func/screenRouterDispatch.S"
F_08005354:
    .include "func/_F_08005354.S"
F_080054C4:
    .include "func/_F_080054C4.S"
F_0800557C:
    .include "func/_F_0800557C.S"
F_08005604:
    .include "func/_F_08005604.S"
F_08005640:
    .include "func/_F_08005640.S"
F_08005830:
    .include "func/_F_08005830.S"
F_0800586C:
    .include "func/_F_0800586C.S"
F_08005928:
    .include "func/_F_08005928.S"
F_08005BFC:
    .include "func/_F_08005BFC.S"
F_08005CEC:
    .include "func/_F_08005CEC.S"
F_08005D5C:
    .include "func/_F_08005D5C.S"
F_08005D8C:
    .include "func/_F_08005D8C.S"
F_08005D9C:
    .include "func/_F_08005D9C.S"
F_08005E0C:
    .include "func/_F_08005E0C.S"
F_08005F40:
    .include "func/_F_08005F40.S"
F_08005F5C:
    .include "func/_F_08005F5C.S"
F_08005FDC:
    .include "func/_F_08005FDC.S"
F_08006014:
    .include "func/_F_08006014.S"
F_08006040:
    .include "func/_F_08006040.S"
F_080060B0:
    .include "func/_F_080060B0.S"
F_08006138:
    .include "func/_F_08006138.S"
F_08006150:
    .include "func/_F_08006150.S"
F_08006160:
    .include "func/_F_08006160.S"
F_08006178:
    .include "func/_F_08006178.S"
F_080061E8:
    .include "func/_F_080061E8.S"
F_08006210:
    .include "func/_F_08006210.S"
F_0800624C:
    .include "func/_F_0800624C.S"
F_08006DD8:
    .include "func/_F_08006DD8.S"
F_08006EC4:
    .include "func/_F_08006EC4.S"
F_08006F44:
    .include "func/_F_08006F44.S"
F_08007484:
    .include "func/_F_08007484.S"
    .include "func/stateMachineDuelScreen.S"
F_080079F4:
    .include "func/_F_080079F4.S"
F_08007A08:
    .include "func/_F_08007A08.S"
F_08007F58:
    .include "func/_F_08007F58.S"
F_08008178:
    .include "func/_F_08008178.S"
F_0800826C:
    .include "func/_F_0800826C.S"
F_080083A4:
    .include "func/_F_080083A4.S"
F_080083F8:
    .include "func/_F_080083F8.S"
F_0800847C:
    .include "func/_F_0800847C.S"
F_08008490:
    .include "func/_F_08008490.S"
F_080084A4:
    .include "func/_F_080084A4.S"
F_080084BC:
    .include "func/_F_080084BC.S"
    .include "func/replaceMonsterOrSpellInTemplate.S"
F_08008624:
    .include "func/_F_08008624.S"
F_080086EC:
    .include "func/_F_080086EC.S"
    .include "func/showEffectActivationDialogue.S"
    .include "func/examDialogueShow.S"
    .include "func/duelistAnnouncingMove.S"
    .include "func/announceMove.S"
F_080089FC:
    .include "func/_F_080089FC.S"
F_08008ABC:
    .include "func/_F_08008ABC.S"
F_08008ACC:
    .include "func/_F_08008ACC.S"
F_08008B94:
    .include "func/_F_08008B94.S"
F_08008BB4:
    .include "func/_F_08008BB4.S"
F_08008C6C:
    .include "func/_F_08008C6C.S"
F_08008CF4:
    .include "func/_F_08008CF4.S"
F_08008ED8:
    .include "func/_F_08008ED8.S"
F_08008FF8:
    .include "func/_F_08008FF8.S"
F_08009094:
    .include "func/_F_08009094.S"
F_0800912C:
    .include "func/_F_0800912C.S"
F_08009444:
    .include "func/_F_08009444.S"
    .include "func/askQuestion.S"
    .include "func/askMultiple.S"
    .include "func/askYesOrNoQuestion.S"
    .include "func/askBinaryQuestion.S"
F_08009788:
    .include "func/_F_08009788.S"
F_080097C0:
    .include "func/_F_080097C0.S"
    .include "func/askCardPositionDialogue.S"
F_08009814:
    .include "func/_F_08009814.S"
F_08009824:
    .include "func/_F_08009824.S"
F_08009834:
    .include "func/_F_08009834.S"
F_08009C94:
    .include "func/_F_08009C94.S"
F_08009CC4:
    .include "func/_F_08009CC4.S"
F_08009CF4:
    .include "func/_F_08009CF4.S"
F_08009D20:
    .include "func/_F_08009D20.S"
F_08009D30:
    .include "func/_F_08009D30.S"
F_08009D4C:
    .include "func/_F_08009D4C.S"
F_08009D5C:
    .include "func/_F_08009D5C.S"
F_08009D78:
    .include "func/_F_08009D78.S"
F_08009DC8:
    .include "func/_F_08009DC8.S"
F_08009E7C:
    .include "func/_F_08009E7C.S"
F_08009E90:
    .include "func/_F_08009E90.S"
F_08009EA0:
    .include "func/_F_08009EA0.S"
F_08009EB0:
    .include "func/_F_08009EB0.S"
F_08009EC0:
    .include "func/_F_08009EC0.S"
F_08009EE8:
    .include "func/_F_08009EE8.S"
F_08009F5C:
    .include "func/_F_08009F5C.S"
F_08009FA8:
    .include "func/_F_08009FA8.S"
F_08009FE4:
    .include "func/_F_08009FE4.S"
F_0800A10C:
    .include "func/_F_0800A10C.S"
F_0800A31C:
    .include "func/_F_0800A31C.S"
F_0800A334:
    .include "func/_F_0800A334.S"
F_0800A37C:
    .include "func/_F_0800A37C.S"
F_0800A3B4:
    .include "func/_F_0800A3B4.S"
F_0800A3E0:
    .include "func/_F_0800A3E0.S"
F_0800A408:
    .include "func/_F_0800A408.S"
F_0800A430:
    .include "func/_F_0800A430.S"
F_0800A464:
    .include "func/_F_0800A464.S"
F_0800A498:
    .include "func/_F_0800A498.S"
F_0800A60C:
    .include "func/_F_0800A60C.S"
F_0800A86C:
    .include "func/_F_0800A86C.S"
F_0800A8CC:
    .include "func/_F_0800A8CC.S"
F_0800A9F4:
    .include "func/_F_0800A9F4.S"
F_0800AA1C:
    .include "func/_F_0800AA1C.S"
F_0800AA3C:
    .include "func/_F_0800AA3C.S"
F_0800ABEC:
    .include "func/_F_0800ABEC.S"
F_0800AC20:
    .include "func/_F_0800AC20.S"
F_0800AC54:
    .include "func/_F_0800AC54.S"
F_0800AD18:
    .include "func/_F_0800AD18.S"
F_0800AE68:
    .include "func/_F_0800AE68.S"
F_0800AEAC:
    .include "func/_F_0800AEAC.S"
F_0800AEE4:
    .include "func/_F_0800AEE4.S"
F_0800AF20:
    .include "func/_F_0800AF20.S"
F_0800AF48:
    .include "func/_F_0800AF48.S"
F_0800AF94:
    .include "func/_F_0800AF94.S"
F_0800AFB8:
    .include "func/_F_0800AFB8.S"
F_0800B058:
    .include "func/_F_0800B058.S"
F_0800B0DC:
    .include "func/_F_0800B0DC.S"
F_0800B118:
    .include "func/_F_0800B118.S"
F_0800B17C:
    .include "func/_F_0800B17C.S"
F_0800B1A0:
    .include "func/_F_0800B1A0.S"
F_0800B344:
    .include "func/_F_0800B344.S"
F_0800B374:
    .include "func/_F_0800B374.S"
F_0800B398:
    .include "func/_F_0800B398.S"
    .include "func/removeCardFromEffectRegister.S"
F_0800B6E8:
    .include "func/_F_0800B6E8.S"
F_0800B7FC:
    .include "func/_F_0800B7FC.S"
F_0800B858:
    .include "func/_F_0800B858.S"
F_0800B86C:
    .include "func/_F_0800B86C.S"
    .include "func/clearZoneEffects.S"
F_0800BAB0:
    .include "func/_F_0800BAB0.S"
F_0800BB3C:
    .include "func/_F_0800BB3C.S"
F_0800BB70:
    .include "func/_F_0800BB70.S"
F_0800BBD8:
    .include "func/_F_0800BBD8.S"
F_0800BBE8:
    .include "func/_F_0800BBE8.S"
F_0800BBF8:
    .include "func/_F_0800BBF8.S"
F_0800BC08:
    .include "func/_F_0800BC08.S"
F_0800BC20:
    .include "func/_F_0800BC20.S"
F_0800BC70:
    .include "func/_F_0800BC70.S"
F_0800BCC8:
    .include "func/_F_0800BCC8.S"
F_0800BCD8:
    .include "func/_F_0800BCD8.S"
F_0800BCE8:
    .include "func/_F_0800BCE8.S"
F_0800BCF8:
    .include "func/_F_0800BCF8.S"
F_0800BD0C:
    .include "func/_F_0800BD0C.S"
F_0800BE20:
    .include "func/_F_0800BE20.S"
F_0800BEEC:
    .include "func/_F_0800BEEC.S"
F_0800BEFC:
    .include "func/_F_0800BEFC.S"
F_0800BF0C:
    .include "func/_F_0800BF0C.S"
F_0800BF38:
    .include "func/_F_0800BF38.S"
F_0800BF64:
    .include "func/_F_0800BF64.S"
F_0800C090:
    .include "func/_F_0800C090.S"
F_0800DB10:
    .include "func/_F_0800DB10.S"
F_0800DB20:
    .include "func/_F_0800DB20.S"
F_0800DB40:
    .include "func/_F_0800DB40.S"
F_0800DB44:
    .include "func/_F_0800DB44.S"
F_0800DC38:
    .include "func/_F_0800DC38.S"
F_0800DC84:
    .include "func/_F_0800DC84.S"
    .include "func/getCardNameFromOrdId.S"
    .include "func/getCardName.S"
F_0800DDC0:
    .include "func/_F_0800DDC0.S"
F_0800DE44:
    .include "func/_F_0800DE44.S"
F_0800DF04:
    .include "func/_F_0800DF04.S"
F_0800DFB4:
    .include "func/_F_0800DFB4.S"
F_0800E09C:
    .include "func/_F_0800E09C.S"
F_0800E0E0:
    .include "func/_F_0800E0E0.S"
F_0800E11C:
    .include "func/_F_0800E11C.S"
F_0800E158:
    .include "func/_F_0800E158.S"
F_0800E178:
    .include "func/_F_0800E178.S"
F_0800E194:
    .include "func/_F_0800E194.S"
F_0800E1B0:
    .include "func/_F_0800E1B0.S"
F_0800E2E4:
    .include "func/_F_0800E2E4.S"
F_0800E38C:
    .include "func/_F_0800E38C.S"
F_0800E6A0:
    .include "func/_F_0800E6A0.S"
F_0800E830:
    .include "func/_F_0800E830.S"
F_0800E874:
    .include "func/_F_0800E874.S"
F_0800E888:
    .include "func/_F_0800E888.S"
F_0800E8D0:
    .include "func/_F_0800E8D0.S"
F_0800E918:
    .include "func/_F_0800E918.S"
F_0800E9B8:
    .include "func/_F_0800E9B8.S"
F_0800EAC4:
    .include "func/_F_0800EAC4.S"
F_0800EC14:
    .include "func/_F_0800EC14.S"
F_0800ED68:
    .include "func/_F_0800ED68.S"
F_0800EED8:
    .include "func/_F_0800EED8.S"
F_0800F050:
    .include "func/_F_0800F050.S"
F_0800F174:
    .include "func/_F_0800F174.S"
F_0800F26C:
    .include "func/_F_0800F26C.S"
F_0800F6E0:
    .include "func/_F_0800F6E0.S"
F_0800F7D8:
    .include "func/_F_0800F7D8.S"
F_0800F898:
    .include "func/_F_0800F898.S"
F_0800F8C4:
    .include "func/_F_0800F8C4.S"
F_0800F8EC:
    .include "func/_F_0800F8EC.S"
F_0800F998:
    .include "func/_F_0800F998.S"
F_0800F9DC:
    .include "func/_F_0800F9DC.S"
F_0800FA38:
    .include "func/_F_0800FA38.S"
F_0800FBDC:
    .include "func/_F_0800FBDC.S"
F_0800FD80:
    .include "func/_F_0800FD80.S"
F_0800FE60:
    .include "func/_F_0800FE60.S"
F_0800FF40:
    .include "func/_F_0800FF40.S"
F_0800FFA8:
    .include "func/_F_0800FFA8.S"
F_08010010:
    .include "func/_F_08010010.S"
F_08010060:
    .include "func/_F_08010060.S"
F_08010248:
    .include "func/_F_08010248.S"
F_08010270:
    .include "func/_F_08010270.S"
F_080103A8:
    .include "func/_F_080103A8.S"
F_0801045C:
    .include "func/_F_0801045C.S"
F_08010570:
    .include "func/_F_08010570.S"
F_08010724:
    .include "func/_F_08010724.S"
F_08010814:
    .include "func/_F_08010814.S"
F_08010A30:
    .include "func/_F_08010A30.S"
    .include "func/showConfirmationPrompt.S"
F_08010BEC:
    .include "func/_F_08010BEC.S"
F_08010C10:
    .include "func/_F_08010C10.S"
F_08010C4C:
    .include "func/_F_08010C4C.S"
F_08010C78:
    .include "func/_F_08010C78.S"
F_08010CAC:
    .include "func/_F_08010CAC.S"
F_08010CDC:
    .include "func/_F_08010CDC.S"
F_08010D64:
    .include "func/_F_08010D64.S"
F_08010D70:
    .include "func/_F_08010D70.S"
F_08010DE4:
    .include "func/_F_08010DE4.S"
F_08010EEC:
    .include "func/_F_08010EEC.S"
    .include "func/countEmptyFieldSlots.S"
F_08010FA4:
    .include "func/_F_08010FA4.S"
F_0801100C:
    .include "func/_F_0801100C.S"
F_08011074:
    .include "func/_F_08011074.S"
F_080110DC:
    .include "func/_F_080110DC.S"
F_08011120:
    .include "func/_F_08011120.S"
F_0801112C:
    .include "func/_F_0801112C.S"
F_08011170:
    .include "func/_F_08011170.S"
F_080111B8:
    .include "func/_F_080111B8.S"
F_08011228:
    .include "func/_F_08011228.S"
F_08011270:
    .include "func/_F_08011270.S"
F_08011300:
    .include "func/_F_08011300.S"
F_080113E4:
    .include "func/_F_080113E4.S"
F_08011468:
    .include "func/_F_08011468.S"
F_08011598:
    .include "func/_F_08011598.S"
F_08011680:
    .include "func/_F_08011680.S"
F_08011718:
    .include "func/_F_08011718.S"
F_080117A0:
    .include "func/_F_080117A0.S"
F_080118D0:
    .include "func/_F_080118D0.S"
F_08011A08:
    .include "func/_F_08011A08.S"
F_08011A88:
    .include "func/_F_08011A88.S"
F_08011B30:
    .include "func/_F_08011B30.S"
F_08011C10:
    .include "func/_F_08011C10.S"
F_080122EC:
    .include "func/_F_080122EC.S"
F_08012304:
    .include "func/_F_08012304.S"
F_0801231C:
    .include "func/_F_0801231C.S"
F_0801240C:
    .include "func/_F_0801240C.S"
F_08012460:
    .include "func/_F_08012460.S"
F_080159B8:
    .include "func/_F_080159B8.S"
F_080159E0:
    .include "func/_F_080159E0.S"
F_080159F4:
    .include "func/_F_080159F4.S"
F_08015A08:
    .include "func/_F_08015A08.S"
F_08015A24:
    .include "func/_F_08015A24.S"
F_08015A40:
    .include "func/_F_08015A40.S"
F_08015A58:
    .include "func/_F_08015A58.S"
F_08015A90:
    .include "func/_F_08015A90.S"
F_08015B80:
    .include "func/_F_08015B80.S"
F_08015C40:
    .include "func/_F_08015C40.S"
F_08015C78:
    .include "func/_F_08015C78.S"
F_08015D88:
    .include "func/_F_08015D88.S"
    .include "func/sendCardToGraveyard.S"
F_08015E78:
    .include "func/_F_08015E78.S"
    .include "func/processCardActions.S"
    .include "func/cleanupCardActions.S"
F_080184C0:
    .include "func/_F_080184C0.S"
F_080184EC:
    .include "func/_F_080184EC.S"
F_08018518:
    .include "func/_F_08018518.S"
F_08018544:
    .include "func/_F_08018544.S"
F_08018570:
    .include "func/_F_08018570.S"
F_0801859C:
    .include "func/_F_0801859C.S"
F_080185D4:
    .include "func/_F_080185D4.S"
F_08018794:
    .include "func/_F_08018794.S"
F_08018850:
    .include "func/_F_08018850.S"
F_080188AC:
    .include "func/_F_080188AC.S"
F_08019598:
    .include "func/_F_08019598.S"
F_080195A8:
    .include "func/_F_080195A8.S"
F_080195D8:
    .include "func/_F_080195D8.S"
F_08019670:
    .include "func/_F_08019670.S"
F_08019718:
    .include "func/_F_08019718.S"
F_080197A8:
    .include "func/_F_080197A8.S"
F_0801985C:
    .include "func/_F_0801985C.S"
F_08019870:
    .include "func/_F_08019870.S"
F_08019884:
    .include "func/_F_08019884.S"
F_08019BDC:
    .include "func/_F_08019BDC.S"
F_0801A2BC:
    .include "func/_F_0801A2BC.S"
F_0801A36C:
    .include "func/_F_0801A36C.S"
F_0801A5BC:
    .include "func/_F_0801A5BC.S"
F_0801A600:
    .include "func/_F_0801A600.S"
F_0801A8A4:
    .include "func/_F_0801A8A4.S"
F_0801AA64:
    .include "func/_F_0801AA64.S"
F_0801AA84:
    .include "func/_F_0801AA84.S"
F_0801AAA4:
    .include "func/_F_0801AAA4.S"
F_0801AAD4:
    .include "func/_F_0801AAD4.S"
F_0801AB04:
    .include "func/_F_0801AB04.S"
F_0801AB34:
    .include "func/_F_0801AB34.S"
F_0801AB64:
    .include "func/_F_0801AB64.S"
F_0801ABD0:
    .include "func/_F_0801ABD0.S"
F_0801ABF0:
    .include "func/_F_0801ABF0.S"
F_0801AD6C:
    .include "func/_F_0801AD6C.S"
F_0801AE7C:
    .include "func/_F_0801AE7C.S"
F_0801B28C:
    .include "func/_F_0801B28C.S"
F_0801B3BC:
    .include "func/_F_0801B3BC.S"
F_0801B520:
    .include "func/_F_0801B520.S"
F_0801B610:
    .include "func/_F_0801B610.S"
F_0801B650:
    .include "func/_F_0801B650.S"
F_0801B724:
    .include "func/_F_0801B724.S"
F_0801B808:
    .include "func/_F_0801B808.S"
F_0801B85C:
    .include "func/_F_0801B85C.S"
F_0801B8B4:
    .include "func/_F_0801B8B4.S"
F_0801B8E0:
    .include "func/_F_0801B8E0.S"
F_0801B944:
    .include "func/_F_0801B944.S"
F_0801B9A0:
    .include "func/_F_0801B9A0.S"
F_0801B9F4:
    .include "func/_F_0801B9F4.S"
F_0801BA28:
    .include "func/_F_0801BA28.S"
F_0801BA5C:
    .include "func/_F_0801BA5C.S"
F_0801BAA4:
    .include "func/_F_0801BAA4.S"
F_0801BAF4:
    .include "func/_F_0801BAF4.S"
F_0801BB3C:
    .include "func/_F_0801BB3C.S"
F_0801BB88:
    .include "func/_F_0801BB88.S"
F_0801BBD4:
    .include "func/_F_0801BBD4.S"
F_0801BC1C:
    .include "func/_F_0801BC1C.S"
F_0801BCCC:
    .include "func/_F_0801BCCC.S"
F_0801BD24:
    .include "func/_F_0801BD24.S"
F_0801BD6C:
    .include "func/_F_0801BD6C.S"
F_0801BDB4:
    .include "func/_F_0801BDB4.S"
F_0801C148:
    .include "func/_F_0801C148.S"
F_0801C320:
    .include "func/_F_0801C320.S"
F_0801C4C8:
    .include "func/_F_0801C4C8.S"
F_0801C4F4:
    .include "func/_F_0801C4F4.S"
F_0801C534:
    .include "func/_F_0801C534.S"
F_0801C560:
    .include "func/_F_0801C560.S"
F_0801C58C:
    .include "func/_F_0801C58C.S"
F_0801C5B0:
    .include "func/_F_0801C5B0.S"
F_0801C5D4:
    .include "func/_F_0801C5D4.S"
F_0801C624:
    .include "func/_F_0801C624.S"
F_0801C6B0:
    .include "func/_F_0801C6B0.S"
F_0801C7E0:
    .include "func/_F_0801C7E0.S"
F_0801C80C:
    .include "func/_F_0801C80C.S"
F_0801C8BC:
    .include "func/_F_0801C8BC.S"
F_0801C92C:
    .include "func/_F_0801C92C.S"
F_0801C988:
    .include "func/_F_0801C988.S"
F_0801C9B0:
    .include "func/_F_0801C9B0.S"
F_0801CB00:
    .include "func/_F_0801CB00.S"
F_0801CD44:
    .include "func/_F_0801CD44.S"
F_0801CE1C:
    .include "func/_F_0801CE1C.S"
F_0801CFCC:
    .include "func/_F_0801CFCC.S"
F_0801D01C:
    .include "func/_F_0801D01C.S"
F_0801D06C:
    .include "func/_F_0801D06C.S"
F_0801D0BC:
    .include "func/_F_0801D0BC.S"
F_0801D17C:
    .include "func/_F_0801D17C.S"
F_0801D20C:
    .include "func/_F_0801D20C.S"
F_0801D2CC:
    .include "func/_F_0801D2CC.S"
F_0801D32C:
    .include "func/_F_0801D32C.S"
F_0801D4F4:
    .include "func/_F_0801D4F4.S"
F_0801D7DC:
    .include "func/_F_0801D7DC.S"
F_0801DBB4:
    .include "func/_F_0801DBB4.S"
F_0801DCC4:
    .include "func/_F_0801DCC4.S"
F_0801DD1C:
    .include "func/_F_0801DD1C.S"
F_0801DD70:
    .include "func/_F_0801DD70.S"
F_0801DDB4:
    .include "func/_F_0801DDB4.S"
F_0801DDF8:
    .include "func/_F_0801DDF8.S"
F_0801DE4C:
    .include "func/_F_0801DE4C.S"
F_0801DEA4:
    .include "func/_F_0801DEA4.S"
F_0801DF60:
    .include "func/_F_0801DF60.S"
F_0801E01C:
    .include "func/_F_0801E01C.S"
F_0801E168:
    .include "func/_F_0801E168.S"
F_0801E4F0:
    .include "func/_F_0801E4F0.S"
F_0801E5E0:
    .include "func/_F_0801E5E0.S"
F_0801E66C:
    .include "func/_F_0801E66C.S"
F_0801E748:
    .include "func/_F_0801E748.S"
F_0801E838:
    .include "func/_F_0801E838.S"
F_0801E8E4:
    .include "func/_F_0801E8E4.S"
F_0801E964:
    .include "func/_F_0801E964.S"
F_0801E9BC:
    .include "func/_F_0801E9BC.S"
F_0801EA14:
    .include "func/_F_0801EA14.S"
F_0801EA68:
    .include "func/_F_0801EA68.S"
F_0801EABC:
    .include "func/_F_0801EABC.S"
F_0801EB1C:
    .include "func/_F_0801EB1C.S"
F_0801EB48:
    .include "func/_F_0801EB48.S"
F_0801EB6C:
    .include "func/_F_0801EB6C.S"
F_0801EBBC:
    .include "func/_F_0801EBBC.S"
F_0801EC14:
    .include "func/_F_0801EC14.S"
F_0801EC6C:
    .include "func/_F_0801EC6C.S"
F_0801ECC4:
    .include "func/_F_0801ECC4.S"
F_0801ED1C:
    .include "func/_F_0801ED1C.S"
F_0801ED74:
    .include "func/_F_0801ED74.S"
F_0801EDCC:
    .include "func/_F_0801EDCC.S"
F_0801EE2C:
    .include "func/_F_0801EE2C.S"
F_0801EEA8:
    .include "func/_F_0801EEA8.S"
F_0801EF08:
    .include "func/_F_0801EF08.S"
F_0801EF6C:
    .include "func/_F_0801EF6C.S"
F_0801EFD4:
    .include "func/_F_0801EFD4.S"
F_0801F024:
    .include "func/_F_0801F024.S"
F_0801F074:
    .include "func/_F_0801F074.S"
F_0801F0C4:
    .include "func/_F_0801F0C4.S"
F_0801F114:
    .include "func/_F_0801F114.S"
F_0801F164:
    .include "func/_F_0801F164.S"
F_0801F1F4:
    .include "func/_F_0801F1F4.S"
F_0801F2DC:
    .include "func/_F_0801F2DC.S"
F_0801F304:
    .include "func/_F_0801F304.S"
F_0801F35C:
    .include "func/_F_0801F35C.S"
F_0801F3B4:
    .include "func/_F_0801F3B4.S"
F_0801F400:
    .include "func/_F_0801F400.S"
F_0801F484:
    .include "func/_F_0801F484.S"
F_0801F4C0:
    .include "func/_F_0801F4C0.S"
F_0801F770:
    .include "func/_F_0801F770.S"
F_0801F7F4:
    .include "func/_F_0801F7F4.S"
F_0801F884:
    .include "func/_F_0801F884.S"
F_0801F900:
    .include "func/_F_0801F900.S"
F_0801F928:
    .include "func/_F_0801F928.S"
F_0801F980:
    .include "func/_F_0801F980.S"
F_0801FC5C:
    .include "func/_F_0801FC5C.S"
F_080201A8:
    .include "func/_F_080201A8.S"
F_080202DC:
    .include "func/_F_080202DC.S"
F_080204D4:
    .include "func/_F_080204D4.S"
F_080205E0:
    .include "func/_F_080205E0.S"
F_08021A78:
    .include "func/_F_08021A78.S"
F_08021A90:
    .include "func/_F_08021A90.S"
F_08021D78:
    .include "func/_F_08021D78.S"
F_08021F80:
    .include "func/_F_08021F80.S"
    .include "func/drawDialogueText.S"
    .include "func/drawDialogueNumber.S"
F_08022084:
    .include "func/_F_08022084.S"
F_080220D4:
    .include "func/_F_080220D4.S"
F_08022124:
    .include "func/_F_08022124.S"
F_08022868:
    .include "func/_F_08022868.S"
F_08022A88:
    .include "func/_F_08022A88.S"
F_08022B6C:
    .include "func/_F_08022B6C.S"
F_08022C90:
    .include "func/_F_08022C90.S"
F_08023078:
    .include "func/_F_08023078.S"
F_08023154:
    .include "func/_F_08023154.S"
F_080233A4:
    .include "func/_F_080233A4.S"
F_080234F4:
    .include "func/_F_080234F4.S"
F_080236C4:
    .include "func/_F_080236C4.S"
F_08023978:
    .include "func/_F_08023978.S"
F_08023A48:
    .include "func/_F_08023A48.S"
F_08023D6C:
    .include "func/_F_08023D6C.S"
F_0802503C:
    .include "func/_F_0802503C.S"
F_080253E4:
    .include "func/_F_080253E4.S"
    .include "func/checkDuelPhaseValid.S"
F_08025538:
    .include "func/_F_08025538.S"
F_08025664:
    .include "func/_F_08025664.S"
    .include "func/checkExodiaPieces.S"
    .include "func/checkBoardDestinyFiveCards.S"
    .include "func/handleWinCondition.S"
F_08025CA8:
    .include "func/_F_08025CA8.S"
F_08025D58:
    .include "func/_F_08025D58.S"
F_080260CC:
    .include "func/_F_080260CC.S"
F_08026250:
    .include "func/_F_08026250.S"
F_08026614:
    .include "func/_F_08026614.S"
F_080268C0:
    .include "func/_F_080268C0.S"
F_08026970:
    .include "func/_F_08026970.S"
F_080269D0:
    .include "func/_F_080269D0.S"
F_08026A3C:
    .include "func/_F_08026A3C.S"
F_08026A70:
    .include "func/_F_08026A70.S"
F_08026AA4:
    .include "func/_F_08026AA4.S"
F_08026AC0:
    .include "func/_F_08026AC0.S"
F_08026ADC:
    .include "func/_F_08026ADC.S"
F_08026B28:
    .include "func/_F_08026B28.S"
F_08026B74:
    .include "func/_F_08026B74.S"
F_08026B94:
    .include "func/_F_08026B94.S"
F_08026C34:
    .include "func/_F_08026C34.S"
F_08026C74:
    .include "func/_F_08026C74.S"
F_08026CD0:
    .include "func/_F_08026CD0.S"
F_08026D20:
    .include "func/_F_08026D20.S"
F_08026D24:
    .include "func/_F_08026D24.S"
F_08026D54:
    .include "func/_F_08026D54.S"
F_08026D84:
    .include "func/_F_08026D84.S"
F_08026DC0:
    .include "func/_F_08026DC0.S"
F_08026DF4:
    .include "func/_F_08026DF4.S"
F_08026E1C:
    .include "func/_F_08026E1C.S"
F_08026E2C:
    .include "func/_F_08026E2C.S"
F_08026E60:
    .include "func/_F_08026E60.S"
F_08026E9C:
    .include "func/_F_08026E9C.S"
F_08026EE4:
    .include "func/_F_08026EE4.S"
F_08026F30:
    .include "func/_F_08026F30.S"
F_08026F80:
    .include "func/_F_08026F80.S"
F_0802703C:
    .include "func/_F_0802703C.S"
F_08027140:
    .include "func/_F_08027140.S"
F_08027224:
    .include "func/_F_08027224.S"
F_08027308:
    .include "func/_F_08027308.S"
F_080273EC:
    .include "func/_F_080273EC.S"
F_08027500:
    .include "func/_F_08027500.S"
F_080275C8:
    .include "func/_F_080275C8.S"
F_08027694:
    .include "func/_F_08027694.S"
F_0802775C:
    .include "func/_F_0802775C.S"
F_080277AC:
    .include "func/_F_080277AC.S"
F_0802794C:
    .include "func/_F_0802794C.S"
F_08027D3C:
    .include "func/_F_08027D3C.S"
F_080293DC:
    .include "func/_F_080293DC.S"
F_08029430:
    .include "func/_F_08029430.S"
F_08029450:
    .include "func/_F_08029450.S"
F_0802955C:
    .include "func/_F_0802955C.S"
F_080295E4:
    .include "func/_F_080295E4.S"
F_080296D0:
    .include "func/_F_080296D0.S"
F_08029F70:
    .include "func/_F_08029F70.S"
F_0802A008:
    .include "func/_F_0802A008.S"
F_0802A038:
    .include "func/_F_0802A038.S"
F_0802A098:
    .include "func/_F_0802A098.S"
F_0802A108:
    .include "func/_F_0802A108.S"
F_0802A1B8:
    .include "func/_F_0802A1B8.S"
F_0802A218:
    .include "func/_F_0802A218.S"
F_0802A25C:
    .include "func/_F_0802A25C.S"
F_0802A3D4:
    .include "func/_F_0802A3D4.S"
F_0802A460:
    .include "func/_F_0802A460.S"
F_0802A4B8:
    .include "func/_F_0802A4B8.S"
F_0802A540:
    .include "func/_F_0802A540.S"
F_0802A5A0:
    .include "func/_F_0802A5A0.S"
F_0802A608:
    .include "func/_F_0802A608.S"
F_0802A670:
    .include "func/_F_0802A670.S"
F_0802A750:
    .include "func/_F_0802A750.S"
F_0802A7CC:
    .include "func/_F_0802A7CC.S"
F_0802A8A4:
    .include "func/_F_0802A8A4.S"
F_0802A8DC:
    .include "func/_F_0802A8DC.S"
F_0802A92C:
    .include "func/_F_0802A92C.S"
F_0802A98C:
    .include "func/_F_0802A98C.S"
F_0802A9EC:
    .include "func/_F_0802A9EC.S"
F_0802AABC:
    .include "func/_F_0802AABC.S"
F_0802AB4C:
    .include "func/_F_0802AB4C.S"
F_0802ABAC:
    .include "func/_F_0802ABAC.S"
F_0802AC1C:
    .include "func/_F_0802AC1C.S"
F_0802AC78:
    .include "func/_F_0802AC78.S"
F_0802ACD8:
    .include "func/_F_0802ACD8.S"
F_0802AD40:
    .include "func/_F_0802AD40.S"
F_0802ADA4:
    .include "func/_F_0802ADA4.S"
F_0802AE48:
    .include "func/_F_0802AE48.S"
F_0802AEB4:
    .include "func/_F_0802AEB4.S"
F_0802B02C:
    .include "func/_F_0802B02C.S"
F_0802B140:
    .include "func/_F_0802B140.S"
F_0802B1A4:
    .include "func/_F_0802B1A4.S"
F_0802B20C:
    .include "func/_F_0802B20C.S"
F_0802B2E4:
    .include "func/_F_0802B2E4.S"
F_0802B334:
    .include "func/_F_0802B334.S"
F_0802B38C:
    .include "func/_F_0802B38C.S"
F_0802B46C:
    .include "func/_F_0802B46C.S"
F_0802B4F4:
    .include "func/_F_0802B4F4.S"
F_0802B564:
    .include "func/_F_0802B564.S"
F_0802B640:
    .include "func/_F_0802B640.S"
F_0802B6D4:
    .include "func/_F_0802B6D4.S"
F_0802B744:
    .include "func/_F_0802B744.S"
F_0802B8F0:
    .include "func/_F_0802B8F0.S"
F_0802BA2C:
    .include "func/_F_0802BA2C.S"
F_0802BA8C:
    .include "func/_F_0802BA8C.S"
F_0802BB30:
    .include "func/_F_0802BB30.S"
F_0802BB88:
    .include "func/_F_0802BB88.S"
F_0802BBF8:
    .include "func/_F_0802BBF8.S"
F_0802BCE4:
    .include "func/_F_0802BCE4.S"
F_0802BDF0:
    .include "func/_F_0802BDF0.S"
F_0802BE6C:
    .include "func/_F_0802BE6C.S"
F_0802BFA0:
    .include "func/_F_0802BFA0.S"
F_0802C0C0:
    .include "func/_F_0802C0C0.S"
F_0802C13C:
    .include "func/_F_0802C13C.S"
F_0802C1F4:
    .include "func/_F_0802C1F4.S"
F_0802C2B8:
    .include "func/_F_0802C2B8.S"
F_0802C354:
    .include "func/_F_0802C354.S"
F_0802C3E0:
    .include "func/_F_0802C3E0.S"
F_0802C464:
    .include "func/_F_0802C464.S"
F_0802C508:
    .include "func/_F_0802C508.S"
F_0802C5E0:
    .include "func/_F_0802C5E0.S"
F_0802C708:
    .include "func/_F_0802C708.S"
F_0802C788:
    .include "func/_F_0802C788.S"
F_0802C808:
    .include "func/_F_0802C808.S"
F_0802C898:
    .include "func/_F_0802C898.S"
F_0802C920:
    .include "func/_F_0802C920.S"
F_0802CAAC:
    .include "func/_F_0802CAAC.S"
F_0802CB88:
    .include "func/_F_0802CB88.S"
F_0802CC50:
    .include "func/_F_0802CC50.S"
F_0802CCD4:
    .include "func/_F_0802CCD4.S"
F_0802CDB4:
    .include "func/_F_0802CDB4.S"
F_0802CE3C:
    .include "func/_F_0802CE3C.S"
F_0802CED0:
    .include "func/_F_0802CED0.S"
F_0802CF44:
    .include "func/_F_0802CF44.S"
F_0802CFE4:
    .include "func/_F_0802CFE4.S"
F_0802D130:
    .include "func/_F_0802D130.S"
F_0802D1C0:
    .include "func/_F_0802D1C0.S"
F_0802D23C:
    .include "func/_F_0802D23C.S"
F_0802D338:
    .include "func/_F_0802D338.S"
F_0802D6EC:
    .include "func/_F_0802D6EC.S"
F_0802D840:
    .include "func/_F_0802D840.S"
F_0802D88C:
    .include "func/_F_0802D88C.S"
F_0802D9AC:
    .include "func/_F_0802D9AC.S"
F_0802D9C0:
    .include "func/_F_0802D9C0.S"
F_0802DA7C:
    .include "func/_F_0802DA7C.S"
F_0802DBAC:
    .include "func/_F_0802DBAC.S"
F_0802DBDC:
    .include "func/_F_0802DBDC.S"
F_0802DCA0:
    .include "func/_F_0802DCA0.S"
F_0802DDB4:
    .include "func/_F_0802DDB4.S"
F_0802DE2C:
    .include "func/_F_0802DE2C.S"
F_0802DEA0:
    .include "func/_F_0802DEA0.S"
F_0802DEF0:
    .include "func/_F_0802DEF0.S"
F_0802E010:
    .include "func/_F_0802E010.S"
F_0802E060:
    .include "func/_F_0802E060.S"
F_0802E1F8:
    .include "func/_F_0802E1F8.S"
F_0802E2A4:
    .include "func/_F_0802E2A4.S"
F_0802E380:
    .include "func/_F_0802E380.S"
F_0802E564:
    .include "func/_F_0802E564.S"
F_0802E5E8:
    .include "func/_F_0802E5E8.S"
F_0802E734:
    .include "func/_F_0802E734.S"
F_0802E8D4:
    .include "func/_F_0802E8D4.S"
F_0802EA74:
    .include "func/_F_0802EA74.S"
F_0802EAA4:
    .include "func/_F_0802EAA4.S"
F_0802EAC0:
    .include "func/_F_0802EAC0.S"
F_0802EB7C:
    .include "func/_F_0802EB7C.S"
F_0802EC38:
    .include "func/_F_0802EC38.S"
F_0802ED5C:
    .include "func/_F_0802ED5C.S"
F_0802EFAC:
    .include "func/_F_0802EFAC.S"
F_0802F124:
    .include "func/_F_0802F124.S"
F_0802F200:
    .include "func/_F_0802F200.S"
F_0802F73C:
    .include "func/_F_0802F73C.S"
F_0802F9C4:
    .include "func/_F_0802F9C4.S"
F_080301C8:
    .include "func/_F_080301C8.S"
F_08030280:
    .include "func/_F_08030280.S"
F_08030304:
    .include "func/_F_08030304.S"
F_08030330:
    .include "func/_F_08030330.S"
F_080303D8:
    .include "func/_F_080303D8.S"
F_08030834:
    .include "func/_F_08030834.S"
F_08031070:
    .include "func/_F_08031070.S"
F_08031174:
    .include "func/_F_08031174.S"
F_080311CC:
    .include "func/_F_080311CC.S"
F_0803123C:
    .include "func/_F_0803123C.S"
F_0803146C:
    .include "func/_F_0803146C.S"
F_080314B4:
    .include "func/_F_080314B4.S"
F_08031540:
    .include "func/_F_08031540.S"
F_080315DC:
    .include "func/_F_080315DC.S"
    .include "func/effectActivationGatekeeper.S"
F_080317F8:
    .include "func/_F_080317F8.S"
F_08031824:
    .include "func/_F_08031824.S"
F_080318A8:
    .include "func/_F_080318A8.S"
F_080318E4:
    .include "func/_F_080318E4.S"
F_08031940:
    .include "func/_F_08031940.S"
F_0803196C:
    .include "func/_F_0803196C.S"
F_08031A0C:
    .include "func/_F_08031A0C.S"
F_08031A34:
    .include "func/_F_08031A34.S"
F_08031A6C:
    .include "func/_F_08031A6C.S"
F_08031B24:
    .include "func/_F_08031B24.S"
F_08031B84:
    .include "func/_F_08031B84.S"
F_08031C1C:
    .include "func/_F_08031C1C.S"
F_08031D48:
    .include "func/_F_08031D48.S"
F_08031DA8:
    .include "func/_F_08031DA8.S"
F_08031DD0:
    .include "func/_F_08031DD0.S"
F_08031E2C:
    .include "func/_F_08031E2C.S"
F_08031EA4:
    .include "func/_F_08031EA4.S"
F_08031FD0:
    .include "func/_F_08031FD0.S"
F_0803200C:
    .include "func/_F_0803200C.S"
F_08032048:
    .include "func/_F_08032048.S"
F_0803209C:
    .include "func/_F_0803209C.S"
F_080320BC:
    .include "func/_F_080320BC.S"
F_080320EC:
    .include "func/_F_080320EC.S"
F_080321F0:
    .include "func/_F_080321F0.S"
F_08032250:
    .include "func/_F_08032250.S"
F_08032270:
    .include "func/_F_08032270.S"
F_08032294:
    .include "func/_F_08032294.S"
F_080322F4:
    .include "func/_F_080322F4.S"
F_0803239C:
    .include "func/_F_0803239C.S"
F_0803240C:
    .include "func/_F_0803240C.S"
F_08032470:
    .include "func/_F_08032470.S"
F_08032578:
    .include "func/_F_08032578.S"
F_080325A0:
    .include "func/_F_080325A0.S"
F_080325D0:
    .include "func/_F_080325D0.S"
F_08032614:
    .include "func/_F_08032614.S"
F_08032640:
    .include "func/_F_08032640.S"
F_08032CE4:
    .include "func/_F_08032CE4.S"
F_08032DA4:
    .include "func/_F_08032DA4.S"
F_08032E44:
    .include "func/_F_08032E44.S"
F_08032E74:
    .include "func/_F_08032E74.S"
F_08033010:
    .include "func/_F_08033010.S"
F_08033180:
    .include "func/_F_08033180.S"
F_080331C8:
    .include "func/_F_080331C8.S"
F_08033254:
    .include "func/_F_08033254.S"
F_080332D4:
    .include "func/_F_080332D4.S"
F_08033370:
    .include "func/_F_08033370.S"
F_08033398:
    .include "func/_F_08033398.S"
F_08033710:
    .include "func/_F_08033710.S"
F_08033760:
    .include "func/_F_08033760.S"
F_080337C8:
    .include "func/_F_080337C8.S"
F_08033890:
    .include "func/_F_08033890.S"
F_08033944:
    .include "func/_F_08033944.S"
F_08033AF0:
    .include "func/_F_08033AF0.S"
F_08033BA0:
    .include "func/_F_08033BA0.S"
F_08033BE0:
    .include "func/_F_08033BE0.S"
F_08033D7C:
    .include "func/_F_08033D7C.S"
F_08033E00:
    .include "func/_F_08033E00.S"
F_08033EAC:
    .include "func/_F_08033EAC.S"
F_08033FB0:
    .include "func/_F_08033FB0.S"
F_08034104:
    .include "func/_F_08034104.S"
F_080341C4:
    .include "func/_F_080341C4.S"
F_08034230:
    .include "func/_F_08034230.S"
F_08034430:
    .include "func/_F_08034430.S"
F_080344B0:
    .include "func/_F_080344B0.S"
F_0803451C:
    .include "func/_F_0803451C.S"
F_08034718:
    .include "func/_F_08034718.S"
F_08034770:
    .include "func/_F_08034770.S"
F_080347F8:
    .include "func/_F_080347F8.S"
F_080348CC:
    .include "func/_F_080348CC.S"
F_080349B4:
    .include "func/_F_080349B4.S"
F_080349E4:
    .include "func/_F_080349E4.S"
F_08034B14:
    .include "func/_F_08034B14.S"
F_08034B70:
    .include "func/_F_08034B70.S"
F_08034C50:
    .include "func/_F_08034C50.S"
F_08034C94:
    .include "func/_F_08034C94.S"
F_08034D00:
    .include "func/_F_08034D00.S"
F_08034DB8:
    .include "func/_F_08034DB8.S"
F_08034DE8:
    .include "func/_F_08034DE8.S"
F_08034E70:
    .include "func/_F_08034E70.S"
F_08034E9C:
    .include "func/_F_08034E9C.S"
F_08034F04:
    .include "func/_F_08034F04.S"
F_08035090:
    .include "func/_F_08035090.S"
F_08035164:
    .include "func/_F_08035164.S"
F_080351E8:
    .include "func/_F_080351E8.S"
F_08035290:
    .include "func/_F_08035290.S"
F_08035350:
    .include "func/_F_08035350.S"
F_080353D4:
    .include "func/_F_080353D4.S"
F_08035418:
    .include "func/_F_08035418.S"
F_0803545C:
    .include "func/_F_0803545C.S"
F_080354A4:
    .include "func/_F_080354A4.S"
F_08035524:
    .include "func/_F_08035524.S"
F_080355D8:
    .include "func/_F_080355D8.S"
F_080356B8:
    .include "func/_F_080356B8.S"
F_08035718:
    .include "func/_F_08035718.S"
F_0803577C:
    .include "func/_F_0803577C.S"
F_080357C8:
    .include "func/_F_080357C8.S"
F_08035888:
    .include "func/_F_08035888.S"
F_0803596C:
    .include "func/_F_0803596C.S"
F_08035BA4:
    .include "func/_F_08035BA4.S"
F_08035DA0:
    .include "func/_F_08035DA0.S"
F_08035E50:
    .include "func/_F_08035E50.S"
F_08035E74:
    .include "func/_F_08035E74.S"
F_08035EEC:
    .include "func/_F_08035EEC.S"
F_08036058:
    .include "func/_F_08036058.S"
F_080360B0:
    .include "func/_F_080360B0.S"
F_0803624C:
    .include "func/_F_0803624C.S"
F_08036428:
    .include "func/_F_08036428.S"
F_080364A8:
    .include "func/_F_080364A8.S"
F_08036508:
    .include "func/_F_08036508.S"
F_080365C8:
    .include "func/_F_080365C8.S"
F_08036660:
    .include "func/_F_08036660.S"
F_080366A0:
    .include "func/_F_080366A0.S"
F_0803675C:
    .include "func/_F_0803675C.S"
F_08036978:
    .include "func/_F_08036978.S"
F_08036AD0:
    .include "func/_F_08036AD0.S"
F_08036C1C:
    .include "func/_F_08036C1C.S"
F_08036CA4:
    .include "func/_F_08036CA4.S"
F_08036D08:
    .include "func/_F_08036D08.S"
F_08036D80:
    .include "func/_F_08036D80.S"
F_08036E34:
    .include "func/_F_08036E34.S"
F_080370A8:
    .include "func/_F_080370A8.S"
F_080370F8:
    .include "func/_F_080370F8.S"
F_0803711C:
    .include "func/_F_0803711C.S"
F_080371E4:
    .include "func/_F_080371E4.S"
F_08037268:
    .include "func/_F_08037268.S"
F_08037314:
    .include "func/_F_08037314.S"
F_08037338:
    .include "func/_F_08037338.S"
F_080373A8:
    .include "func/_F_080373A8.S"
F_080374E4:
    .include "func/_F_080374E4.S"
F_08037678:
    .include "func/_F_08037678.S"
F_080376F4:
    .include "func/_F_080376F4.S"
F_08037858:
    .include "func/_F_08037858.S"
F_080378F0:
    .include "func/_F_080378F0.S"
F_080379BC:
    .include "func/_F_080379BC.S"
F_08037A44:
    .include "func/_F_08037A44.S"
F_08037B28:
    .include "func/_F_08037B28.S"
F_08037C4C:
    .include "func/_F_08037C4C.S"
F_08037CAC:
    .include "func/_F_08037CAC.S"
F_08037CD0:
    .include "func/_F_08037CD0.S"
F_08037D38:
    .include "func/_F_08037D38.S"
F_08037E34:
    .include "func/_F_08037E34.S"
F_08037FE0:
    .include "func/_F_08037FE0.S"
F_080380D4:
    .include "func/_F_080380D4.S"
F_08038144:
    .include "func/_F_08038144.S"
F_08038220:
    .include "func/_F_08038220.S"
F_08038358:
    .include "func/_F_08038358.S"
F_08038424:
    .include "func/_F_08038424.S"
F_080384E0:
    .include "func/_F_080384E0.S"
F_08038568:
    .include "func/_F_08038568.S"
F_08038618:
    .include "func/_F_08038618.S"
F_0803865C:
    .include "func/_F_0803865C.S"
F_0803869C:
    .include "func/_F_0803869C.S"
F_08038BA0:
    .include "func/_F_08038BA0.S"
F_08038D68:
    .include "func/_F_08038D68.S"
F_08038DD0:
    .include "func/_F_08038DD0.S"
F_08038F70:
    .include "func/_F_08038F70.S"
F_08039058:
    .include "func/_F_08039058.S"
F_080390CC:
    .include "func/_F_080390CC.S"
F_08039100:
    .include "func/_F_08039100.S"
F_0803912C:
    .include "func/_F_0803912C.S"
F_08039300:
    .include "func/_F_08039300.S"
F_08039320:
    .include "func/_F_08039320.S"
F_08039460:
    .include "func/_F_08039460.S"
F_08039874:
    .include "func/_F_08039874.S"
F_080398C0:
    .include "func/_F_080398C0.S"
    .include "func/cardEffectHandlerCommon33cards.S"
F_08039A84:
    .include "func/_F_08039A84.S"
F_08039C40:
    .include "func/_F_08039C40.S"
F_08039DDC:
    .include "func/_F_08039DDC.S"
F_08039E50:
    .include "func/_F_08039E50.S"
F_08039F48:
    .include "func/_F_08039F48.S"
F_08039FF4:
    .include "func/_F_08039FF4.S"
F_0803A140:
    .include "func/_F_0803A140.S"
F_0803A1B0:
    .include "func/_F_0803A1B0.S"
F_0803A20C:
    .include "func/_F_0803A20C.S"
F_0803A48C:
    .include "func/_F_0803A48C.S"
F_0803A870:
    .include "func/_F_0803A870.S"
F_0803A93C:
    .include "func/_F_0803A93C.S"
F_0803A9E8:
    .include "func/_F_0803A9E8.S"
F_0803AA58:
    .include "func/_F_0803AA58.S"
F_0803AAF8:
    .include "func/_F_0803AAF8.S"
F_0803AB5C:
    .include "func/_F_0803AB5C.S"
F_0803AD58:
    .include "func/_F_0803AD58.S"
F_0803AEE8:
    .include "func/_F_0803AEE8.S"
F_0803AF9C:
    .include "func/_F_0803AF9C.S"
F_0803B024:
    .include "func/_F_0803B024.S"
F_0803B108:
    .include "func/_F_0803B108.S"
F_0803B160:
    .include "func/_F_0803B160.S"
F_0803B224:
    .include "func/_F_0803B224.S"
F_0803B2F4:
    .include "func/_F_0803B2F4.S"
    .include "func/cardEffectHandlerAtkDefChange24cards.S"
F_0803B40C:
    .include "func/_F_0803B40C.S"
F_0803B424:
    .include "func/_F_0803B424.S"
F_0803B468:
    .include "func/_F_0803B468.S"
    .include "func/returnZero.S"
F_0803B4A0:
    .include "func/_F_0803B4A0.S"
F_0803B518:
    .include "func/_F_0803B518.S"
F_0803B5F4:
    .include "func/_F_0803B5F4.S"
F_0803B6E4:
    .include "func/_F_0803B6E4.S"
F_0803B7C4:
    .include "func/_F_0803B7C4.S"
F_0803B7D0:
    .include "func/_F_0803B7D0.S"
F_0803B820:
    .include "func/_F_0803B820.S"
F_0803B8A0:
    .include "func/_F_0803B8A0.S"
F_0803BB04:
    .include "func/_F_0803BB04.S"
F_0803BB7C:
    .include "func/_F_0803BB7C.S"
F_0803BC28:
    .include "func/_F_0803BC28.S"
F_0803BE10:
    .include "func/_F_0803BE10.S"
F_0803BE1C:
    .include "func/_F_0803BE1C.S"
F_0803BE9C:
    .include "func/_F_0803BE9C.S"
F_0803C038:
    .include "func/_F_0803C038.S"
F_0803C168:
    .include "func/_F_0803C168.S"
F_0803C1D8:
    .include "func/_F_0803C1D8.S"
F_0803C458:
    .include "func/_F_0803C458.S"
F_0803C484:
    .include "func/_F_0803C484.S"
F_0803C928:
    .include "func/_F_0803C928.S"
F_0803C990:
    .include "func/_F_0803C990.S"
F_0803C9BC:
    .include "func/_F_0803C9BC.S"
F_0803CA38:
    .include "func/_F_0803CA38.S"
F_0803CA6C:
    .include "func/_F_0803CA6C.S"
F_0803CAB8:
    .include "func/_F_0803CAB8.S"
F_0803CB08:
    .include "func/_F_0803CB08.S"
F_0803CC10:
    .include "func/_F_0803CC10.S"
F_0803CC40:
    .include "func/_F_0803CC40.S"
F_0803CF00:
    .include "func/_F_0803CF00.S"
F_0803CF5C:
    .include "func/_F_0803CF5C.S"
F_0803D180:
    .include "func/_F_0803D180.S"
F_0803D1B0:
    .include "func/_F_0803D1B0.S"
F_0803D2F0:
    .include "func/_F_0803D2F0.S"
F_0803D3A8:
    .include "func/_F_0803D3A8.S"
F_0803D4E4:
    .include "func/_F_0803D4E4.S"
F_0803D674:
    .include "func/_F_0803D674.S"
F_0803D844:
    .include "func/_F_0803D844.S"
F_0803DC04:
    .include "func/_F_0803DC04.S"
F_0803DC38:
    .include "func/_F_0803DC38.S"
F_0803DC88:
    .include "func/_F_0803DC88.S"
F_0803DCE0:
    .include "func/_F_0803DCE0.S"
F_0803DFE4:
    .include "func/_F_0803DFE4.S"
F_0803E0CC:
    .include "func/_F_0803E0CC.S"
F_0803E3AC:
    .include "func/_F_0803E3AC.S"
F_0803E400:
    .include "func/_F_0803E400.S"
F_0803E458:
    .include "func/_F_0803E458.S"
F_0803E538:
    .include "func/_F_0803E538.S"
F_0803E5EC:
    .include "func/_F_0803E5EC.S"
F_0803E9E0:
    .include "func/_F_0803E9E0.S"
F_0803EB18:
    .include "func/_F_0803EB18.S"
F_0803EB98:
    .include "func/_F_0803EB98.S"
F_0803EC48:
    .include "func/_F_0803EC48.S"
F_0803EC88:
    .include "func/_F_0803EC88.S"
F_0803ED14:
    .include "func/_F_0803ED14.S"
F_0803EDEC:
    .include "func/_F_0803EDEC.S"
F_0803EE44:
    .include "func/_F_0803EE44.S"
F_0803EE78:
    .include "func/_F_0803EE78.S"
F_0803F0D4:
    .include "func/_F_0803F0D4.S"
F_0803F13C:
    .include "func/_F_0803F13C.S"
F_0803F1BC:
    .include "func/_F_0803F1BC.S"
F_0803F234:
    .include "func/_F_0803F234.S"
F_0803F268:
    .include "func/_F_0803F268.S"
F_0803F2E8:
    .include "func/_F_0803F2E8.S"
F_0803F4A0:
    .include "func/_F_0803F4A0.S"
F_0803F6F4:
    .include "func/_F_0803F6F4.S"
F_0803F75C:
    .include "func/_F_0803F75C.S"
F_0803F7BC:
    .include "func/_F_0803F7BC.S"
F_0803F8B4:
    .include "func/_F_0803F8B4.S"
F_0803F938:
    .include "func/_F_0803F938.S"
F_0803FA8C:
    .include "func/_F_0803FA8C.S"
F_0803FD30:
    .include "func/_F_0803FD30.S"
F_0803FFF4:
    .include "func/_F_0803FFF4.S"
F_08040080:
    .include "func/_F_08040080.S"
F_08040394:
    .include "func/_F_08040394.S"
F_08040820:
    .include "func/_F_08040820.S"
F_080408F4:
    .include "func/_F_080408F4.S"
F_08040AD8:
    .include "func/_F_08040AD8.S"
F_08040E30:
    .include "func/_F_08040E30.S"
F_08041104:
    .include "func/_F_08041104.S"
F_080412D4:
    .include "func/_F_080412D4.S"
F_08041690:
    .include "func/_F_08041690.S"
F_08041730:
    .include "func/_F_08041730.S"
F_08041778:
    .include "func/_F_08041778.S"
F_080417D8:
    .include "func/_F_080417D8.S"
F_08041AC4:
    .include "func/_F_08041AC4.S"
F_08041AF4:
    .include "func/_F_08041AF4.S"
F_08041B5C:
    .include "func/_F_08041B5C.S"
F_08041BD0:
    .include "func/_F_08041BD0.S"
F_08041E64:
    .include "func/_F_08041E64.S"
F_08041E84:
    .include "func/_F_08041E84.S"
F_08041F04:
    .include "func/_F_08041F04.S"
F_08041FD4:
    .include "func/_F_08041FD4.S"
F_08042078:
    .include "func/_F_08042078.S"
F_08042174:
    .include "func/_F_08042174.S"
F_08042228:
    .include "func/_F_08042228.S"
F_080422E8:
    .include "func/_F_080422E8.S"
F_08042404:
    .include "func/_F_08042404.S"
F_08042598:
    .include "func/_F_08042598.S"
F_08042724:
    .include "func/_F_08042724.S"
F_080427EC:
    .include "func/_F_080427EC.S"
F_080429A8:
    .include "func/_F_080429A8.S"
F_08042A30:
    .include "func/_F_08042A30.S"
F_08042BDC:
    .include "func/_F_08042BDC.S"
F_08042C54:
    .include "func/_F_08042C54.S"
F_08042CCC:
    .include "func/_F_08042CCC.S"
F_08042E7C:
    .include "func/_F_08042E7C.S"
F_08042EF4:
    .include "func/_F_08042EF4.S"
F_08042FBC:
    .include "func/_F_08042FBC.S"
F_080430AC:
    .include "func/_F_080430AC.S"
F_08043234:
    .include "func/_F_08043234.S"
F_08043904:
    .include "func/_F_08043904.S"
F_08043A08:
    .include "func/_F_08043A08.S"
F_08043A9C:
    .include "func/_F_08043A9C.S"
F_08043E08:
    .include "func/_F_08043E08.S"
F_08043EE8:
    .include "func/_F_08043EE8.S"
F_08044054:
    .include "func/_F_08044054.S"
F_080441CC:
    .include "func/_F_080441CC.S"
F_080442B4:
    .include "func/_F_080442B4.S"
F_08044354:
    .include "func/_F_08044354.S"
F_0804455C:
    .include "func/_F_0804455C.S"
F_08044704:
    .include "func/_F_08044704.S"
F_080448CC:
    .include "func/_F_080448CC.S"
F_08044A40:
    .include "func/_F_08044A40.S"
F_08044B44:
    .include "func/_F_08044B44.S"
F_08044C78:
    .include "func/_F_08044C78.S"
F_08044CC0:
    .include "func/_F_08044CC0.S"
F_08044DB8:
    .include "func/_F_08044DB8.S"
F_08044DEC:
    .include "func/_F_08044DEC.S"
F_08044F24:
    .include "func/_F_08044F24.S"
F_08044F48:
    .include "func/_F_08044F48.S"
F_0804504C:
    .include "func/_F_0804504C.S"
F_080450E8:
    .include "func/_F_080450E8.S"
F_08045178:
    .include "func/_F_08045178.S"
F_08045200:
    .include "func/_F_08045200.S"
F_08045298:
    .include "func/_F_08045298.S"
F_080452EC:
    .include "func/_F_080452EC.S"
F_080453B8:
    .include "func/_F_080453B8.S"
F_08045464:
    .include "func/_F_08045464.S"
F_080454F0:
    .include "func/_F_080454F0.S"
F_08045570:
    .include "func/_F_08045570.S"
F_080456D4:
    .include "func/_F_080456D4.S"
F_0804587C:
    .include "func/_F_0804587C.S"
F_08045A50:
    .include "func/_F_08045A50.S"
F_08045AEC:
    .include "func/_F_08045AEC.S"
F_08045B2C:
    .include "func/_F_08045B2C.S"
F_08045B5C:
    .include "func/_F_08045B5C.S"
F_08045CA8:
    .include "func/_F_08045CA8.S"
F_08045D44:
    .include "func/_F_08045D44.S"
F_08045DBC:
    .include "func/_F_08045DBC.S"
F_08045E58:
    .include "func/_F_08045E58.S"
F_0804622C:
    .include "func/_F_0804622C.S"
F_080462BC:
    .include "func/_F_080462BC.S"
F_08046690:
    .include "func/_F_08046690.S"
F_080466E0:
    .include "func/_F_080466E0.S"
F_08046824:
    .include "func/_F_08046824.S"
F_08046864:
    .include "func/_F_08046864.S"
F_08046920:
    .include "func/_F_08046920.S"
F_08046AD8:
    .include "func/_F_08046AD8.S"
F_08046BEC:
    .include "func/_F_08046BEC.S"
F_08046DDC:
    .include "func/_F_08046DDC.S"
F_08046E6C:
    .include "func/_F_08046E6C.S"
F_08047040:
    .include "func/_F_08047040.S"
F_080470DC:
    .include "func/_F_080470DC.S"
F_08047170:
    .include "func/_F_08047170.S"
F_080471AC:
    .include "func/_F_080471AC.S"
F_080472EC:
    .include "func/_F_080472EC.S"
F_080474C8:
    .include "func/_F_080474C8.S"
F_0804774C:
    .include "func/_F_0804774C.S"
F_08047938:
    .include "func/_F_08047938.S"
F_08047A8C:
    .include "func/_F_08047A8C.S"
F_08047B04:
    .include "func/_F_08047B04.S"
F_08047F84:
    .include "func/_F_08047F84.S"
F_080482E8:
    .include "func/_F_080482E8.S"
F_0804838C:
    .include "func/_F_0804838C.S"
F_080485F0:
    .include "func/_F_080485F0.S"
F_0804865C:
    .include "func/_F_0804865C.S"
F_080486E8:
    .include "func/_F_080486E8.S"
F_0804889C:
    .include "func/_F_0804889C.S"
F_08048910:
    .include "func/_F_08048910.S"
F_080489A4:
    .include "func/_F_080489A4.S"
F_08048A40:
    .include "func/_F_08048A40.S"
F_08048A80:
    .include "func/_F_08048A80.S"
F_08048ABC:
    .include "func/_F_08048ABC.S"
F_08048B98:
    .include "func/_F_08048B98.S"
F_08048C2C:
    .include "func/_F_08048C2C.S"
F_08048D40:
    .include "func/_F_08048D40.S"
F_08048DC0:
    .include "func/_F_08048DC0.S"
F_08048F80:
    .include "func/_F_08048F80.S"
F_08048FB4:
    .include "func/_F_08048FB4.S"
F_08048FF8:
    .include "func/_F_08048FF8.S"
F_08049058:
    .include "func/_F_08049058.S"
F_080490C4:
    .include "func/_F_080490C4.S"
F_0804918C:
    .include "func/_F_0804918C.S"
F_0804923C:
    .include "func/_F_0804923C.S"
F_080492B8:
    .include "func/_F_080492B8.S"
F_080494BC:
    .include "func/_F_080494BC.S"
F_0804952C:
    .include "func/_F_0804952C.S"
F_080495C4:
    .include "func/_F_080495C4.S"
F_08049680:
    .include "func/_F_08049680.S"
F_080498BC:
    .include "func/_F_080498BC.S"
F_08049944:
    .include "func/_F_08049944.S"
F_08049B04:
    .include "func/_F_08049B04.S"
F_08049D78:
    .include "func/_F_08049D78.S"
F_08049EB0:
    .include "func/_F_08049EB0.S"
F_0804A05C:
    .include "func/_F_0804A05C.S"
F_0804A0EC:
    .include "func/_F_0804A0EC.S"
F_0804A1A4:
    .include "func/_F_0804A1A4.S"
F_0804A228:
    .include "func/_F_0804A228.S"
F_0804A4A4:
    .include "func/_F_0804A4A4.S"
F_0804A520:
    .include "func/_F_0804A520.S"
F_0804A598:
    .include "func/_F_0804A598.S"
F_0804A8D4:
    .include "func/_F_0804A8D4.S"
F_0804A96C:
    .include "func/_F_0804A96C.S"
F_0804AAD8:
    .include "func/_F_0804AAD8.S"
F_0804AD1C:
    .include "func/_F_0804AD1C.S"
F_0804ADAC:
    .include "func/_F_0804ADAC.S"
F_0804AF2C:
    .include "func/_F_0804AF2C.S"
F_0804B09C:
    .include "func/_F_0804B09C.S"
F_0804B268:
    .include "func/_F_0804B268.S"
F_0804B2E8:
    .include "func/_F_0804B2E8.S"
F_0804B610:
    .include "func/_F_0804B610.S"
F_0804B700:
    .include "func/_F_0804B700.S"
F_0804B7E8:
    .include "func/_F_0804B7E8.S"
F_0804B850:
    .include "func/_F_0804B850.S"
F_0804B978:
    .include "func/_F_0804B978.S"
F_0804BA74:
    .include "func/_F_0804BA74.S"
F_0804BF5C:
    .include "func/_F_0804BF5C.S"
F_0804BFE4:
    .include "func/_F_0804BFE4.S"
F_0804C480:
    .include "func/_F_0804C480.S"
F_0804C544:
    .include "func/_F_0804C544.S"
F_0804C65C:
    .include "func/_F_0804C65C.S"
F_0804C6F8:
    .include "func/_F_0804C6F8.S"
F_0804C7C0:
    .include "func/_F_0804C7C0.S"
F_0804CA1C:
    .include "func/_F_0804CA1C.S"
F_0804CA84:
    .include "func/_F_0804CA84.S"
F_0804CAE0:
    .include "func/_F_0804CAE0.S"
F_0804CB9C:
    .include "func/_F_0804CB9C.S"
F_0804CDB4:
    .include "func/_F_0804CDB4.S"
F_0804CE64:
    .include "func/_F_0804CE64.S"
F_0804CF58:
    .include "func/_F_0804CF58.S"
F_0804D030:
    .include "func/_F_0804D030.S"
F_0804D094:
    .include "func/_F_0804D094.S"
F_0804D124:
    .include "func/_F_0804D124.S"
F_0804D1E8:
    .include "func/_F_0804D1E8.S"
F_0804D29C:
    .include "func/_F_0804D29C.S"
F_0804D3D8:
    .include "func/_F_0804D3D8.S"
F_0804D3FC:
    .include "func/_F_0804D3FC.S"
F_0804D8BC:
    .include "func/_F_0804D8BC.S"
F_0804D948:
    .include "func/_F_0804D948.S"
F_0804D984:
    .include "func/_F_0804D984.S"
F_0804D9FC:
    .include "func/_F_0804D9FC.S"
F_0804DCD8:
    .include "func/_F_0804DCD8.S"
F_0804DD4C:
    .include "func/_F_0804DD4C.S"
F_0804DDC0:
    .include "func/_F_0804DDC0.S"
F_0804DDF4:
    .include "func/_F_0804DDF4.S"
F_0804DFAC:
    .include "func/_F_0804DFAC.S"
F_0804E074:
    .include "func/_F_0804E074.S"
F_0804E0C4:
    .include "func/_F_0804E0C4.S"
F_0804E328:
    .include "func/_F_0804E328.S"
F_0804E404:
    .include "func/_F_0804E404.S"
F_0804E438:
    .include "func/_F_0804E438.S"
F_0804E490:
    .include "func/_F_0804E490.S"
F_0804E520:
    .include "func/_F_0804E520.S"
F_0804E5A8:
    .include "func/_F_0804E5A8.S"
F_0804E664:
    .include "func/_F_0804E664.S"
F_0804E6A0:
    .include "func/_F_0804E6A0.S"
F_0804E738:
    .include "func/_F_0804E738.S"
F_0804E824:
    .include "func/_F_0804E824.S"
F_0804EA2C:
    .include "func/_F_0804EA2C.S"
F_0804EB18:
    .include "func/_F_0804EB18.S"
F_0804ECF0:
    .include "func/_F_0804ECF0.S"
F_0804F1D0:
    .include "func/_F_0804F1D0.S"
F_0804F24C:
    .include "func/_F_0804F24C.S"
F_0804F60C:
    .include "func/_F_0804F60C.S"
F_0804F714:
    .include "func/_F_0804F714.S"
F_0804F80C:
    .include "func/_F_0804F80C.S"
F_0804F8D4:
    .include "func/_F_0804F8D4.S"
F_0804F9B8:
    .include "func/_F_0804F9B8.S"
F_0804FA94:
    .include "func/_F_0804FA94.S"
    .include "func/cardTypeClassifier.S"
    .include "func/targetingModeFilter.S"
    .include "func/validateTargetList.S"
    .include "func/buildTargetListExec.S"
    .include "func/validateTargetListStrict.S"
    .include "func/effectTargetingDispatch.S"
    .include "func/effectDispatchExecute.S"
    .include "func/validateTargetListStrictCond.S"
    .include "func/buildTargetListCondition.S"
    .include "func/effectConditionDispatch.S"
    .include "func/effectDispatchCondition.S"
F_08051088:
    .include "func/_F_08051088.S"
F_080510E8:
    .include "func/_F_080510E8.S"
F_080511D4:
    .include "func/_F_080511D4.S"
F_08051298:
    .include "func/_F_08051298.S"
F_08051650:
    .include "func/_F_08051650.S"
F_08051680:
    .include "func/_F_08051680.S"
F_080516C8:
    .include "func/_F_080516C8.S"
F_080516E8:
    .include "func/_F_080516E8.S"
F_08051758:
    .include "func/_F_08051758.S"
F_08051B90:
    .include "func/_F_08051B90.S"
F_08051CF8:
    .include "func/_F_08051CF8.S"
F_08051F10:
    .include "func/_F_08051F10.S"
F_08052140:
    .include "func/_F_08052140.S"
F_080521E0:
    .include "func/_F_080521E0.S"
F_08052354:
    .include "func/_F_08052354.S"
F_08052490:
    .include "func/_F_08052490.S"
F_080525C8:
    .include "func/_F_080525C8.S"
F_08052804:
    .include "func/_F_08052804.S"
F_080528B0:
    .include "func/_F_080528B0.S"
F_08052998:
    .include "func/_F_08052998.S"
F_08052BE0:
    .include "func/_F_08052BE0.S"
F_08052E7C:
    .include "func/_F_08052E7C.S"
F_08052F2C:
    .include "func/_F_08052F2C.S"
F_08052FE8:
    .include "func/_F_08052FE8.S"
F_080531C4:
    .include "func/_F_080531C4.S"
F_08053274:
    .include "func/_F_08053274.S"
F_080533F8:
    .include "func/_F_080533F8.S"
F_080535E4:
    .include "func/_F_080535E4.S"
F_08053678:
    .include "func/_F_08053678.S"
F_0805376C:
    .include "func/_F_0805376C.S"
F_08053850:
    .include "func/_F_08053850.S"
F_080539FC:
    .include "func/_F_080539FC.S"
F_08053A74:
    .include "func/_F_08053A74.S"
F_08053C0C:
    .include "func/_F_08053C0C.S"
F_08053D34:
    .include "func/_F_08053D34.S"
F_08053DD8:
    .include "func/_F_08053DD8.S"
F_08053E7C:
    .include "func/_F_08053E7C.S"
F_08053FF4:
    .include "func/_F_08053FF4.S"
F_0805425C:
    .include "func/_F_0805425C.S"
F_0805446C:
    .include "func/_F_0805446C.S"
F_0805450C:
    .include "func/_F_0805450C.S"
F_08054610:
    .include "func/_F_08054610.S"
F_080546C4:
    .include "func/_F_080546C4.S"
F_08054B10:
    .include "func/_F_08054B10.S"
F_08054C00:
    .include "func/_F_08054C00.S"
F_08054E38:
    .include "func/_F_08054E38.S"
F_08054EBC:
    .include "func/_F_08054EBC.S"
F_08054F48:
    .include "func/_F_08054F48.S"
F_080553EC:
    .include "func/_F_080553EC.S"
F_08055714:
    .include "func/_F_08055714.S"
F_080558AC:
    .include "func/_F_080558AC.S"
F_08055A30:
    .include "func/_F_08055A30.S"
F_08055A64:
    .include "func/_F_08055A64.S"
    .include "func/stateMachineEffectSelectionUi.S"
F_08055D38:
    .include "func/_F_08055D38.S"
F_08055DC8:
    .include "func/_F_08055DC8.S"
F_08055FE8:
    .include "func/_F_08055FE8.S"
F_08056368:
    .include "func/_F_08056368.S"
F_080563E4:
    .include "func/_F_080563E4.S"
F_08056514:
    .include "func/_F_08056514.S"
F_08056638:
    .include "func/_F_08056638.S"
F_0805670C:
    .include "func/_F_0805670C.S"
F_080567E0:
    .include "func/_F_080567E0.S"
F_080568F4:
    .include "func/_F_080568F4.S"
F_08056A0C:
    .include "func/_F_08056A0C.S"
F_08056B1C:
    .include "func/_F_08056B1C.S"
F_08056CE4:
    .include "func/_F_08056CE4.S"
F_08056ED4:
    .include "func/_F_08056ED4.S"
F_08056FBC:
    .include "func/_F_08056FBC.S"
F_080570D4:
    .include "func/_F_080570D4.S"
F_080571F0:
    .include "func/_F_080571F0.S"
F_080573B8:
    .include "func/_F_080573B8.S"
F_08057480:
    .include "func/_F_08057480.S"
F_08057560:
    .include "func/_F_08057560.S"
F_080577BC:
    .include "func/_F_080577BC.S"
    .include "func/stateMachineEffectResolution.S"
F_08057A0C:
    .include "func/_F_08057A0C.S"
F_08057E10:
    .include "func/_F_08057E10.S"
F_08057EE8:
    .include "func/_F_08057EE8.S"
F_08057FBC:
    .include "func/_F_08057FBC.S"
F_08057FDC:
    .include "func/_F_08057FDC.S"
F_080580E0:
    .include "func/_F_080580E0.S"
F_08058280:
    .include "func/_F_08058280.S"
F_08058410:
    .include "func/_F_08058410.S"
F_08058640:
    .include "func/_F_08058640.S"
F_08058710:
    .include "func/_F_08058710.S"
F_080588C0:
    .include "func/_F_080588C0.S"
F_080589F8:
    .include "func/_F_080589F8.S"
F_08058A88:
    .include "func/_F_08058A88.S"
F_08058DD4:
    .include "func/_F_08058DD4.S"
F_08058E28:
    .include "func/_F_08058E28.S"
F_08059434:
    .include "func/_F_08059434.S"
F_08059478:
    .include "func/_F_08059478.S"
F_080595CC:
    .include "func/_F_080595CC.S"
F_08059B64:
    .include "func/_F_08059B64.S"
F_08059BA8:
    .include "func/_F_08059BA8.S"
F_08059E90:
    .include "func/_F_08059E90.S"
F_08059EDC:
    .include "func/_F_08059EDC.S"
F_08059F90:
    .include "func/_F_08059F90.S"
F_0805A028:
    .include "func/_F_0805A028.S"
F_0805A13C:
    .include "func/_F_0805A13C.S"
F_0805A25C:
    .include "func/_F_0805A25C.S"
F_0805A2E0:
    .include "func/_F_0805A2E0.S"
F_0805A5EC:
    .include "func/_F_0805A5EC.S"
    .include "func/cardSpecificConditionCheck.S"
    .include "func/cardSpecificEffectDispatcher.S"
F_0805AC58:
    .include "func/_F_0805AC58.S"
F_0805AEB0:
    .include "func/_F_0805AEB0.S"
F_0805B7D8:
    .include "func/_F_0805B7D8.S"
F_0805B8CC:
    .include "func/_F_0805B8CC.S"
F_0805B954:
    .include "func/_F_0805B954.S"
F_0805BAA8:
    .include "func/_F_0805BAA8.S"
F_0805BBA8:
    .include "func/_F_0805BBA8.S"
F_0805BC34:
    .include "func/_F_0805BC34.S"
F_0805BCAC:
    .include "func/_F_0805BCAC.S"
F_0805BD84:
    .include "func/_F_0805BD84.S"
F_0805BE08:
    .include "func/_F_0805BE08.S"
F_0805BE90:
    .include "func/_F_0805BE90.S"
F_0805BF28:
    .include "func/_F_0805BF28.S"
F_0805C008:
    .include "func/_F_0805C008.S"
F_0805C0E0:
    .include "func/_F_0805C0E0.S"
F_0805C178:
    .include "func/_F_0805C178.S"
F_0805C204:
    .include "func/_F_0805C204.S"
F_0805C2A4:
    .include "func/_F_0805C2A4.S"
F_0805C334:
    .include "func/_F_0805C334.S"
F_0805C3BC:
    .include "func/_F_0805C3BC.S"
F_0805C448:
    .include "func/_F_0805C448.S"
F_0805C4D8:
    .include "func/_F_0805C4D8.S"
F_0805C564:
    .include "func/_F_0805C564.S"
F_0805C758:
    .include "func/_F_0805C758.S"
F_0805C844:
    .include "func/_F_0805C844.S"
F_0805C8D4:
    .include "func/_F_0805C8D4.S"
F_0805C954:
    .include "func/_F_0805C954.S"
F_0805C9E4:
    .include "func/_F_0805C9E4.S"
F_0805CA7C:
    .include "func/_F_0805CA7C.S"
F_0805CB14:
    .include "func/_F_0805CB14.S"
F_0805CBBC:
    .include "func/_F_0805CBBC.S"
F_0805CC60:
    .include "func/_F_0805CC60.S"
F_0805CCE8:
    .include "func/_F_0805CCE8.S"
F_0805CD7C:
    .include "func/_F_0805CD7C.S"
F_0805CE10:
    .include "func/_F_0805CE10.S"
F_0805CEA0:
    .include "func/_F_0805CEA0.S"
F_0805CF24:
    .include "func/_F_0805CF24.S"
F_0805CFB0:
    .include "func/_F_0805CFB0.S"
F_0805D014:
    .include "func/_F_0805D014.S"
F_0805D0F0:
    .include "func/_F_0805D0F0.S"
F_0805D190:
    .include "func/_F_0805D190.S"
F_0805D240:
    .include "func/_F_0805D240.S"
F_0805D2D8:
    .include "func/_F_0805D2D8.S"
F_0805D364:
    .include "func/_F_0805D364.S"
F_0805D3F0:
    .include "func/_F_0805D3F0.S"
F_0805D478:
    .include "func/_F_0805D478.S"
F_0805D50C:
    .include "func/_F_0805D50C.S"
F_0805D568:
    .include "func/_F_0805D568.S"
F_0805D5F0:
    .include "func/_F_0805D5F0.S"
F_0805D6E8:
    .include "func/_F_0805D6E8.S"
F_0805D950:
    .include "func/_F_0805D950.S"
F_0805D9D8:
    .include "func/_F_0805D9D8.S"
F_0805DA78:
    .include "func/_F_0805DA78.S"
F_0805DAF8:
    .include "func/_F_0805DAF8.S"
F_0805DB4C:
    .include "func/_F_0805DB4C.S"
F_0805DB9C:
    .include "func/_F_0805DB9C.S"
F_0805DC62:
    .include "func/_F_0805DC62.S"
F_0805DCB4:
    .include "func/_F_0805DCB4.S"
F_0805DD3C:
    .include "func/_F_0805DD3C.S"
F_0805DE10:
    .include "func/_F_0805DE10.S"
F_0805DEC8:
    .include "func/_F_0805DEC8.S"
F_0805DF70:
    .include "func/_F_0805DF70.S"
F_0805E000:
    .include "func/_F_0805E000.S"
F_0805E0FC:
    .include "func/_F_0805E0FC.S"
F_0805E17C:
    .include "func/_F_0805E17C.S"
F_0805E1FC:
    .include "func/_F_0805E1FC.S"
F_0805E28C:
    .include "func/_F_0805E28C.S"
F_0805E31C:
    .include "func/_F_0805E31C.S"
F_0805E414:
    .include "func/_F_0805E414.S"
F_0805E4B0:
    .include "func/_F_0805E4B0.S"
F_0805E700:
    .include "func/_F_0805E700.S"
F_0805E794:
    .include "func/_F_0805E794.S"
F_0805E878:
    .include "func/_F_0805E878.S"
F_0805E968:
    .include "func/_F_0805E968.S"
F_0805EA08:
    .include "func/_F_0805EA08.S"
F_0805EB0C:
    .include "func/_F_0805EB0C.S"
F_0805EC7C:
    .include "func/_F_0805EC7C.S"
F_0805ED90:
    .include "func/_F_0805ED90.S"
F_0805EE1C:
    .include "func/_F_0805EE1C.S"
F_0805EEB8:
    .include "func/_F_0805EEB8.S"
F_0805EF48:
    .include "func/_F_0805EF48.S"
F_0805EFC0:
    .include "func/_F_0805EFC0.S"
F_0805F034:
    .include "func/_F_0805F034.S"
F_0805F0E4:
    .include "func/_F_0805F0E4.S"
F_0805F1B0:
    .include "func/_F_0805F1B0.S"
F_0805F270:
    .include "func/_F_0805F270.S"
F_0805F3E0:
    .include "func/_F_0805F3E0.S"
F_0805F480:
    .include "func/_F_0805F480.S"
F_0805F518:
    .include "func/_F_0805F518.S"
F_0805F5A0:
    .include "func/_F_0805F5A0.S"
F_0805F6F8:
    .include "func/_F_0805F6F8.S"
F_0805F7A0:
    .include "func/_F_0805F7A0.S"
F_0805F83C:
    .include "func/_F_0805F83C.S"
F_0805F8C0:
    .include "func/_F_0805F8C0.S"
F_0805F954:
    .include "func/_F_0805F954.S"
F_0805FA04:
    .include "func/_F_0805FA04.S"
F_0805FA78:
    .include "func/_F_0805FA78.S"
F_0805FB70:
    .include "func/_F_0805FB70.S"
F_0805FC00:
    .include "func/_F_0805FC00.S"
F_0805FD00:
    .include "func/_F_0805FD00.S"
F_0805FE04:
    .include "func/_F_0805FE04.S"
F_0805FF08:
    .include "func/_F_0805FF08.S"
F_0806000C:
    .include "func/_F_0806000C.S"
F_08060110:
    .include "func/_F_08060110.S"
F_080601E8:
    .include "func/_F_080601E8.S"
F_08060260:
    .include "func/_F_08060260.S"
F_08060300:
    .include "func/_F_08060300.S"
F_08060388:
    .include "func/_F_08060388.S"
F_080603D4:
    .include "func/_F_080603D4.S"
F_080604CC:
    .include "func/_F_080604CC.S"
F_08060554:
    .include "func/_F_08060554.S"
F_080605DC:
    .include "func/_F_080605DC.S"
F_0806064C:
    .include "func/_F_0806064C.S"
F_080606E4:
    .include "func/_F_080606E4.S"
F_08060770:
    .include "func/_F_08060770.S"
F_08060914:
    .include "func/_F_08060914.S"
F_0806099C:
    .include "func/_F_0806099C.S"
F_08060AA0:
    .include "func/_F_08060AA0.S"
F_08060B80:
    .include "func/_F_08060B80.S"
F_08060C04:
    .include "func/_F_08060C04.S"
F_08060D04:
    .include "func/_F_08060D04.S"
F_08060DB8:
    .include "func/_F_08060DB8.S"
F_08060EB8:
    .include "func/_F_08060EB8.S"
F_08060F3C:
    .include "func/_F_08060F3C.S"
F_08060FF0:
    .include "func/_F_08060FF0.S"
F_080610A4:
    .include "func/_F_080610A4.S"
F_08061124:
    .include "func/_F_08061124.S"
F_080611D0:
    .include "func/_F_080611D0.S"
F_08061288:
    .include "func/_F_08061288.S"
F_0806149C:
    .include "func/_F_0806149C.S"
F_08061574:
    .include "func/_F_08061574.S"
F_080615CC:
    .include "func/_F_080615CC.S"
    .include "func/cardEffectHandlerNoEffect.S"
F_0806162C:
    .include "func/_F_0806162C.S"
F_080616B8:
    .include "func/_F_080616B8.S"
F_08061730:
    .include "func/_F_08061730.S"
F_0806178C:
    .include "func/_F_0806178C.S"
F_080617EC:
    .include "func/_F_080617EC.S"
F_080618F8:
    .include "func/_F_080618F8.S"
F_080619A8:
    .include "func/_F_080619A8.S"
F_08061A10:
    .include "func/_F_08061A10.S"
    .include "func/cardEffectHandlerDraw11cards.S"
F_08061D10:
    .include "func/_F_08061D10.S"
F_08061E2C:
    .include "func/_F_08061E2C.S"
F_08061F14:
    .include "func/_F_08061F14.S"
    .include "func/stateMachineDuelPhases.S"
F_080626DC:
    .include "func/_F_080626DC.S"
F_08062E78:
    .include "func/_F_08062E78.S"
F_08063358:
    .include "func/_F_08063358.S"
F_08063548:
    .include "func/_F_08063548.S"
F_0806359C:
    .include "func/_F_0806359C.S"
F_08063AE0:
    .include "func/_F_08063AE0.S"
F_08063B18:
    .include "func/_F_08063B18.S"
F_08063D04:
    .include "func/_F_08063D04.S"
F_08063DC0:
    .include "func/_F_08063DC0.S"
F_08064388:
    .include "func/_F_08064388.S"
F_08064B20:
    .include "func/_F_08064B20.S"
    .include "func/stateMachineBattlePhase.S"
F_080652C0:
    .include "func/_F_080652C0.S"
F_08065BF8:
    .include "func/_F_08065BF8.S"
F_08065F20:
    .include "func/_F_08065F20.S"
F_08066088:
    .include "func/_F_08066088.S"
F_08066194:
    .include "func/_F_08066194.S"
F_0806629C:
    .include "func/_F_0806629C.S"
F_080663C4:
    .include "func/_F_080663C4.S"
F_0806652C:
    .include "func/_F_0806652C.S"
F_08066668:
    .include "func/_F_08066668.S"
F_080666B8:
    .include "func/_F_080666B8.S"
F_0806692C:
    .include "func/_F_0806692C.S"
F_08066B24:
    .include "func/_F_08066B24.S"
F_080674CA:
    .include "func/_F_080674CA.S"
F_080674DC:
    .include "func/_F_080674DC.S"
F_08067E60:
    .include "func/_F_08067E60.S"
F_08068C8C:
    .include "func/_F_08068C8C.S"
F_08069334:
    .include "func/_F_08069334.S"
F_0806948C:
    .include "func/_F_0806948C.S"
F_08069DDC:
    .include "func/_F_08069DDC.S"
F_08069E06:
    .include "func/_F_08069E06.S"
F_08069E3C:
    .include "func/_F_08069E3C.S"
F_0806A7E4:
    .include "func/_F_0806A7E4.S"
F_0806A8D4:
    .include "func/_F_0806A8D4.S"
F_0806A8D8:
    .include "func/_F_0806A8D8.S"
F_0806A938:
    .include "func/_F_0806A938.S"
F_0806A980:
    .include "func/_F_0806A980.S"
F_0806A9D0:
    .include "func/_F_0806A9D0.S"
F_0806A9D4:
    .include "func/_F_0806A9D4.S"
F_0806AB10:
    .include "func/_F_0806AB10.S"
F_0806AB9C:
    .include "func/_F_0806AB9C.S"
F_0806AC18:
    .include "func/_F_0806AC18.S"
F_0806ACFC:
    .include "func/_F_0806ACFC.S"
F_0806AD8C:
    .include "func/_F_0806AD8C.S"
F_0806AEC4:
    .include "func/_F_0806AEC4.S"
F_0806B104:
    .include "func/_F_0806B104.S"
F_0806B1E0:
    .include "func/_F_0806B1E0.S"
F_0806B408:
    .include "func/_F_0806B408.S"
F_0806B5D0:
    .include "func/_F_0806B5D0.S"
F_0806B79C:
    .include "func/_F_0806B79C.S"
F_0806B8A0:
    .include "func/_F_0806B8A0.S"
F_0806BB08:
    .include "func/_F_0806BB08.S"
    .include "func/fusionSummonDialogue.S"
F_0806BC54:
    .include "func/_F_0806BC54.S"
F_0806BDE8:
    .include "func/_F_0806BDE8.S"
F_0806BEA4:
    .include "func/_F_0806BEA4.S"
F_0806BF38:
    .include "func/_F_0806BF38.S"
    .include "func/processMonsterRecord.S"
F_0806C28C:
    .include "func/_F_0806C28C.S"
    .include "func/recordMonsterReposition.S"
F_0806C578:
    .include "func/_F_0806C578.S"
    .include "func/recordMonsterSummon.S"
    .include "func/recordMonsterSet.S"
F_0806C8A0:
    .include "func/_F_0806C8A0.S"
F_0806CA2C:
    .include "func/_F_0806CA2C.S"
F_0806CB30:
    .include "func/_F_0806CB30.S"
F_0806CB58:
    .include "func/_F_0806CB58.S"
F_0806CE2C:
    .include "func/_F_0806CE2C.S"
F_0806DCC0:
    .include "func/_F_0806DCC0.S"
F_0806DF2C:
    .include "func/_F_0806DF2C.S"
    .include "func/checkPlayerCanActivateEffects.S"
F_0806DFE8:
    .include "func/_F_0806DFE8.S"
F_0806E094:
    .include "func/_F_0806E094.S"
F_0806E22C:
    .include "func/_F_0806E22C.S"
F_0806E32C:
    .include "func/_F_0806E32C.S"
F_0806E39C:
    .include "func/_F_0806E39C.S"
F_0806E440:
    .include "func/_F_0806E440.S"
F_0806E4C0:
    .include "func/_F_0806E4C0.S"
F_0806E534:
    .include "func/_F_0806E534.S"
F_0806E5B4:
    .include "func/_F_0806E5B4.S"
F_0806E634:
    .include "func/_F_0806E634.S"
F_0806E7A8:
    .include "func/_F_0806E7A8.S"
F_0806EA1C:
    .include "func/_F_0806EA1C.S"
F_0806EED4:
    .include "func/_F_0806EED4.S"
F_0806EF38:
    .include "func/_F_0806EF38.S"
F_0806F308:
    .include "func/_F_0806F308.S"
F_0806F418:
    .include "func/_F_0806F418.S"
F_0806F530:
    .include "func/_F_0806F530.S"
F_0806F6AC:
    .include "func/_F_0806F6AC.S"
F_0806F758:
    .include "func/_F_0806F758.S"
F_0806FA18:
    .include "func/_F_0806FA18.S"
F_0806FA30:
    .include "func/_F_0806FA30.S"
F_0806FD38:
    .include "func/_F_0806FD38.S"
F_0806FD74:
    .include "func/_F_0806FD74.S"
F_0806FDD0:
    .include "func/_F_0806FDD0.S"
F_0806FE4C:
    .include "func/_F_0806FE4C.S"
F_0806FF54:
    .include "func/_F_0806FF54.S"
F_08070450:
    .include "func/_F_08070450.S"
F_080705A0:
    .include "func/_F_080705A0.S"
F_080706E4:
    .include "func/_F_080706E4.S"
F_0807081C:
    .include "func/_F_0807081C.S"
F_08070BCC:
    .include "func/_F_08070BCC.S"
F_08070CC4:
    .include "func/_F_08070CC4.S"
F_08070D14:
    .include "func/_F_08070D14.S"
F_08070E0C:
    .include "func/_F_08070E0C.S"
F_08070F90:
    .include "func/_F_08070F90.S"
F_08071088:
    .include "func/_F_08071088.S"
F_08071180:
    .include "func/_F_08071180.S"
F_08071518:
    .include "func/_F_08071518.S"
F_08071778:
    .include "func/_F_08071778.S"
F_08071890:
    .include "func/_F_08071890.S"
F_080718B4:
    .include "func/_F_080718B4.S"
F_080719C4:
    .include "func/_F_080719C4.S"
F_08071A68:
    .include "func/_F_08071A68.S"
F_08071AF8:
    .include "func/_F_08071AF8.S"
F_08071B84:
    .include "func/_F_08071B84.S"
F_08071BA0:
    .include "func/_F_08071BA0.S"
F_08071E94:
    .include "func/_F_08071E94.S"
F_08072110:
    .include "func/_F_08072110.S"
F_0807216C:
    .include "func/_F_0807216C.S"
F_08072250:
    .include "func/_F_08072250.S"
F_08072378:
    .include "func/_F_08072378.S"
F_080724B0:
    .include "func/_F_080724B0.S"
F_08072598:
    .include "func/_F_08072598.S"
F_080728A4:
    .include "func/_F_080728A4.S"
F_08072944:
    .include "func/_F_08072944.S"
F_08072994:
    .include "func/_F_08072994.S"
F_08072A34:
    .include "func/_F_08072A34.S"
F_08072AD8:
    .include "func/_F_08072AD8.S"
F_08072D44:
    .include "func/_F_08072D44.S"
F_08072ECC:
    .include "func/_F_08072ECC.S"
F_0807303C:
    .include "func/_F_0807303C.S"
F_080731B8:
    .include "func/_F_080731B8.S"
F_080733C8:
    .include "func/_F_080733C8.S"
F_080734AC:
    .include "func/_F_080734AC.S"
F_080734F8:
    .include "func/_F_080734F8.S"
F_0807351C:
    .include "func/_F_0807351C.S"
F_08073534:
    .include "func/_F_08073534.S"
F_0807375C:
    .include "func/_F_0807375C.S"
F_0807380C:
    .include "func/_F_0807380C.S"
F_080738B4:
    .include "func/_F_080738B4.S"
F_08073A58:
    .include "func/_F_08073A58.S"
F_08073B68:
    .include "func/_F_08073B68.S"
F_08073C64:
    .include "func/_F_08073C64.S"
F_0807414C:
    .include "func/_F_0807414C.S"
F_08074504:
    .include "func/_F_08074504.S"
F_08074630:
    .include "func/_F_08074630.S"
F_0807465C:
    .include "func/_F_0807465C.S"
F_08074A4C:
    .include "func/_F_08074A4C.S"
F_08074AA4:
    .include "func/_F_08074AA4.S"
F_08074AE8:
    .include "func/_F_08074AE8.S"
F_08074B2C:
    .include "func/_F_08074B2C.S"
F_08074C20:
    .include "func/_F_08074C20.S"
F_080750A0:
    .include "func/_F_080750A0.S"
F_080757BC:
    .include "func/_F_080757BC.S"
F_08075848:
    .include "func/_F_08075848.S"
F_08075E6C:
    .include "func/_F_08075E6C.S"
    .include "func/buildDedupedTargetList.S"
F_08076098:
    .include "func/_F_08076098.S"
F_080761E4:
    .include "func/_F_080761E4.S"
F_080762D8:
    .include "func/_F_080762D8.S"
F_080764C8:
    .include "func/_F_080764C8.S"
F_08076660:
    .include "func/_F_08076660.S"
F_080767A8:
    .include "func/_F_080767A8.S"
F_0807685C:
    .include "func/_F_0807685C.S"
F_08076A7C:
    .include "func/_F_08076A7C.S"
F_08076C54:
    .include "func/_F_08076C54.S"
F_08076CD0:
    .include "func/_F_08076CD0.S"
F_08077078:
    .include "func/_F_08077078.S"
F_080772A4:
    .include "func/_F_080772A4.S"
F_08077414:
    .include "func/_F_08077414.S"
F_08077544:
    .include "func/_F_08077544.S"
F_08077F68:
    .include "func/_F_08077F68.S"
F_08077FA8:
    .include "func/_F_08077FA8.S"
F_08078450:
    .include "func/_F_08078450.S"
F_080784A0:
    .include "func/_F_080784A0.S"
F_080785C0:
    .include "func/_F_080785C0.S"
F_08078688:
    .include "func/_F_08078688.S"
F_08078D00:
    .include "func/_F_08078D00.S"
F_08078E44:
    .include "func/_F_08078E44.S"
F_08079200:
    .include "func/_F_08079200.S"
F_08079630:
    .include "func/_F_08079630.S"
F_08079B1C:
    .include "func/_F_08079B1C.S"
F_08079B6C:
    .include "func/_F_08079B6C.S"
    .include "func/createQuestion.S"
    .include "func/createQuestionMultiple.S"
    .include "func/createBinaryQuestion.S"
    .include "func/createCardPositionDialogue.S"
F_08079ED0:
    .include "func/_F_08079ED0.S"
F_08079FB0:
    .include "func/_F_08079FB0.S"
F_08079FDC:
    .include "func/_F_08079FDC.S"
F_0807A030:
    .include "func/_F_0807A030.S"
F_0807A050:
    .include "func/_F_0807A050.S"
F_0807A084:
    .include "func/_F_0807A084.S"
F_0807A098:
    .include "func/_F_0807A098.S"
F_0807A0AC:
    .include "func/_F_0807A0AC.S"
F_0807A33C:
    .include "func/_F_0807A33C.S"
F_0807A378:
    .include "func/_F_0807A378.S"
F_0807A3BC:
    .include "func/_F_0807A3BC.S"
F_0807A3F0:
    .include "func/_F_0807A3F0.S"
F_0807A490:
    .include "func/_F_0807A490.S"
F_0807A564:
    .include "func/_F_0807A564.S"
F_0807A894:
    .include "func/_F_0807A894.S"
F_0807A93C:
    .include "func/_F_0807A93C.S"
F_0807AACC:
    .include "func/_F_0807AACC.S"
F_0807ABF4:
    .include "func/_F_0807ABF4.S"
F_0807AD24:
    .include "func/_F_0807AD24.S"
F_0807AD7C:
    .include "func/_F_0807AD7C.S"
F_0807AF34:
    .include "func/_F_0807AF34.S"
F_0807B1A4:
    .include "func/_F_0807B1A4.S"
F_0807B22C:
    .include "func/_F_0807B22C.S"
F_0807B270:
    .include "func/_F_0807B270.S"
F_0807B3B4:
    .include "func/_F_0807B3B4.S"
F_0807B8E0:
    .include "func/_F_0807B8E0.S"
F_0807BA34:
    .include "func/_F_0807BA34.S"
F_0807BABC:
    .include "func/_F_0807BABC.S"
F_0807BB34:
    .include "func/_F_0807BB34.S"
F_0807BBB4:
    .include "func/_F_0807BBB4.S"
F_0807BCD4:
    .include "func/_F_0807BCD4.S"
F_0807BDE0:
    .include "func/_F_0807BDE0.S"
F_0807C37C:
    .include "func/_F_0807C37C.S"
F_0807C3E0:
    .include "func/_F_0807C3E0.S"
F_0807C4D0:
    .include "func/_F_0807C4D0.S"
F_0807C598:
    .include "func/_F_0807C598.S"
F_0807C6D4:
    .include "func/_F_0807C6D4.S"
F_0807C78C:
    .include "func/_F_0807C78C.S"
F_0807CA38:
    .include "func/_F_0807CA38.S"
F_0807CB74:
    .include "func/_F_0807CB74.S"
F_0807CC78:
    .include "func/_F_0807CC78.S"
F_0807CCE0:
    .include "func/_F_0807CCE0.S"
F_0807CE98:
    .include "func/_F_0807CE98.S"
F_0807D184:
    .include "func/_F_0807D184.S"
F_0807D208:
    .include "func/_F_0807D208.S"
F_0807D24C:
    .include "func/_F_0807D24C.S"
F_0807D41C:
    .include "func/_F_0807D41C.S"
F_0807D9F4:
    .include "func/_F_0807D9F4.S"
F_0807DB50:
    .include "func/_F_0807DB50.S"
F_0807DBD4:
    .include "func/_F_0807DBD4.S"
F_0807DC64:
    .include "func/_F_0807DC64.S"
F_0807DCE4:
    .include "func/_F_0807DCE4.S"
F_0807DE38:
    .include "func/_F_0807DE38.S"
F_0807DF24:
    .include "func/_F_0807DF24.S"
F_0807DFB0:
    .include "func/_F_0807DFB0.S"
F_0807E5E8:
    .include "func/_F_0807E5E8.S"
F_0807E6DC:
    .include "func/_F_0807E6DC.S"
F_0807E7C4:
    .include "func/_F_0807E7C4.S"
F_0807EAA8:
    .include "func/_F_0807EAA8.S"
F_0807EEC4:
    .include "func/_F_0807EEC4.S"
F_0807F1C8:
    .include "func/_F_0807F1C8.S"
F_0807F350:
    .include "func/_F_0807F350.S"
F_0807F454:
    .include "func/_F_0807F454.S"
F_0807F4D4:
    .include "func/_F_0807F4D4.S"
F_0807F51C:
    .include "func/_F_0807F51C.S"
F_0807F668:
    .include "func/_F_0807F668.S"
F_0807F6D0:
    .include "func/_F_0807F6D0.S"
F_0807F888:
    .include "func/_F_0807F888.S"
F_0807FBA0:
    .include "func/_F_0807FBA0.S"
F_0807FC28:
    .include "func/_F_0807FC28.S"
F_0807FC98:
    .include "func/_F_0807FC98.S"
F_0807FEB4:
    .include "func/_F_0807FEB4.S"
F_080806B0:
    .include "func/_F_080806B0.S"
F_08080868:
    .include "func/_F_08080868.S"
F_080808F0:
    .include "func/_F_080808F0.S"
F_080809C4:
    .include "func/_F_080809C4.S"
F_08080A44:
    .include "func/_F_08080A44.S"
F_08080BE8:
    .include "func/_F_08080BE8.S"
F_08080D10:
    .include "func/_F_08080D10.S"
F_080814C8:
    .include "func/_F_080814C8.S"
F_08081580:
    .include "func/_F_08081580.S"
F_080816A8:
    .include "func/_F_080816A8.S"
F_080817A4:
    .include "func/_F_080817A4.S"
F_080818F8:
    .include "func/_F_080818F8.S"
F_080819E0:
    .include "func/_F_080819E0.S"
F_08081D3C:
    .include "func/_F_08081D3C.S"
F_08081D88:
    .include "func/_F_08081D88.S"
F_08081E50:
    .include "func/_F_08081E50.S"
F_08082198:
    .include "func/_F_08082198.S"
F_080821E4:
    .include "func/_F_080821E4.S"
F_08082228:
    .include "func/_F_08082228.S"
F_08082288:
    .include "func/_F_08082288.S"
F_08082308:
    .include "func/_F_08082308.S"
F_0808231C:
    .include "func/_F_0808231C.S"
F_0808233C:
    .include "func/_F_0808233C.S"
F_0808277C:
    .include "func/_F_0808277C.S"
F_08082824:
    .include "func/_F_08082824.S"
F_08082A04:
    .include "func/_F_08082A04.S"
F_08083080:
    .include "func/_F_08083080.S"
F_08083228:
    .include "func/_F_08083228.S"
F_08083480:
    .include "func/_F_08083480.S"
F_08083558:
    .include "func/_F_08083558.S"
F_080835E4:
    .include "func/_F_080835E4.S"
F_08083970:
    .include "func/_F_08083970.S"
F_08083A38:
    .include "func/_F_08083A38.S"
F_08083A60:
    .include "func/_F_08083A60.S"
F_08083BA8:
    .include "func/_F_08083BA8.S"
F_08083DF0:
    .include "func/_F_08083DF0.S"
F_08084104:
    .include "func/_F_08084104.S"
F_080841EC:
    .include "func/_F_080841EC.S"
F_08084328:
    .include "func/_F_08084328.S"
F_080843B8:
    .include "func/_F_080843B8.S"
F_080843F0:
    .include "func/_F_080843F0.S"
F_08084430:
    .include "func/_F_08084430.S"
F_08084440:
    .include "func/_F_08084440.S"
F_08084460:
    .include "func/_F_08084460.S"
F_080846FC:
    .include "func/_F_080846FC.S"
F_08084758:
    .include "func/_F_08084758.S"
F_080848FC:
    .include "func/_F_080848FC.S"
F_08084FDC:
    .include "func/_F_08084FDC.S"
F_08085150:
    .include "func/_F_08085150.S"
F_08085234:
    .include "func/_F_08085234.S"
F_080852A4:
    .include "func/_F_080852A4.S"
F_08085404:
    .include "func/_F_08085404.S"
F_08085444:
    .include "func/_F_08085444.S"
F_080855A8:
    .include "func/_F_080855A8.S"
F_080856C4:
    .include "func/_F_080856C4.S"
    .include "func/duelCardDisplayCheck.S"
    .include "func/formatSpecialCardDescription.S"
    .include "func/getCardFieldSpritePtr.S"
    .include "func/renderCardFieldSprite.S"
F_0808591C:
    .include "func/_F_0808591C.S"
F_08085940:
    .include "func/_F_08085940.S"
F_0808596C:
    .include "func/_F_0808596C.S"
F_08085D34:
    .include "func/_F_08085D34.S"
    .include "func/renderDuelFieldBackground.S"
F_08085F1C:
    .include "func/_F_08085F1C.S"
F_08085F34:
    .include "func/_F_08085F34.S"
F_08086008:
    .include "func/_F_08086008.S"
F_080860B8:
    .include "func/_F_080860B8.S"
F_080861A8:
    .include "func/_F_080861A8.S"
F_080861E8:
    .include "func/_F_080861E8.S"
F_08086374:
    .include "func/_F_08086374.S"
F_080863F4:
    .include "func/_F_080863F4.S"
F_08086550:
    .include "func/_F_08086550.S"
F_080865B8:
    .include "func/_F_080865B8.S"
F_080866B0:
    .include "func/_F_080866B0.S"
F_080867D0:
    .include "func/_F_080867D0.S"
F_08086990:
    .include "func/_F_08086990.S"
F_08086B44:
    .include "func/_F_08086B44.S"
F_08086D2C:
    .include "func/_F_08086D2C.S"
F_08086F74:
    .include "func/_F_08086F74.S"
F_0808707C:
    .include "func/_F_0808707C.S"
F_08087114:
    .include "func/_F_08087114.S"
F_080871A8:
    .include "func/_F_080871A8.S"
F_08087258:
    .include "func/_F_08087258.S"
F_080872C0:
    .include "func/_F_080872C0.S"
F_0808730C:
    .include "func/_F_0808730C.S"
F_080873AC:
    .include "func/_F_080873AC.S"
F_08087420:
    .include "func/_F_08087420.S"
F_08087454:
    .include "func/_F_08087454.S"
    .include "func/initEffectDialogue.S"
F_08087780:
    .include "func/_F_08087780.S"
F_08087838:
    .include "func/_F_08087838.S"
F_080878CC:
    .include "func/_F_080878CC.S"
F_08087960:
    .include "func/_F_08087960.S"
F_08087BA8:
    .include "func/_F_08087BA8.S"
F_08087BDC:
    .include "func/_F_08087BDC.S"
F_08087DD0:
    .include "func/_F_08087DD0.S"
F_08087E6C:
    .include "func/_F_08087E6C.S"
F_08088494:
    .include "func/_F_08088494.S"
F_08088760:
    .include "func/_F_08088760.S"
F_08088850:
    .include "func/_F_08088850.S"
F_080888C0:
    .include "func/_F_080888C0.S"
F_0808897C:
    .include "func/_F_0808897C.S"
F_08088AB4:
    .include "func/_F_08088AB4.S"
F_08088B58:
    .include "func/_F_08088B58.S"
F_08088D08:
    .include "func/_F_08088D08.S"
F_08088D88:
    .include "func/_F_08088D88.S"
F_08088F00:
    .include "func/_F_08088F00.S"
F_08089024:
    .include "func/_F_08089024.S"
F_0808919C:
    .include "func/_F_0808919C.S"
F_08089524:
    .include "func/_F_08089524.S"
F_080896A4:
    .include "func/_F_080896A4.S"
F_0808973C:
    .include "func/_F_0808973C.S"
F_08089794:
    .include "func/_F_08089794.S"
F_080897FC:
    .include "func/_F_080897FC.S"
F_08089850:
    .include "func/_F_08089850.S"
F_080898CC:
    .include "func/_F_080898CC.S"
F_080898E0:
    .include "func/_F_080898E0.S"
F_08089990:
    .include "func/_F_08089990.S"
F_080899DC:
    .include "func/_F_080899DC.S"
F_0808A444:
    .include "func/_F_0808A444.S"
F_0808A45C:
    .include "func/_F_0808A45C.S"
F_0808A4F8:
    .include "func/_F_0808A4F8.S"

    .include "func/calculateDP.S"
L_08008B4A8:
    .word table_17D6F60 - 0x8, 0x00002001, str_mid_duel_progress - 0xA, 0x00002007   @ {ROM pointer, u32} pairs; reader not traced
    .include "func/formatTimeMMSS.S"
F_0808B51C:
    .include "func/_F_0808B51C.S"
F_0808B7DC:
    .include "func/_F_0808B7DC.S"
F_0808BA24:
    .include "func/_F_0808BA24.S"
F_0808BA5C:
    .include "func/_F_0808BA5C.S"
F_0808BB60:
    .include "func/_F_0808BB60.S"
F_0808BB94:
    .include "func/_F_0808BB94.S"
F_0808BC38:
    .include "func/_F_0808BC38.S"
F_0808BCD4:
    .include "func/_F_0808BCD4.S"
F_0808BE1C:
    .include "func/_F_0808BE1C.S"
F_0808C178:
    .include "func/_F_0808C178.S"
F_0808C2A0:
    .include "func/_F_0808C2A0.S"
F_0808C2F8:
    .include "func/_F_0808C2F8.S"
F_0808C5F4:
    .include "func/_F_0808C5F4.S"
F_0808C658:
    .include "func/_F_0808C658.S"
F_0808CBF4:
    .include "func/_F_0808CBF4.S"
F_0808CC3C:
    .include "func/_F_0808CC3C.S"
F_0808CEF8:
    .include "func/_F_0808CEF8.S"
F_0808CFD4:
    .include "func/_F_0808CFD4.S"
F_0808D060:
    .include "func/_F_0808D060.S"
F_0808D15C:
    .include "func/_F_0808D15C.S"
F_0808D568:
    .include "func/_F_0808D568.S"
F_0808D648:
    .include "func/_F_0808D648.S"
F_0808D728:
    .include "func/_F_0808D728.S"
F_0808D938:
    .include "func/_F_0808D938.S"
F_0808D9F4:
    .include "func/_F_0808D9F4.S"
F_0808DAA0:
    .include "func/_F_0808DAA0.S"
F_0808DE54:
    .include "func/_F_0808DE54.S"
F_0808E044:
    .include "func/_F_0808E044.S"
F_0808E218:
    .include "func/_F_0808E218.S"
F_0808E2DC:
    .include "func/_F_0808E2DC.S"
F_0808E404:
    .include "func/_F_0808E404.S"
F_0808E630:
    .include "func/_F_0808E630.S"
F_0808E964:
    .include "func/_F_0808E964.S"
F_0808EE60:
    .include "func/_F_0808EE60.S"
F_0808EF0C:
    .include "func/_F_0808EF0C.S"
F_0808F0DC:
    .include "func/_F_0808F0DC.S"
F_0808F190:
    .include "func/_F_0808F190.S"
F_0808F2A4:
    .include "func/_F_0808F2A4.S"
F_0808F314:
    .include "func/_F_0808F314.S"
F_0808F3B0:
    .include "func/_F_0808F3B0.S"
F_0808F434:
    .include "func/_F_0808F434.S"
F_0808F654:
    .include "func/_F_0808F654.S"
F_0808F96C:
    .include "func/_F_0808F96C.S"
F_0808F9F4:
    .include "func/_F_0808F9F4.S"
F_0808FA20:
    .include "func/_F_0808FA20.S"
F_08090174:
    .include "func/_F_08090174.S"
F_0809022C:
    .include "func/_F_0809022C.S"
F_080903E0:
    .include "func/_F_080903E0.S"
F_08090644:
    .include "func/_F_08090644.S"
F_08090860:
    .include "func/_F_08090860.S"
F_080908CC:
    .include "func/_F_080908CC.S"
F_08090960:
    .include "func/_F_08090960.S"
F_08090A28:
    .include "func/_F_08090A28.S"
F_08090B64:
    .include "func/_F_08090B64.S"
F_08090BF4:
    .include "func/_F_08090BF4.S"
F_08090EC4:
    .include "func/_F_08090EC4.S"
F_080910D8:
    .include "func/_F_080910D8.S"
    .include "func/loadDuelParticipantCardDisplay.S"
F_08091924:
    .include "func/_F_08091924.S"
F_08091AB0:
    .include "func/_F_08091AB0.S"
F_08091B90:
    .include "func/_F_08091B90.S"
F_08091D28:
    .include "func/_F_08091D28.S"
F_08091D4C:
    .include "func/_F_08091D4C.S"
F_08091D8C:
    .include "func/_F_08091D8C.S"
F_08091DC8:
    .include "func/_F_08091DC8.S"
F_08091E10:
    .include "func/_F_08091E10.S"
F_08091E50:
    .include "func/_F_08091E50.S"
F_08091E90:
    .include "func/_F_08091E90.S"
F_08091ED4:
    .include "func/_F_08091ED4.S"
F_08091F14:
    .include "func/_F_08091F14.S"
F_08091F78:
    .include "func/_F_08091F78.S"
F_08091FCC:
    .include "func/_F_08091FCC.S"
F_08092034:
    .include "func/_F_08092034.S"
F_08092210:
    .include "func/_F_08092210.S"
F_080925D8:
    .include "func/_F_080925D8.S"
F_08092620:
    .include "func/_F_08092620.S"
F_0809269C:
    .include "func/_F_0809269C.S"
F_080929EC:
    .include "func/_F_080929EC.S"
F_0809366C:
    .include "func/_F_0809366C.S"
F_08093678:
    .include "func/_F_08093678.S"
F_08093FA4:
    .include "func/_F_08093FA4.S"
F_080941C8:
    .include "func/_F_080941C8.S"
F_08094318:
    .include "func/_F_08094318.S"
F_08094378:
    .include "func/_F_08094378.S"
F_080943C8:
    .include "func/_F_080943C8.S"
F_0809451C:
    .include "func/_F_0809451C.S"
F_080945B8:
    .include "func/_F_080945B8.S"
F_0809469C:
    .include "func/_F_0809469C.S"
F_08094708:
    .include "func/_F_08094708.S"
F_080948F4:
    .include "func/_F_080948F4.S"
F_08094ABC:
    .include "func/_F_08094ABC.S"
F_08094C30:
    .include "func/_F_08094C30.S"
F_08094E64:
    .include "func/_F_08094E64.S"
F_08094FB0:
    .include "func/_F_08094FB0.S"
F_08095004:
    .include "func/_F_08095004.S"
F_08095080:
    .include "func/_F_08095080.S"
F_080955A8:
    .include "func/_F_080955A8.S"
F_08095688:
    .include "func/_F_08095688.S"
F_08095730:
    .include "func/_F_08095730.S"
F_08095898:
    .include "func/_F_08095898.S"
F_080959DC:
    .include "func/_F_080959DC.S"
F_08095FF8:
    .include "func/_F_08095FF8.S"
F_08096424:
    .include "func/_F_08096424.S"
F_08096A5C:
    .include "func/_F_08096A5C.S"
F_08096E18:
    .include "func/_F_08096E18.S"
F_08096E58:
    .include "func/_F_08096E58.S"
F_08096FB0:
    .include "func/_F_08096FB0.S"
F_08097100:
    .include "func/_F_08097100.S"
F_08097558:
    .include "func/_F_08097558.S"
F_08097884:
    .include "func/_F_08097884.S"
    .include "func/paletteTransformPixel.S"
    .include "func/blitCardSpriteDirect.S"
    .include "func/renderCardSpriteToVram.S"
    .include "func/blitTilesToVram.S"
    .include "func/drawCardArtWithDescription.S"
F_08097CBC:
    .include "func/_F_08097CBC.S"
F_08097DE8:
    .include "func/_F_08097DE8.S"
F_08097EE8:
    .include "func/_F_08097EE8.S"
F_080981B4:
    .include "func/_F_080981B4.S"
F_08098504:
    .include "func/_F_08098504.S"
F_080986D8:
    .include "func/_F_080986D8.S"
F_08098784:
    .include "func/_F_08098784.S"
F_08098804:
    .include "func/_F_08098804.S"
F_08098884:
    .include "func/_F_08098884.S"
F_08098960:
    .include "func/_F_08098960.S"
F_08098A48:
    .include "func/_F_08098A48.S"
F_08098AAC:
    .include "func/_F_08098AAC.S"
F_08098FA4:
    .include "func/_F_08098FA4.S"
F_080992FC:
    .include "func/_F_080992FC.S"
F_08099340:
    .include "func/_F_08099340.S"
F_0809937C:
    .include "func/_F_0809937C.S"
F_080993B4:
    .include "func/_F_080993B4.S"
F_0809947C:
    .include "func/_F_0809947C.S"
F_080994C8:
    .include "func/_F_080994C8.S"
F_08099668:
    .include "func/_F_08099668.S"
F_0809970C:
    .include "func/_F_0809970C.S"
F_08099A84:
    .include "func/_F_08099A84.S"
F_08099AB8:
    .include "func/_F_08099AB8.S"
F_08099BD0:
    .include "func/_F_08099BD0.S"
F_08099C20:
    .include "func/_F_08099C20.S"
F_08099C84:
    .include "func/_F_08099C84.S"
F_08099EF8:
    .include "func/_F_08099EF8.S"
F_08099FE4:
    .include "func/_F_08099FE4.S"
F_0809A108:
    .include "func/_F_0809A108.S"
F_0809A1E0:
    .include "func/_F_0809A1E0.S"
F_0809A4B4:
    .include "func/_F_0809A4B4.S"
F_0809A510:
    .include "func/_F_0809A510.S"
F_0809A588:
    .include "func/_F_0809A588.S"
F_0809A934:
    .include "func/_F_0809A934.S"
F_0809A978:
    .include "func/_F_0809A978.S"
F_0809A98C:
    .include "func/_F_0809A98C.S"
F_0809A9EC:
    .include "func/_F_0809A9EC.S"
F_0809AAB4:
    .include "func/_F_0809AAB4.S"
F_0809AB18:
    .include "func/_F_0809AB18.S"
F_0809AB78:
    .include "func/_F_0809AB78.S"
F_0809ACA8:
    .include "func/_F_0809ACA8.S"
F_0809ADCC:
    .include "func/_F_0809ADCC.S"
F_0809AFB0:
    .include "func/_F_0809AFB0.S"
F_0809B1E4:
    .include "func/_F_0809B1E4.S"
F_0809B488:
    .include "func/_F_0809B488.S"
F_0809B590:
    .include "func/_F_0809B590.S"
F_0809B6B4:
    .include "func/_F_0809B6B4.S"
F_0809B800:
    .include "func/_F_0809B800.S"
F_0809B910:
    .include "func/_F_0809B910.S"
F_0809B9AC:
    .include "func/_F_0809B9AC.S"
F_0809BA5C:
    .include "func/_F_0809BA5C.S"
F_0809BB44:
    .include "func/_F_0809BB44.S"
F_0809BBD4:
    .include "func/_F_0809BBD4.S"
F_0809BCD4:
    .include "func/_F_0809BCD4.S"
F_0809BD28:
    .include "func/_F_0809BD28.S"
F_0809BDDC:
    .include "func/_F_0809BDDC.S"
F_0809BE78:
    .include "func/_F_0809BE78.S"
F_0809BF5C:
    .include "func/_F_0809BF5C.S"
F_0809BF84:
    .include "func/_F_0809BF84.S"
F_0809BFB8:
    .include "func/_F_0809BFB8.S"
F_0809C030:
    .include "func/_F_0809C030.S"
F_0809C0BC:
    .include "func/_F_0809C0BC.S"
F_0809C16C:
    .include "func/_F_0809C16C.S"
F_0809C298:
    .include "func/_F_0809C298.S"
F_0809C2D4:
    .include "func/_F_0809C2D4.S"
F_0809C398:
    .include "func/_F_0809C398.S"
F_0809C3FC:
    .include "func/_F_0809C3FC.S"
F_0809C464:
    .include "func/_F_0809C464.S"
F_0809C5E0:
    .include "func/_F_0809C5E0.S"
F_0809C760:
    .include "func/_F_0809C760.S"
F_0809C79C:
    .include "func/_F_0809C79C.S"
F_0809C840:
    .include "func/_F_0809C840.S"
F_0809C854:
    .include "func/_F_0809C854.S"
F_0809C8E4:
    .include "func/_F_0809C8E4.S"
F_0809C8F8:
    .include "func/_F_0809C8F8.S"
F_0809C8FC:
    .include "func/_F_0809C8FC.S"
F_0809C92C:
    .include "func/_F_0809C92C.S"
F_0809C9A8:
    .include "func/_F_0809C9A8.S"
F_0809C9FC:
    .include "func/_F_0809C9FC.S"
F_0809CBF4:
    .include "func/_F_0809CBF4.S"
F_0809CC60:
    .include "func/_F_0809CC60.S"
F_0809CCD4:
    .include "func/_F_0809CCD4.S"
F_0809CD50:
    .include "func/_F_0809CD50.S"
F_0809CE64:
    .include "func/_F_0809CE64.S"
F_0809D590:
    .include "func/_F_0809D590.S"
F_0809D650:
    .include "func/_F_0809D650.S"
F_0809D908:
    .include "func/_F_0809D908.S"
F_0809DB10:
    .include "func/_F_0809DB10.S"
F_0809DB58:
    .include "func/_F_0809DB58.S"
F_0809DBA0:
    .include "func/_F_0809DBA0.S"
F_0809DBB4:
    .include "func/_F_0809DBB4.S"
F_0809DD34:
    .include "func/_F_0809DD34.S"
F_0809DD78:
    .include "func/_F_0809DD78.S"
F_0809DDC0:
    .include "func/_F_0809DDC0.S"
F_0809DDE8:
    .include "func/_F_0809DDE8.S"
F_0809DE14:
    .include "func/_F_0809DE14.S"
F_0809DEA8:
    .include "func/_F_0809DEA8.S"
F_0809DF58:
    .include "func/_F_0809DF58.S"
F_0809DFC4:
    .include "func/_F_0809DFC4.S"
F_0809E018:
    .include "func/_F_0809E018.S"
F_0809E094:
    .include "func/_F_0809E094.S"
F_0809E0A4:
    .include "func/_F_0809E0A4.S"
F_0809E0D4:
    .include "func/_F_0809E0D4.S"
F_0809E190:
    .include "func/_F_0809E190.S"
F_0809E1D4:
    .include "func/_F_0809E1D4.S"
F_0809E254:
    .include "func/_F_0809E254.S"
F_0809E280:
    .include "func/_F_0809E280.S"
F_0809E29C:
    .include "func/_F_0809E29C.S"
F_0809E2D8:
    .include "func/_F_0809E2D8.S"
F_0809E334:
    .include "func/_F_0809E334.S"
    .include "func/roomUiInit.S"
F_0809E468:
    .include "func/_F_0809E468.S"
    .include "func/roomScriptExecutor.S"
    .include "func/roomUiUpdate.S"
F_0809E780:
    .include "func/_F_0809E780.S"
    .include "func/showBedtimeThought.S"
F_0809E95C:
    .include "func/_F_0809E95C.S"
    .include "func/renderRoomMenu.S"
    .include "func/roomMenuInputHandler.S"
F_0809F3DC:
    .include "func/_F_0809F3DC.S"
F_0809F48C:
    .include "func/_F_0809F48C.S"
F_0809F594:
    .include "func/_F_0809F594.S"
F_0809F960:
    .include "func/_F_0809F960.S"
    .include "func/showMorningThought.S"
F_0809FCA0:
    .include "func/_F_0809FCA0.S"
F_0809FD74:
    .include "func/_F_0809FD74.S"
F_0809FE48:
    .include "func/_F_0809FE48.S"
F_0809FEE8:
    .include "func/_F_0809FEE8.S"
    .include "func/calculatePlayerRank.S"
    .include "func/setPlayerDormFlags.S"
    .include "func/setPlayerRankBits.S"
    .include "func/roomCleanupForMenu.S"
    .include "func/roomMenuTransitionUpdate.S"
F_080A0708:
    .include "func/_F_080A0708.S"
    .include "func/roomScreenStateMachine.S"
F_080A0BA0:
    .include "func/_F_080A0BA0.S"
F_080A12F0:
    .include "func/_F_080A12F0.S"
F_080A14C4:
    .include "func/_F_080A14C4.S"
F_080A14D0:
    .include "func/_F_080A14D0.S"
F_080A1528:
    .include "func/_F_080A1528.S"
F_080A157C:
    .include "func/_F_080A157C.S"
F_080A15E4:
    .include "func/_F_080A15E4.S"
F_080A1674:
    .include "func/_F_080A1674.S"
F_080A16D4:
    .include "func/_F_080A16D4.S"
F_080A1760:
    .include "func/_F_080A1760.S"
F_080A17A8:
    .include "func/_F_080A17A8.S"
F_080A17E4:
    .include "func/_F_080A17E4.S"
F_080A1814:
    .include "func/_F_080A1814.S"
    .include "func/dialogShowReserve.S"
F_080A1864:
    .include "func/_F_080A1864.S"
F_080A1910:
    .include "func/_F_080A1910.S"
    .include "func/dialogShowWithDuelistPortrait.S"
    .include "func/dialogInteractSelectorSm.S"
    .include "func/dialogBatchLoaderSm.S"
F_080A1EF0:
    .include "func/_F_080A1EF0.S"
    .include "func/rankAndDormEvaluationSm.S"
F_080A2458:
    .include "func/_F_080A2458.S"
F_080A2654:
    .include "func/_F_080A2654.S"
F_080A2784:
    .include "func/_F_080A2784.S"
F_080A2A6C:
    .include "func/_F_080A2A6C.S"
F_080A2C74:
    .include "func/_F_080A2C74.S"
F_080A2D48:
    .include "func/_F_080A2D48.S"
F_080A2DF0:
    .include "func/_F_080A2DF0.S"
F_080A2E58:
    .include "func/_F_080A2E58.S"
F_080A2F04:
    .include "func/_F_080A2F04.S"
    .include "func/returnsOne.S"
F_080A2F80:
    .include "func/_F_080A2F80.S"
F_080A2FD0:
    .include "func/_F_080A2FD0.S"
F_080A300C:
    .include "func/_F_080A300C.S"
F_080A38AC:
    .include "func/_F_080A38AC.S"
F_080A38D0:
    .include "func/_F_080A38D0.S"
F_080A38F4:
    .include "func/_F_080A38F4.S"
F_080A39D8:
    .include "func/_F_080A39D8.S"
F_080A3A44:
    .include "func/_F_080A3A44.S"
F_080A3B3C:
    .include "func/_F_080A3B3C.S"
F_080A3C0C:
    .include "func/_F_080A3C0C.S"
    .include "func/showRankChangeNotification.S"
    .include "func/showDormChangeNotification.S"
    .include "func/examDuelDisplayCardIcons.S"
F_080A3F08:
    .include "func/_F_080A3F08.S"
F_080A406C:
    .include "func/_F_080A406C.S"
F_080A4160:
    .include "func/_F_080A4160.S"
F_080A41AC:
    .include "func/_F_080A41AC.S"
F_080A4300:
    .include "func/_F_080A4300.S"
F_080A4374:
    .include "func/_F_080A4374.S"
F_080A4398:
    .include "func/_F_080A4398.S"
F_080A44A0:
    .include "func/_F_080A44A0.S"
F_080A44FC:
    .include "func/_F_080A44FC.S"
F_080A45E4:
    .include "func/_F_080A45E4.S"
F_080A4744:
    .include "func/_F_080A4744.S"
F_080A47AC:
    .include "func/_F_080A47AC.S"
F_080A4828:
    .include "func/_F_080A4828.S"
F_080A490C:
    .include "func/_F_080A490C.S"
F_080A4980:
    .include "func/_F_080A4980.S"
F_080A4AAC:
    .include "func/_F_080A4AAC.S"
F_080A4B1C:
    .include "func/_F_080A4B1C.S"
F_080A4B48:
    .include "func/_F_080A4B48.S"
F_080A4B80:
    .include "func/_F_080A4B80.S"
F_080A4BE0:
    .include "func/_F_080A4BE0.S"
F_080A4C30:
    .include "func/_F_080A4C30.S"
F_080A4C98:
    .include "func/_F_080A4C98.S"
F_080A4CE4:
    .include "func/_F_080A4CE4.S"
F_080A4D14:
    .include "func/_F_080A4D14.S"
F_080A4E40:
    .include "func/_F_080A4E40.S"
F_080A4E98:
    .include "func/_F_080A4E98.S"
F_080A4F50:
    .include "func/_F_080A4F50.S"
F_080A5014:
    .include "func/_F_080A5014.S"
F_080A5078:
    .include "func/_F_080A5078.S"
F_080A50D0:
    .include "func/_F_080A50D0.S"
F_080A50E8:
    .include "func/_F_080A50E8.S"
F_080A5184:
    .include "func/_F_080A5184.S"
F_080A521C:
    .include "func/_F_080A521C.S"
F_080A52D4:
    .include "func/_F_080A52D4.S"
F_080A533C:
    .include "func/_F_080A533C.S"
F_080A53C0:
    .include "func/_F_080A53C0.S"
F_080A54D8:
    .include "func/_F_080A54D8.S"
F_080A550C:
    .include "func/_F_080A550C.S"
F_080A553C:
    .include "func/_F_080A553C.S"
F_080A556C:
    .include "func/_F_080A556C.S"
F_080A55B0:
    .include "func/_F_080A55B0.S"
F_080A562C:
    .include "func/_F_080A562C.S"
F_080A5684:
    .include "func/_F_080A5684.S"
F_080A56B4:
    .include "func/_F_080A56B4.S"
F_080A57F0:
    .include "func/_F_080A57F0.S"
F_080A5838:
    .include "func/_F_080A5838.S"
F_080A5880:
    .include "func/_F_080A5880.S"
F_080A58C0:
    .include "func/_F_080A58C0.S"
    .include "func/examDuelDisplayCardTextbox.S"
F_080A5AFC:
    .include "func/_F_080A5AFC.S"
F_080A5D10:
    .include "func/_F_080A5D10.S"
F_080A5D54:
    .include "func/_F_080A5D54.S"
F_080A5DF8:
    .include "func/_F_080A5DF8.S"
F_080A5E3C:
    .include "func/_F_080A5E3C.S"
F_080A5E84:
    .include "func/_F_080A5E84.S"
F_080A5EC4:
    .include "func/_F_080A5EC4.S"
F_080A6038:
    .include "func/_F_080A6038.S"
F_080A60A0:
    .include "func/_F_080A60A0.S"
F_080A6224:
    .include "func/_F_080A6224.S"
F_080A6260:
    .include "func/_F_080A6260.S"
F_080A6460:
    .include "func/_F_080A6460.S"
F_080A6508:
    .include "func/_F_080A6508.S"
F_080A65D8:
    .include "func/_F_080A65D8.S"
F_080A6604:
    .include "func/_F_080A6604.S"
    .include "func/replaceCardnameInTemplate.S"
F_080A6850:
    .include "func/_F_080A6850.S"
F_080A68C4:
    .include "func/_F_080A68C4.S"
    .include "func/getCardNameOrYesNoString.S"
F_080A6B24:
    .include "func/_F_080A6B24.S"
F_080A6B70:
    .include "func/_F_080A6B70.S"
    .include "func/roomHandlerSlot0.S"
    .include "func/roomHandlerSlot1.S"
    .include "func/roomHandlerSlot2.S"
    .include "func/roomHandlerSlot4.S"
    .include "func/roomHandlerSlot5.S"
    .include "func/roomHandlerSlot8.S"
F_080A7558:
    .include "func/_F_080A7558.S"
F_080A7588:
    .include "func/_F_080A7588.S"
F_080A760C:
    .include "func/_F_080A760C.S"
F_080A7828:
    .include "func/_F_080A7828.S"
F_080A7A0C:
    .include "func/_F_080A7A0C.S"
F_080A7AE8:
    .include "func/_F_080A7AE8.S"
F_080A7B28:
    .include "func/_F_080A7B28.S"
F_080A7B5C:
    .include "func/_F_080A7B5C.S"
    .include "func/roomHandlerSlot3.S"
F_080A7BF4:
    .include "func/_F_080A7BF4.S"
    .include "func/interactionStateAllocInit.S"
    .include "func/dispatchRoomMenuHandler.S"
F_080A7D20:
    .include "func/_F_080A7D20.S"
F_080A7D64:
    .include "func/_F_080A7D64.S"
F_080A7E04:
    .include "func/_F_080A7E04.S"
F_080A80C0:
    .include "func/_F_080A80C0.S"
F_080A80D4:
    .include "func/_F_080A80D4.S"
F_080A8164:
    .include "func/_F_080A8164.S"
F_080A8194:
    .include "func/_F_080A8194.S"
F_080A8310:
    .include "func/_F_080A8310.S"
F_080A8360:
    .include "func/_F_080A8360.S"
F_080A83B8:
    .include "func/_F_080A83B8.S"
F_080A83F8:
    .include "func/_F_080A83F8.S"
F_080A843C:
    .include "func/_F_080A843C.S"
F_080A84E8:
    .include "func/_F_080A84E8.S"
F_080A84EC:
    .include "func/_F_080A84EC.S"
F_080A8530:
    .include "func/_F_080A8530.S"
F_080A8574:
    .include "func/_F_080A8574.S"
F_080A85C8:
    .include "func/_F_080A85C8.S"
F_080A8810:
    .include "func/_F_080A8810.S"
F_080A8820:
    .include "func/_F_080A8820.S"
F_080A88AC:
    .include "func/_F_080A88AC.S"
F_080A88FC:
    .include "func/_F_080A88FC.S"
F_080A8938:
    .include "func/_F_080A8938.S"
F_080A89F8:
    .include "func/_F_080A89F8.S"
F_080A8A44:
    .include "func/_F_080A8A44.S"
F_080A8A88:
    .include "func/_F_080A8A88.S"
F_080A8B7C:
    .include "func/_F_080A8B7C.S"
F_080A8DC4:
    .include "func/_F_080A8DC4.S"
F_080A9048:
    .include "func/_F_080A9048.S"
F_080A9358:
    .include "func/_F_080A9358.S"
F_080A9458:
    .include "func/_F_080A9458.S"
F_080A947C:
    .include "func/_F_080A947C.S"
F_080A94A0:
    .include "func/_F_080A94A0.S"
F_080A94DC:
    .include "func/_F_080A94DC.S"
F_080A9534:
    .include "func/_F_080A9534.S"
    .include "func/getMiscStrings.S"
F_080A95EC:
    .include "func/_F_080A95EC.S"
F_080A962C:
    .include "func/_F_080A962C.S"
F_080A96A0:
    .include "func/_F_080A96A0.S"
F_080A9750:
    .include "func/_F_080A9750.S"
F_080A9780:
    .include "func/_F_080A9780.S"
F_080A97E8:
    .include "func/_F_080A97E8.S"
F_080A97F8:
    .include "func/_F_080A97F8.S"
F_080A985C:
    .include "func/_F_080A985C.S"
F_080A99A8:
    .include "func/_F_080A99A8.S"
F_080A9B74:
    .include "func/_F_080A9B74.S"
F_080A9C7C:
    .include "func/_F_080A9C7C.S"
F_080A9CCC:
    .include "func/_F_080A9CCC.S"
F_080A9D9C:
    .include "func/_F_080A9D9C.S"
F_080AA048:
    .include "func/_F_080AA048.S"
F_080AA098:
    .include "func/_F_080AA098.S"
F_080AA0C8:
    .include "func/_F_080AA0C8.S"
F_080AA198:
    .include "func/_F_080AA198.S"
F_080AA26C:
    .include "func/_F_080AA26C.S"
F_080AA280:
    .include "func/_F_080AA280.S"
F_080AA43C:
    .include "func/_F_080AA43C.S"
F_080AA4F4:
    .include "func/_F_080AA4F4.S"
F_080AA530:
    .include "func/_F_080AA530.S"
F_080AA57C:
    .include "func/_F_080AA57C.S"
F_080AA5C0:
    .include "func/_F_080AA5C0.S"
F_080AA648:
    .include "func/_F_080AA648.S"
F_080AA7C8:
    .include "func/_F_080AA7C8.S"
F_080AA8DC:
    .include "func/_F_080AA8DC.S"
F_080AA968:
    .include "func/_F_080AA968.S"
F_080AAA5C:
    .include "func/_F_080AAA5C.S"
F_080AAAE0:
    .include "func/_F_080AAAE0.S"
F_080AACC4:
    .include "func/_F_080AACC4.S"
F_080AAD88:
    .include "func/_F_080AAD88.S"
F_080AAEEC:
    .include "func/_F_080AAEEC.S"
F_080AAFC8:
    .include "func/_F_080AAFC8.S"
F_080AB14C:
    .include "func/_F_080AB14C.S"
F_080AB268:
    .include "func/_F_080AB268.S"
F_080AB400:
    .include "func/_F_080AB400.S"
F_080AB528:
    .include "func/_F_080AB528.S"
F_080AB5D0:
    .include "func/_F_080AB5D0.S"
F_080AB6EC:
    .include "func/_F_080AB6EC.S"
F_080AB888:
    .include "func/_F_080AB888.S"
F_080AB8FC:
    .include "func/_F_080AB8FC.S"
F_080AB9AC:
    .include "func/_F_080AB9AC.S"
F_080ABAB0:
    .include "func/_F_080ABAB0.S"
F_080ABADC:
    .include "func/_F_080ABADC.S"
F_080ABBA0:
    .include "func/_F_080ABBA0.S"
F_080ABBF8:
    .include "func/_F_080ABBF8.S"
F_080ABD30:
    .include "func/_F_080ABD30.S"
F_080ABE58:
    .include "func/_F_080ABE58.S"
F_080AC0F4:
    .include "func/_F_080AC0F4.S"
F_080AC14C:
    .include "func/_F_080AC14C.S"
F_080AC288:
    .include "func/_F_080AC288.S"
F_080AC43C:
    .include "func/_F_080AC43C.S"
F_080AC4BC:
    .include "func/_F_080AC4BC.S"
F_080AC5B4:
    .include "func/_F_080AC5B4.S"
F_080AC5E8:
    .include "func/_F_080AC5E8.S"
F_080AC9EC:
    .include "func/_F_080AC9EC.S"
F_080ACA14:
    .include "func/_F_080ACA14.S"
F_080ACBE0:
    .include "func/_F_080ACBE0.S"
F_080ACDBC:
    .include "func/_F_080ACDBC.S"
    .include "func/cardSelectionOrDisplayHandler.S"
F_080AD104:
    .include "func/_F_080AD104.S"
    .include "func/cardPileBackgroundLoad.S"
F_080AD3F4:
    .include "func/_F_080AD3F4.S"
F_080AD4B8:
    .include "func/_F_080AD4B8.S"
F_080AD53C:
    .include "func/_F_080AD53C.S"
F_080AD6D4:
    .include "func/_F_080AD6D4.S"
    .include "func/loadDuelUiGraphics080ad728.S"
F_080AD820:
    .include "func/_F_080AD820.S"
    .include "func/loadCardDisplayToVram.S"
    .include "func/cardDisplayRenderer.S"
F_080AD9E0:
    .include "func/_F_080AD9E0.S"
F_080ADABC:
    .include "func/_F_080ADABC.S"
F_080ADB9C:
    .include "func/_F_080ADB9C.S"
F_080ADC6C:
    .include "func/_F_080ADC6C.S"
F_080ADE9C:
    .include "func/_F_080ADE9C.S"
F_080ADF30:
    .include "func/_F_080ADF30.S"
F_080ADFD8:
    .include "func/_F_080ADFD8.S"
F_080AE0C0:
    .include "func/_F_080AE0C0.S"
F_080AE0F8:
    .include "func/_F_080AE0F8.S"
F_080AE130:
    .include "func/_F_080AE130.S"
F_080AE1D0:
    .include "func/_F_080AE1D0.S"
F_080AE458:
    .include "func/_F_080AE458.S"
F_080AE5A8:
    .include "func/_F_080AE5A8.S"
F_080AE6A0:
    .include "func/_F_080AE6A0.S"
F_080AE8F4:
    .include "func/_F_080AE8F4.S"
F_080AEB80:
    .include "func/_F_080AEB80.S"
F_080AEC28:
    .include "func/_F_080AEC28.S"
F_080AEE08:
    .include "func/_F_080AEE08.S"
F_080AF0E8:
    .include "func/_F_080AF0E8.S"
F_080AF19C:
    .include "func/_F_080AF19C.S"
F_080AF278:
    .include "func/_F_080AF278.S"
F_080AF39C:
    .include "func/_F_080AF39C.S"
F_080AF4E8:
    .include "func/_F_080AF4E8.S"
F_080AF5D8:
    .include "func/_F_080AF5D8.S"
F_080AF698:
    .include "func/_F_080AF698.S"
F_080AF788:
    .include "func/_F_080AF788.S"
F_080AF874:
    .include "func/_F_080AF874.S"
F_080AF904:
    .include "func/_F_080AF904.S"
F_080AFDE0:
    .include "func/_F_080AFDE0.S"
F_080AFE70:
    .include "func/_F_080AFE70.S"
F_080B002C:
    .include "func/_F_080B002C.S"
F_080B01AC:
    .include "func/_F_080B01AC.S"
F_080B0234:
    .include "func/_F_080B0234.S"
F_080B0314:
    .include "func/_F_080B0314.S"
F_080B03B8:
    .include "func/_F_080B03B8.S"
F_080B0488:
    .include "func/_F_080B0488.S"
F_080B056C:
    .include "func/_F_080B056C.S"
F_080B05BC:
    .include "func/_F_080B05BC.S"
    .include "func/cardSelectionScreenMainLoop.S"
F_080B06CC:
    .include "func/_F_080B06CC.S"
F_080B06F4:
    .include "func/_F_080B06F4.S"
F_080B0744:
    .include "func/_F_080B0744.S"
F_080B07A4:
    .include "func/_F_080B07A4.S"
F_080B0804:
    .include "func/_F_080B0804.S"
F_080B0864:
    .include "func/_F_080B0864.S"
F_080B08B0:
    .include "func/_F_080B08B0.S"
F_080B08FC:
    .include "func/_F_080B08FC.S"
F_080B0948:
    .include "func/_F_080B0948.S"
F_080B0998:
    .include "func/_F_080B0998.S"
F_080B09DC:
    .include "func/_F_080B09DC.S"
F_080B0AB8:
    .include "func/_F_080B0AB8.S"
F_080B0D7C:
    .include "func/_F_080B0D7C.S"
F_080B0E18:
    .include "func/_F_080B0E18.S"
F_080B0EB4:
    .include "func/_F_080B0EB4.S"
F_080B0FB4:
    .include "func/_F_080B0FB4.S"
F_080B1134:
    .include "func/_F_080B1134.S"
F_080B148C:
    .include "func/_F_080B148C.S"
F_080B195C:
    .include "func/_F_080B195C.S"
F_080B19D0:
    .include "func/_F_080B19D0.S"
F_080B19F8:
    .include "func/_F_080B19F8.S"
F_080B1A1C:
    .include "func/_F_080B1A1C.S"
F_080B1A64:
    .include "func/_F_080B1A64.S"
F_080B1B00:
    .include "func/_F_080B1B00.S"
F_080B1BE8:
    .include "func/_F_080B1BE8.S"
F_080B1DE8:
    .include "func/_F_080B1DE8.S"
F_080B2160:
    .include "func/_F_080B2160.S"
F_080B21F4:
    .include "func/_F_080B21F4.S"
F_080B2254:
    .include "func/_F_080B2254.S"
F_080B22B0:
    .include "func/_F_080B22B0.S"
F_080B22E8:
    .include "func/_F_080B22E8.S"
F_080B2320:
    .include "func/_F_080B2320.S"
F_080B23E0:
    .include "func/_F_080B23E0.S"
F_080B2508:
    .include "func/_F_080B2508.S"
F_080B2594:
    .include "func/_F_080B2594.S"
    .include "func/cardMenuStateMachine.S"
F_080B2BC0:
    .include "func/_F_080B2BC0.S"
F_080B2D54:
    .include "func/_F_080B2D54.S"
F_080B2F24:
    .include "func/_F_080B2F24.S"
F_080B2FEC:
    .include "func/_F_080B2FEC.S"
F_080B304C:
    .include "func/_F_080B304C.S"
F_080B30C0:
    .include "func/_F_080B30C0.S"
F_080B3150:
    .include "func/_F_080B3150.S"
F_080B31B4:
    .include "func/_F_080B31B4.S"
F_080B3230:
    .include "func/_F_080B3230.S"
F_080B3314:
    .include "func/_F_080B3314.S"
F_080B33F8:
    .include "func/_F_080B33F8.S"
F_080B3480:
    .include "func/_F_080B3480.S"
F_080B3788:
    .include "func/_F_080B3788.S"
F_080B37DC:
    .include "func/_F_080B37DC.S"
F_080B3850:
    .include "func/_F_080B3850.S"
F_080B3884:
    .include "func/_F_080B3884.S"
F_080B3A0C:
    .include "func/_F_080B3A0C.S"
F_080B3AE0:
    .include "func/_F_080B3AE0.S"
F_080B3C08:
    .include "func/_F_080B3C08.S"
F_080B3D88:
    .include "func/_F_080B3D88.S"
F_080B3FC8:
    .include "func/_F_080B3FC8.S"
F_080B4200:
    .include "func/_F_080B4200.S"
F_080B440C:
    .include "func/_F_080B440C.S"
F_080B4678:
    .include "func/_F_080B4678.S"
F_080B47AC:
    .include "func/_F_080B47AC.S"
F_080B48A0:
    .include "func/_F_080B48A0.S"
F_080B4934:
    .include "func/_F_080B4934.S"
F_080B49C8:
    .include "func/_F_080B49C8.S"
F_080B4A8C:
    .include "func/_F_080B4A8C.S"
F_080B4AD8:
    .include "func/_F_080B4AD8.S"
F_080B4B78:
    .include "func/_F_080B4B78.S"
F_080B4C58:
    .include "func/_F_080B4C58.S"
F_080B4C8C:
    .include "func/_F_080B4C8C.S"
F_080B4E2C:
    .include "func/_F_080B4E2C.S"
F_080B4ED4:
    .include "func/_F_080B4ED4.S"
F_080B4F80:
    .include "func/_F_080B4F80.S"
F_080B5014:
    .include "func/_F_080B5014.S"
F_080B50B4:
    .include "func/_F_080B50B4.S"
F_080B5354:
    .include "func/_F_080B5354.S"
F_080B56F4:
    .include "func/_F_080B56F4.S"
F_080B58B4:
    .include "func/_F_080B58B4.S"
F_080B5AA0:
    .include "func/_F_080B5AA0.S"
F_080B5B64:
    .include "func/_F_080B5B64.S"
F_080B5C1C:
    .include "func/_F_080B5C1C.S"
F_080B5C34:
    .include "func/_F_080B5C34.S"
F_080B5C4C:
    .include "func/_F_080B5C4C.S"
F_080B5C64:
    .include "func/_F_080B5C64.S"
F_080B5C7C:
    .include "func/_F_080B5C7C.S"
F_080B5CEC:
    .include "func/_F_080B5CEC.S"
F_080B5DF8:
    .include "func/_F_080B5DF8.S"
F_080B5F50:
    .include "func/_F_080B5F50.S"
    .include "func/duelCardIterationOrSelection.S"
F_080B6190:
    .include "func/_F_080B6190.S"
F_080B6250:
    .include "func/_F_080B6250.S"
F_080B64E8:
    .include "func/_F_080B64E8.S"
F_080B6548:
    .include "func/_F_080B6548.S"
F_080B65C0:
    .include "func/_F_080B65C0.S"
    .include "func/drawCardDescriptionPopup.S"
F_080B6710:
    .include "func/_F_080B6710.S"
F_080B6828:
    .include "func/_F_080B6828.S"
F_080B6854:
    .include "func/_F_080B6854.S"
F_080B6898:
    .include "func/_F_080B6898.S"
F_080B6A58:
    .include "func/_F_080B6A58.S"
F_080B6BC8:
    .include "func/_F_080B6BC8.S"
F_080B6C14:
    .include "func/_F_080B6C14.S"
F_080B6C68:
    .include "func/_F_080B6C68.S"
F_080B6DE8:
    .include "func/_F_080B6DE8.S"
F_080B6E78:
    .include "func/_F_080B6E78.S"
F_080B6F0C:
    .include "func/_F_080B6F0C.S"
F_080B6F58:
    .include "func/_F_080B6F58.S"
F_080B6FA8:
    .include "func/_F_080B6FA8.S"
F_080B6FE8:
    .include "func/_F_080B6FE8.S"
F_080B7010:
    .include "func/_F_080B7010.S"
F_080B7050:
    .include "func/_F_080B7050.S"
F_080B7064:
    .include "func/_F_080B7064.S"
F_080B708C:
    .include "func/_F_080B708C.S"
F_080B70B0:
    .include "func/_F_080B70B0.S"
F_080B70E4:
    .include "func/_F_080B70E4.S"
F_080B7188:
    .include "func/_F_080B7188.S"
F_080B71BC:
    .include "func/_F_080B71BC.S"
F_080B71F0:
    .include "func/_F_080B71F0.S"
F_080B7264:
    .include "func/_F_080B7264.S"
F_080B729C:
    .include "func/_F_080B729C.S"
F_080B72D4:
    .include "func/_F_080B72D4.S"
F_080B72F4:
    .include "func/_F_080B72F4.S"
F_080B7450:
    .include "func/_F_080B7450.S"
F_080B7464:
    .include "func/_F_080B7464.S"
F_080B7568:
    .include "func/_F_080B7568.S"
F_080B7634:
    .include "func/_F_080B7634.S"
F_080B76BC:
    .include "func/_F_080B76BC.S"
F_080B7790:
    .include "func/_F_080B7790.S"
F_080B782C:
    .include "func/_F_080B782C.S"
F_080B7914:
    .include "func/_F_080B7914.S"
F_080B7998:
    .include "func/_F_080B7998.S"
F_080B7A34:
    .include "func/_F_080B7A34.S"
F_080B7B20:
    .include "func/_F_080B7B20.S"
F_080B7B84:
    .include "func/_F_080B7B84.S"
F_080B7BE4:
    .include "func/_F_080B7BE4.S"
F_080B7C4C:
    .include "func/_F_080B7C4C.S"
F_080B7DEC:
    .include "func/_F_080B7DEC.S"
F_080B7F24:
    .include "func/_F_080B7F24.S"
F_080B7F48:
    .include "func/_F_080B7F48.S"
F_080B7FE8:
    .include "func/_F_080B7FE8.S"
F_080B80F8:
    .include "func/_F_080B80F8.S"
F_080B811C:
    .include "func/_F_080B811C.S"
F_080B8150:
    .include "func/_F_080B8150.S"
F_080B81BC:
    .include "func/_F_080B81BC.S"
F_080B8244:
    .include "func/_F_080B8244.S"
F_080B8454:
    .include "func/_F_080B8454.S"
F_080B84CC:
    .include "func/_F_080B84CC.S"
F_080B8548:
    .include "func/_F_080B8548.S"
F_080B8578:
    .include "func/_F_080B8578.S"
F_080B8634:
    .include "func/_F_080B8634.S"
F_080B86A8:
    .include "func/_F_080B86A8.S"
F_080B87C0:
    .include "func/_F_080B87C0.S"
F_080B88E8:
    .include "func/_F_080B88E8.S"
F_080B8978:
    .include "func/_F_080B8978.S"
F_080B8AA4:
    .include "func/_F_080B8AA4.S"
F_080B8B14:
    .include "func/_F_080B8B14.S"
F_080B8B58:
    .include "func/_F_080B8B58.S"
F_080B8BA8:
    .include "func/_F_080B8BA8.S"
F_080B8D90:
    .include "func/_F_080B8D90.S"
    .include "func/duelUiWithCardDisplay.S"
F_080B93F4:
    .include "func/_F_080B93F4.S"
F_080B9598:
    .include "func/_F_080B9598.S"
F_080B9698:
    .include "func/_F_080B9698.S"
F_080B96E8:
    .include "func/_F_080B96E8.S"
F_080B97B4:
    .include "func/_F_080B97B4.S"
F_080B986C:
    .include "func/_F_080B986C.S"
F_080B9B90:
    .include "func/_F_080B9B90.S"
F_080B9C80:
    .include "func/_F_080B9C80.S"
F_080B9D58:
    .include "func/_F_080B9D58.S"
F_080B9E4C:
    .include "func/_F_080B9E4C.S"
F_080BA09C:
    .include "func/_F_080BA09C.S"
F_080BA2C4:
    .include "func/_F_080BA2C4.S"
F_080BA36C:
    .include "func/_F_080BA36C.S"
F_080BA444:
    .include "func/_F_080BA444.S"
F_080BA538:
    .include "func/_F_080BA538.S"
F_080BA5FC:
    .include "func/_F_080BA5FC.S"
F_080BA698:
    .include "func/_F_080BA698.S"
F_080BA708:
    .include "func/_F_080BA708.S"
F_080BA76C:
    .include "func/_F_080BA76C.S"
F_080BA818:
    .include "func/_F_080BA818.S"
F_080BA834:
    .include "func/_F_080BA834.S"
F_080BACC0:
    .include "func/_F_080BACC0.S"
F_080BAF38:
    .include "func/_F_080BAF38.S"
F_080BAF54:
    .include "func/_F_080BAF54.S"
F_080BAFF8:
    .include "func/_F_080BAFF8.S"
F_080BB070:
    .include "func/_F_080BB070.S"
F_080BB120:
    .include "func/_F_080BB120.S"
F_080BB140:
    .include "func/_F_080BB140.S"
F_080BB228:
    .include "func/_F_080BB228.S"
F_080BB444:
    .include "func/_F_080BB444.S"
F_080BB4F4:
    .include "func/_F_080BB4F4.S"
F_080BB568:
    .include "func/_F_080BB568.S"
F_080BB5C8:
    .include "func/_F_080BB5C8.S"
    .include "func/gameUiStringById.S"
    .include "func/loadPlaceName.S"
    .include "func/loadAreaName.S"
    .include "func/loadDuelistFullName.S"
    .include "func/loadDuelistShortName.S"
    .include "func/getRankTitle.S"
    .include "func/getDormText.S"
F_080BB7B8:
    .include "func/_F_080BB7B8.S"
F_080BB860:
    .include "func/_F_080BB860.S"
F_080BB890:
    .include "func/_F_080BB890.S"
F_080BB8C0:
    .include "func/_F_080BB8C0.S"
    .include "func/handleHashFormatCodes.S"
    .include "func/getFormatCodeArgLength.S"
    .include "func/pushFormatStack.S"
    .include "func/popFormatStack.S"
F_080BBD10:
    .include "func/_F_080BBD10.S"
F_080BBDD8:
    .include "func/_F_080BBDD8.S"
    .include "func/formatTextProcessor.S"
F_080BCB70:
    .include "func/_F_080BCB70.S"
F_080BCB84:
    .include "func/_F_080BCB84.S"
F_080BCCB4:
    .include "func/_F_080BCCB4.S"
F_080BCE78:
    .include "func/_F_080BCE78.S"
F_080BCF3C:
    .include "func/_F_080BCF3C.S"
F_080BD0E4:
    .include "func/_F_080BD0E4.S"
F_080BD19C:
    .include "func/_F_080BD19C.S"
F_080BD20C:
    .include "func/_F_080BD20C.S"
F_080BD358:
    .include "func/_F_080BD358.S"
F_080BD394:
    .include "func/_F_080BD394.S"
F_080BD478:
    .include "func/_F_080BD478.S"
    .include "func/dialogFormatSetup.S"
    .include "func/dialogUpdateAndCheckBusy.S"
    .include "func/dialogSetTextAlignment.S"
F_080BD608:
    .include "func/_F_080BD608.S"
    .include "func/dialogSetPortraitId.S"
    .include "func/parseDecimalDigits.S"
F_080BD690:
    .include "func/_F_080BD690.S"
F_080BD6C8:
    .include "func/_F_080BD6C8.S"
F_080BD700:
    .include "func/_F_080BD700.S"
F_080BD72C:
    .include "func/_F_080BD72C.S"
F_080BD89C:
    .include "func/_F_080BD89C.S"
    .include "func/justReturns3.S"
F_080BDA90:
    .include "func/_F_080BDA90.S"
F_080BDC30:
    .include "func/_F_080BDC30.S"
    .include "func/shopShowPacks.S"
F_080BDC9C:
    .include "func/_F_080BDC9C.S"
F_080BDD4C:
    .include "func/_F_080BDD4C.S"
F_080BDD80:
    .include "func/_F_080BDD80.S"
F_080BDE88:
    .include "func/_F_080BDE88.S"
F_080BE090:
    .include "func/_F_080BE090.S"
F_080BE144:
    .include "func/_F_080BE144.S"
F_080BE260:
    .include "func/_F_080BE260.S"
F_080BE2F4:
    .include "func/_F_080BE2F4.S"
F_080BE32C:
    .include "func/_F_080BE32C.S"
F_080BE3A8:
    .include "func/_F_080BE3A8.S"
F_080BE450:
    .include "func/_F_080BE450.S"
F_080BE55C:
    .include "func/_F_080BE55C.S"
F_080BE61C:
    .include "func/_F_080BE61C.S"
F_080BE644:
    .include "func/_F_080BE644.S"
F_080BE688:
    .include "func/_F_080BE688.S"
F_080BE6CC:
    .include "func/_F_080BE6CC.S"
F_080BE7F4:
    .include "func/_F_080BE7F4.S"
F_080BE848:
    .include "func/_F_080BE848.S"
F_080BE888:
    .include "func/_F_080BE888.S"
F_080BE89C:
    .include "func/_F_080BE89C.S"
F_080BE928:
    .include "func/_F_080BE928.S"
F_080BE954:
    .include "func/_F_080BE954.S"
F_080BE980:
    .include "func/_F_080BE980.S"
F_080BE9C0:
    .include "func/_F_080BE9C0.S"
F_080BEA00:
    .include "func/_F_080BEA00.S"
F_080BEAC8:
    .include "func/_F_080BEAC8.S"
F_080BEB54:
    .include "func/_F_080BEB54.S"
F_080BEBA0:
    .include "func/_F_080BEBA0.S"
F_080BEBF0:
    .include "func/_F_080BEBF0.S"
F_080BEC70:
    .include "func/_F_080BEC70.S"
F_080BF094:
    .include "func/_F_080BF094.S"
F_080BF0D4:
    .include "func/_F_080BF0D4.S"
F_080BF110:
    .include "func/_F_080BF110.S"
F_080BF3F8:
    .include "func/_F_080BF3F8.S"
F_080BF830:
    .include "func/_F_080BF830.S"
F_080BF8FC:
    .include "func/_F_080BF8FC.S"
F_080BFA24:
    .include "func/_F_080BFA24.S"
F_080BFB2C:
    .include "func/_F_080BFB2C.S"
F_080C018C:
    .include "func/_F_080C018C.S"
F_080C0284:
    .include "func/_F_080C0284.S"
F_080C03D4:
    .include "func/_F_080C03D4.S"
F_080C0504:
    .include "func/_F_080C0504.S"
F_080C05E0:
    .include "func/_F_080C05E0.S"
F_080C0698:
    .include "func/_F_080C0698.S"
F_080C07CC:
    .include "func/_F_080C07CC.S"
F_080C088C:
    .include "func/_F_080C088C.S"
F_080C08A4:
    .include "func/_F_080C08A4.S"
F_080C0974:
    .include "func/_F_080C0974.S"
F_080C09B0:
    .include "func/_F_080C09B0.S"
F_080C0A30:
    .include "func/_F_080C0A30.S"
F_080C0A54:
    .include "func/_F_080C0A54.S"
F_080C0AA4:
    .include "func/_F_080C0AA4.S"
F_080C0B00:
    .include "func/_F_080C0B00.S"
F_080C0B88:
    .include "func/_F_080C0B88.S"
F_080C0BF0:
    .include "func/_F_080C0BF0.S"
F_080C0CB4:
    .include "func/_F_080C0CB4.S"
F_080C0D10:
    .include "func/_F_080C0D10.S"
F_080C0FCC:
    .include "func/_F_080C0FCC.S"
F_080C10B0:
    .include "func/_F_080C10B0.S"
F_080C13CC:
    .include "func/_F_080C13CC.S"
F_080C140C:
    .include "func/_F_080C140C.S"
F_080C14DC:
    .include "func/_F_080C14DC.S"
F_080C1508:
    .include "func/_F_080C1508.S"
F_080C1654:
    .include "func/_F_080C1654.S"
F_080C16EC:
    .include "func/_F_080C16EC.S"
F_080C1734:
    .include "func/_F_080C1734.S"
F_080C1788:
    .include "func/_F_080C1788.S"
F_080C1860:
    .include "func/_F_080C1860.S"
F_080C195C:
    .include "func/_F_080C195C.S"
F_080C1A1C:
    .include "func/_F_080C1A1C.S"
F_080C1B98:
    .include "func/_F_080C1B98.S"
    .include "func/parseDecimalDigitsSimple.S"
    .include "func/simpleTextFormatProcessor.S"
F_080C1F54:
    .include "func/_F_080C1F54.S"
F_080C1F7C:
    .include "func/_F_080C1F7C.S"
F_080C201C:
    .include "func/_F_080C201C.S"
F_080C20DC:
    .include "func/_F_080C20DC.S"
F_080C2160:
    .include "func/_F_080C2160.S"
F_080C21A4:
    .include "func/_F_080C21A4.S"
F_080C21EC:
    .include "func/_F_080C21EC.S"
F_080C222C:
    .include "func/_F_080C222C.S"
F_080C22B8:
    .include "func/_F_080C22B8.S"
F_080C22F0:
    .include "func/_F_080C22F0.S"
F_080C23A0:
    .include "func/_F_080C23A0.S"
F_080C23E4:
    .include "func/_F_080C23E4.S"
F_080C2624:
    .include "func/_F_080C2624.S"
F_080C26B0:
    .include "func/_F_080C26B0.S"
F_080C27A8:
    .include "func/_F_080C27A8.S"
F_080C2804:
    .include "func/_F_080C2804.S"
F_080C28F0:
    .include "func/_F_080C28F0.S"
F_080C2940:
    .include "func/_F_080C2940.S"
F_080C29F4:
    .include "func/_F_080C29F4.S"
F_080C2BD0:
    .include "func/_F_080C2BD0.S"
F_080C2D40:
    .include "func/_F_080C2D40.S"
F_080C2E00:
    .include "func/_F_080C2E00.S"
F_080C2F38:
    .include "func/_F_080C2F38.S"
F_080C2F80:
    .include "func/_F_080C2F80.S"
F_080C3090:
    .include "func/_F_080C3090.S"
F_080C3140:
    .include "func/_F_080C3140.S"
F_080C3800:
    .include "func/_F_080C3800.S"
F_080C388C:
    .include "func/_F_080C388C.S"
F_080C38E4:
    .include "func/_F_080C38E4.S"
F_080C395C:
    .include "func/_F_080C395C.S"
F_080C3C2C:
    .include "func/_F_080C3C2C.S"
F_080C3CF4:
    .include "func/_F_080C3CF4.S"
F_080C3FFC:
    .include "func/_F_080C3FFC.S"
F_080C40B4:
    .include "func/_F_080C40B4.S"
F_080C40C8:
    .include "func/_F_080C40C8.S"
F_080C42B8:
    .include "func/_F_080C42B8.S"
F_080C43D0:
    .include "func/_F_080C43D0.S"
F_080C43F4:
    .include "func/_F_080C43F4.S"
F_080C4444:
    .include "func/_F_080C4444.S"
F_080C4454:
    .include "func/_F_080C4454.S"
F_080C4494:
    .include "func/_F_080C4494.S"
F_080C44D0:
    .include "func/_F_080C44D0.S"
F_080C4558:
    .include "func/_F_080C4558.S"
F_080C45E0:
    .include "func/_F_080C45E0.S"
F_080C46A4:
    .include "func/_F_080C46A4.S"
F_080C47B8:
    .include "func/_F_080C47B8.S"
F_080C4800:
    .include "func/_F_080C4800.S"
F_080C4838:
    .include "func/_F_080C4838.S"
F_080C4898:
    .include "func/_F_080C4898.S"
    .include "func/showPdaScreen.S"
F_080C4BA4:
    .include "func/_F_080C4BA4.S"
F_080C4BDC:
    .include "func/_F_080C4BDC.S"
F_080C4DE0:
    .include "func/_F_080C4DE0.S"
F_080C4E78:
    .include "func/_F_080C4E78.S"
F_080C50C8:
    .include "func/_F_080C50C8.S"
F_080C5108:
    .include "func/_F_080C5108.S"
F_080C51C4:
    .include "func/_F_080C51C4.S"
F_080C52D4:
    .include "func/_F_080C52D4.S"
F_080C5478:
    .include "func/_F_080C5478.S"
F_080C5518:
    .include "func/_F_080C5518.S"
F_080C564C:
    .include "func/_F_080C564C.S"
F_080C56EC:
    .include "func/_F_080C56EC.S"
F_080C57E4:
    .include "func/_F_080C57E4.S"
F_080C59F8:
    .include "func/_F_080C59F8.S"
F_080C5B34:
    .include "func/_F_080C5B34.S"
F_080C5C98:
    .include "func/_F_080C5C98.S"
F_080C5DB0:
    .include "func/_F_080C5DB0.S"
F_080C5EF8:
    .include "func/_F_080C5EF8.S"
F_080C62C8:
    .include "func/_F_080C62C8.S"
F_080C63C0:
    .include "func/_F_080C63C0.S"
F_080C6514:
    .include "func/_F_080C6514.S"
F_080C6530:
    .include "func/_F_080C6530.S"
F_080C6604:
    .include "func/_F_080C6604.S"
F_080C672C:
    .include "func/_F_080C672C.S"
F_080C6748:
    .include "func/_F_080C6748.S"
F_080C685C:
    .include "func/_F_080C685C.S"
F_080C68AC:
    .include "func/_F_080C68AC.S"
F_080C6950:
    .include "func/_F_080C6950.S"
F_080C6A18:
    .include "func/_F_080C6A18.S"
F_080C6B00:
    .include "func/_F_080C6B00.S"
F_080C6B94:
    .include "func/_F_080C6B94.S"
F_080C6BC0:
    .include "func/_F_080C6BC0.S"
F_080C6BD8:
    .include "func/_F_080C6BD8.S"
F_080C6CF0:
    .include "func/_F_080C6CF0.S"
F_080C6DE0:
    .include "func/_F_080C6DE0.S"
F_080C6EF8:
    .include "func/_F_080C6EF8.S"
F_080C7214:
    .include "func/_F_080C7214.S"
F_080C7298:
    .include "func/_F_080C7298.S"
F_080C7AA4:
    .include "func/_F_080C7AA4.S"
F_080C7F80:
    .include "func/_F_080C7F80.S"
F_080C7FD4:
    .include "func/_F_080C7FD4.S"
F_080C8014:
    .include "func/_F_080C8014.S"
F_080C84A0:
    .include "func/_F_080C84A0.S"
F_080C86CC:
    .include "func/_F_080C86CC.S"
F_080C86E0:
    .include "func/_F_080C86E0.S"
F_080C873C:
    .include "func/_F_080C873C.S"
F_080C87A0:
    .include "func/_F_080C87A0.S"
F_080C8804:
    .include "func/_F_080C8804.S"
F_080C8874:
    .include "func/_F_080C8874.S"
F_080C88DC:
    .include "func/_F_080C88DC.S"
F_080C8940:
    .include "func/_F_080C8940.S"
F_080C89AC:
    .include "func/_F_080C89AC.S"
F_080C8A08:
    .include "func/_F_080C8A08.S"
F_080C8A2C:
    .include "func/_F_080C8A2C.S"
F_080C8A68:
    .include "func/_F_080C8A68.S"
F_080C8AB4:
    .include "func/_F_080C8AB4.S"
F_080C8B08:
    .include "func/_F_080C8B08.S"
    .include "func/timedDuelPackChoiceSm.S"
F_080C8C7C:
    .include "func/_F_080C8C7C.S"
F_080C8D98:
    .include "func/_F_080C8D98.S"
F_080C8ED8:
    .include "func/_F_080C8ED8.S"
F_080C9034:
    .include "func/_F_080C9034.S"
    .include "func/timedDuelRulesPopupSm.S"
    .include "func/timedDuelSelectionSm.S"
F_080C93C8:
    .include "func/_F_080C93C8.S"
F_080C943C:
    .include "func/_F_080C943C.S"
F_080C9490:
    .include "func/_F_080C9490.S"
F_080C94DC:
    .include "func/_F_080C94DC.S"
F_080C956C:
    .include "func/_F_080C956C.S"
F_080C9590:
    .include "func/_F_080C9590.S"
F_080C95B4:
    .include "func/_F_080C95B4.S"
F_080C95EC:
    .include "func/_F_080C95EC.S"
F_080C9638:
    .include "func/_F_080C9638.S"
F_080C9668:
    .include "func/_F_080C9668.S"
F_080C96AC:
    .include "func/_F_080C96AC.S"
F_080C978C:
    .include "func/_F_080C978C.S"
F_080C9820:
    .include "func/_F_080C9820.S"
F_080C98CC:
    .include "func/_F_080C98CC.S"
F_080C99AC:
    .include "func/_F_080C99AC.S"
F_080C99FC:
    .include "func/_F_080C99FC.S"
F_080C9A50:
    .include "func/_F_080C9A50.S"
F_080C9AB4:
    .include "func/_F_080C9AB4.S"
F_080C9B28:
    .include "func/_F_080C9B28.S"
F_080C9B68:
    .include "func/_F_080C9B68.S"
F_080C9D34:
    .include "func/_F_080C9D34.S"
F_080C9DA4:
    .include "func/_F_080C9DA4.S"
F_080C9E24:
    .include "func/_F_080C9E24.S"
F_080C9FCC:
    .include "func/_F_080C9FCC.S"
F_080CA08C:
    .include "func/_F_080CA08C.S"
F_080CA210:
    .include "func/_F_080CA210.S"
F_080CA2F8:
    .include "func/_F_080CA2F8.S"
F_080CA50C:
    .include "func/_F_080CA50C.S"
F_080CA5B0:
    .include "func/_F_080CA5B0.S"
F_080CA71C:
    .include "func/_F_080CA71C.S"
F_080CAABC:
    .include "func/_F_080CAABC.S"
F_080CAAF0:
    .include "func/_F_080CAAF0.S"
F_080CADFC:
    .include "func/_F_080CADFC.S"
F_080CAE18:
    .include "func/_F_080CAE18.S"
F_080CAE2C:
    .include "func/_F_080CAE2C.S"
F_080CB1B8:
    .include "func/_F_080CB1B8.S"
F_080CB238:
    .include "func/_F_080CB238.S"
F_080CB2E8:
    .include "func/_F_080CB2E8.S"
F_080CB314:
    .include "func/_F_080CB314.S"
F_080CB360:
    .include "func/_F_080CB360.S"
F_080CB3EC:
    .include "func/_F_080CB3EC.S"
F_080CB430:
    .include "func/_F_080CB430.S"
F_080CB470:
    .include "func/_F_080CB470.S"
F_080CB494:
    .include "func/_F_080CB494.S"
F_080CB50C:
    .include "func/_F_080CB50C.S"
F_080CB56C:
    .include "func/_F_080CB56C.S"
F_080CB5D4:
    .include "func/_F_080CB5D4.S"
F_080CB5F4:
    .include "func/_F_080CB5F4.S"
F_080CB614:
    .include "func/_F_080CB614.S"
F_080CB6DC:
    .include "func/_F_080CB6DC.S"
F_080CB724:
    .include "func/_F_080CB724.S"
F_080CB76C:
    .include "func/_F_080CB76C.S"
F_080CB7B4:
    .include "func/_F_080CB7B4.S"
F_080CB800:
    .include "func/_F_080CB800.S"
F_080CB834:
    .include "func/_F_080CB834.S"
F_080CB888:
    .include "func/_F_080CB888.S"
F_080CB8D4:
    .include "func/_F_080CB8D4.S"
F_080CB8D8:
    .include "func/_F_080CB8D8.S"
F_080CB8DC:
    .include "func/_F_080CB8DC.S"
F_080CB8E0:
    .include "func/_F_080CB8E0.S"
F_080CB8E4:
    .include "func/_F_080CB8E4.S"
F_080CB8E8:
    .include "func/_F_080CB8E8.S"
F_080CB920:
    .include "func/_F_080CB920.S"
F_080CB924:
    .include "func/_F_080CB924.S"
F_080CB934:
    .include "func/_F_080CB934.S"
F_080CB938:
    .include "func/_F_080CB938.S"
F_080CBAEC:
    .include "func/_F_080CBAEC.S"
F_080CBC28:
    .include "func/_F_080CBC28.S"
F_080CBDA0:
    .include "func/_F_080CBDA0.S"
F_080CC144:
    .include "func/_F_080CC144.S"
F_080CC2AC:
    .include "func/_F_080CC2AC.S"
F_080CC2D8:
    .include "func/_F_080CC2D8.S"
F_080CC2F8:
    .include "func/_F_080CC2F8.S"
F_080CC324:
    .include "func/_F_080CC324.S"
F_080CC360:
    .include "func/_F_080CC360.S"
F_080CC45C:
    .include "func/_F_080CC45C.S"
F_080CCCEC:
    .include "func/_F_080CCCEC.S"
F_080CCD7C:
    .include "func/_F_080CCD7C.S"
F_080CCE44:
    .include "func/_F_080CCE44.S"
F_080CCEAC:
    .include "func/_F_080CCEAC.S"
F_080CCF34:
    .include "func/_F_080CCF34.S"
F_080CD23C:
    .include "func/_F_080CD23C.S"
F_080CD2A4:
    .include "func/_F_080CD2A4.S"
F_080CD470:
    .include "func/_F_080CD470.S"
F_080CD51C:
    .include "func/_F_080CD51C.S"
F_080CD5AC:
    .include "func/_F_080CD5AC.S"
F_080CD768:
    .include "func/_F_080CD768.S"
F_080CD7DC:
    .include "func/_F_080CD7DC.S"
F_080CD860:
    .include "func/_F_080CD860.S"
F_080CD88C:
    .include "func/_F_080CD88C.S"
F_080CD8B8:
    .include "func/_F_080CD8B8.S"
F_080CD8E4:
    .include "func/_F_080CD8E4.S"
F_080CD910:
    .include "func/_F_080CD910.S"
F_080CD93C:
    .include "func/_F_080CD93C.S"
F_080CD968:
    .include "func/_F_080CD968.S"
F_080CD994:
    .include "func/_F_080CD994.S"
F_080CD998:
    .include "func/_F_080CD998.S"
F_080CD99C:
    .include "func/_F_080CD99C.S"
F_080CD9A0:
    .include "func/_F_080CD9A0.S"
F_080CD9A4:
    .include "func/_F_080CD9A4.S"
F_080CD9A8:
    .include "func/_F_080CD9A8.S"
F_080CD9AC:
    .include "func/_F_080CD9AC.S"
F_080CD9B0:
    .include "func/_F_080CD9B0.S"
F_080CD9B4:
    .include "func/_F_080CD9B4.S"
F_080CD9B8:
    .include "func/_F_080CD9B8.S"
F_080CD9BC:
    .include "func/_F_080CD9BC.S"
F_080CD9C0:
    .include "func/_F_080CD9C0.S"
F_080CD9C4:
    .include "func/_F_080CD9C4.S"
F_080CD9C8:
    .include "func/_F_080CD9C8.S"
F_080CD9CC:
    .include "func/_F_080CD9CC.S"
F_080CD9D0:
    .include "func/_F_080CD9D0.S"
F_080CD9D4:
    .include "func/_F_080CD9D4.S"
F_080CD9D8:
    .include "func/_F_080CD9D8.S"
F_080CD9DC:
    .include "func/_F_080CD9DC.S"
F_080CD9E0:
    .include "func/_F_080CD9E0.S"
F_080CD9E4:
    .include "func/_F_080CD9E4.S"
F_080CD9E8:
    .include "func/_F_080CD9E8.S"
F_080CD9EC:
    .include "func/_F_080CD9EC.S"
F_080CD9F0:
    .include "func/_F_080CD9F0.S"
F_080CDB68:
    .include "func/_F_080CDB68.S"
F_080CE474:
    .include "func/_F_080CE474.S"
F_080CE5A8:
    .include "func/_F_080CE5A8.S"
F_080CE5AC:
    .include "func/_F_080CE5AC.S"
F_080CE5B0:
    .include "func/_F_080CE5B0.S"
F_080CE5F8:
    .include "func/_F_080CE5F8.S"
F_080CE650:
    .include "func/_F_080CE650.S"
F_080CE694:
    .include "func/_F_080CE694.S"
F_080CE708:
    .include "func/_F_080CE708.S"
F_080CE754:
    .include "func/_F_080CE754.S"
F_080CE7A0:
    .include "func/_F_080CE7A0.S"
F_080CE7DC:
    .include "func/_F_080CE7DC.S"
F_080CE838:
    .include "func/_F_080CE838.S"
F_080CF400:
    .include "func/_F_080CF400.S"
F_080CF460:
    .include "func/_F_080CF460.S"
F_080CF4C0:
    .include "func/_F_080CF4C0.S"
F_080CF4D8:
    .include "func/_F_080CF4D8.S"
F_080CF514:
    .include "func/_F_080CF514.S"
F_080CF57C:
    .include "func/_F_080CF57C.S"
F_080CF620:
    .include "func/_F_080CF620.S"
F_080CF698:
    .include "func/_F_080CF698.S"
F_080CF774:
    .include "func/_F_080CF774.S"
F_080CF798:
    .include "func/_F_080CF798.S"
F_080D16F0:
    .include "func/_F_080D16F0.S"
F_080D177C:
    .include "func/_F_080D177C.S"
F_080D1958:
    .include "func/_F_080D1958.S"
F_080D19D4:
    .include "func/_F_080D19D4.S"
    .include "func/renderCardPackLayoutType1.S"
F_080D1AD4:
    .include "func/_F_080D1AD4.S"
F_080D1B98:
    .include "func/_F_080D1B98.S"
F_080D1C48:
    .include "func/_F_080D1C48.S"
F_080D1D14:
    .include "func/_F_080D1D14.S"
F_080D1EDC:
    .include "func/_F_080D1EDC.S"
F_080D1EF0:
    .include "func/_F_080D1EF0.S"
F_080D1F54:
    .include "func/_F_080D1F54.S"
F_080D2514:
    .include "func/_F_080D2514.S"
F_080D2550:
    .include "func/_F_080D2550.S"
F_080D2574:
    .include "func/_F_080D2574.S"
F_080D2678:
    .include "func/_F_080D2678.S"
F_080D26B8:
    .include "func/_F_080D26B8.S"
F_080D2754:
    .include "func/_F_080D2754.S"
F_080D2864:
    .include "func/_F_080D2864.S"
F_080D2914:
    .include "func/_F_080D2914.S"
F_080D2964:
    .include "func/_F_080D2964.S"
F_080D2A2C:
    .include "func/_F_080D2A2C.S"
F_080D2AF0:
    .include "func/_F_080D2AF0.S"
F_080D2B94:
    .include "func/_F_080D2B94.S"
F_080D2BE8:
    .include "func/_F_080D2BE8.S"
F_080D2D44:
    .include "func/_F_080D2D44.S"
F_080D2E50:
    .include "func/_F_080D2E50.S"
F_080D3130:
    .include "func/_F_080D3130.S"
F_080D36AC:
    .include "func/_F_080D36AC.S"
F_080D3750:
    .include "func/_F_080D3750.S"
F_080D3850:
    .include "func/_F_080D3850.S"
F_080D39B4:
    .include "func/_F_080D39B4.S"
F_080D3AF4:
    .include "func/_F_080D3AF4.S"
F_080D3BBC:
    .include "func/_F_080D3BBC.S"
F_080D3C80:
    .include "func/_F_080D3C80.S"
F_080D3D58:
    .include "func/_F_080D3D58.S"
F_080D4038:
    .include "func/_F_080D4038.S"
F_080D40A8:
    .include "func/_F_080D40A8.S"
F_080D4374:
    .include "func/_F_080D4374.S"
F_080D4558:
    .include "func/_F_080D4558.S"
F_080D474C:
    .include "func/_F_080D474C.S"
F_080D4788:
    .include "func/_F_080D4788.S"
F_080D47C8:
    .include "func/_F_080D47C8.S"
F_080D48F8:
    .include "func/_F_080D48F8.S"
F_080D4984:
    .include "func/_F_080D4984.S"
F_080D4A48:
    .include "func/_F_080D4A48.S"
F_080D4C44:
    .include "func/_F_080D4C44.S"
F_080D4CC8:
    .include "func/_F_080D4CC8.S"
F_080D4D78:
    .include "func/_F_080D4D78.S"
    .include "func/renderCardPackTiles.S"
F_080D4F88:
    .include "func/_F_080D4F88.S"
F_080D5068:
    .include "func/_F_080D5068.S"
F_080D50C4:
    .include "func/_F_080D50C4.S"
F_080D5180:
    .include "func/_F_080D5180.S"
F_080D51D8:
    .include "func/_F_080D51D8.S"
F_080D53B8:
    .include "func/_F_080D53B8.S"
F_080D5458:
    .include "func/_F_080D5458.S"
F_080D55B8:
    .include "func/_F_080D55B8.S"
F_080D57A8:
    .include "func/_F_080D57A8.S"
F_080D57D8:
    .include "func/_F_080D57D8.S"
F_080D583C:
    .include "func/_F_080D583C.S"
F_080D589C:
    .include "func/_F_080D589C.S"
F_080D5940:
    .include "func/_F_080D5940.S"
F_080D5B0C:
    .include "func/_F_080D5B0C.S"
F_080D5B88:
    .include "func/_F_080D5B88.S"
F_080D5C3C:
    .include "func/_F_080D5C3C.S"
F_080D5DF8:
    .include "func/_F_080D5DF8.S"
F_080D5EE0:
    .include "func/_F_080D5EE0.S"
F_080D6010:
    .include "func/_F_080D6010.S"
F_080D6110:
    .include "func/_F_080D6110.S"
F_080D6174:
    .include "func/_F_080D6174.S"
F_080D61A0:
    .include "func/_F_080D61A0.S"
F_080D61D4:
    .include "func/_F_080D61D4.S"
F_080D62A0:
    .include "func/_F_080D62A0.S"
F_080D62F0:
    .include "func/_F_080D62F0.S"
F_080D633C:
    .include "func/_F_080D633C.S"
F_080D638C:
    .include "func/_F_080D638C.S"
F_080D6404:
    .include "func/_F_080D6404.S"
F_080D64DC:
    .include "func/_F_080D64DC.S"
F_080D650C:
    .include "func/_F_080D650C.S"
F_080D65DC:
    .include "func/_F_080D65DC.S"
F_080D6688:
    .include "func/_F_080D6688.S"
F_080D6708:
    .include "func/_F_080D6708.S"
F_080D677C:
    .include "func/_F_080D677C.S"
F_080D67C8:
    .include "func/_F_080D67C8.S"
F_080D688C:
    .include "func/_F_080D688C.S"
F_080D6A70:
    .include "func/_F_080D6A70.S"
F_080D6ACC:
    .include "func/_F_080D6ACC.S"
F_080D6B68:
    .include "func/_F_080D6B68.S"
F_080D6BA8:
    .include "func/_F_080D6BA8.S"
F_080D6BE4:
    .include "func/_F_080D6BE4.S"
F_080D6C5C:
    .include "func/_F_080D6C5C.S"
F_080D6C84:
    .include "func/_F_080D6C84.S"
F_080D6CC0:
    .include "func/_F_080D6CC0.S"
F_080D6DDC:
    .include "func/_F_080D6DDC.S"
F_080D6E3C:
    .include "func/_F_080D6E3C.S"
F_080D6EDC:
    .include "func/_F_080D6EDC.S"
F_080D7064:
    .include "func/_F_080D7064.S"
F_080D7104:
    .include "func/_F_080D7104.S"
F_080D7190:
    .include "func/_F_080D7190.S"
    .include "func/cardShopDialogueOptions.S"
F_080D7284:
    .include "func/_F_080D7284.S"
F_080D72D0:
    .include "func/_F_080D72D0.S"
F_080D7354:
    .include "func/_F_080D7354.S"
F_080D73A4:
    .include "func/_F_080D73A4.S"
F_080D7448:
    .include "func/_F_080D7448.S"
F_080D7584:
    .include "func/_F_080D7584.S"
F_080D7620:
    .include "func/_F_080D7620.S"
F_080D76A4:
    .include "func/_F_080D76A4.S"
F_080D77D0:
    .include "func/_F_080D77D0.S"
F_080D785C:
    .include "func/_F_080D785C.S"
    .include "func/renderCardPackLayoutType2.S"
F_080D7978:
    .include "func/_F_080D7978.S"
F_080D7AFC:
    .include "func/_F_080D7AFC.S"
F_080D7B5C:
    .include "func/_F_080D7B5C.S"
F_080D7BE8:
    .include "func/_F_080D7BE8.S"
F_080D7CBC:
    .include "func/_F_080D7CBC.S"
F_080D7DD0:
    .include "func/_F_080D7DD0.S"
F_080D7DF0:
    .include "func/_F_080D7DF0.S"
F_080D7E50:
    .include "func/_F_080D7E50.S"
F_080D8280:
    .include "func/_F_080D8280.S"
F_080D82A4:
    .include "func/_F_080D82A4.S"
F_080D834C:
    .include "func/_F_080D834C.S"
F_080D83C4:
    .include "func/_F_080D83C4.S"
F_080D843C:
    .include "func/_F_080D843C.S"
F_080D8484:
    .include "func/_F_080D8484.S"
F_080D84D0:
    .include "func/_F_080D84D0.S"
F_080D8570:
    .include "func/_F_080D8570.S"
F_080D85C4:
    .include "func/_F_080D85C4.S"
F_080D871C:
    .include "func/_F_080D871C.S"
F_080D87D8:
    .include "func/_F_080D87D8.S"
F_080D8898:
    .include "func/_F_080D8898.S"
F_080D893C:
    .include "func/_F_080D893C.S"
F_080D8F48:
    .include "func/_F_080D8F48.S"
F_080D9098:
    .include "func/_F_080D9098.S"
    .include "func/shopDialogueShow.S"
    .include "func/shopGreetings.S"
    .include "func/shopService.S"
F_080D92B4:
    .include "func/_F_080D92B4.S"
F_080D9398:
    .include "func/_F_080D9398.S"
F_080D941C:
    .include "func/_F_080D941C.S"
F_080D94D0:
    .include "func/_F_080D94D0.S"
F_080D9648:
    .include "func/_F_080D9648.S"
F_080D9794:
    .include "func/_F_080D9794.S"
F_080D981C:
    .include "func/_F_080D981C.S"
F_080D9874:
    .include "func/_F_080D9874.S"
F_080D98C8:
    .include "func/_F_080D98C8.S"
F_080D9908:
    .include "func/_F_080D9908.S"
F_080D9920:
    .include "func/_F_080D9920.S"
F_080D9938:
    .include "func/_F_080D9938.S"
F_080D9960:
    .include "func/_F_080D9960.S"
F_080D9980:
    .include "func/_F_080D9980.S"
F_080D99E0:
    .include "func/_F_080D99E0.S"
F_080D9B1C:
    .include "func/_F_080D9B1C.S"
F_080D9C14:
    .include "func/_F_080D9C14.S"
F_080D9D68:
    .include "func/_F_080D9D68.S"
F_080D9F60:
    .include "func/_F_080D9F60.S"
F_080DA3E4:
    .include "func/_F_080DA3E4.S"
F_080DA438:
    .include "func/_F_080DA438.S"
F_080DA51C:
    .include "func/_F_080DA51C.S"
F_080DA6AC:
    .include "func/_F_080DA6AC.S"
F_080DA768:
    .include "func/_F_080DA768.S"
F_080DA7AC:
    .include "func/_F_080DA7AC.S"
F_080DA820:
    .include "func/_F_080DA820.S"
F_080DA870:
    .include "func/_F_080DA870.S"
F_080DA8FC:
    .include "func/_F_080DA8FC.S"
F_080DAAF0:
    .include "func/_F_080DAAF0.S"
F_080DAD7C:
    .include "func/_F_080DAD7C.S"
F_080DAF24:
    .include "func/_F_080DAF24.S"
F_080DB0A4:
    .include "func/_F_080DB0A4.S"
F_080DB0F0:
    .include "func/_F_080DB0F0.S"
F_080DB18C:
    .include "func/_F_080DB18C.S"
F_080DB344:
    .include "func/_F_080DB344.S"
F_080DB3F8:
    .include "func/_F_080DB3F8.S"
F_080DB43C:
    .include "func/_F_080DB43C.S"
F_080DB4B0:
    .include "func/_F_080DB4B0.S"
F_080DB4EC:
    .include "func/_F_080DB4EC.S"
F_080DB540:
    .include "func/_F_080DB540.S"
F_080DB6C0:
    .include "func/_F_080DB6C0.S"
F_080DB748:
    .include "func/_F_080DB748.S"
F_080DB78C:
    .include "func/_F_080DB78C.S"
F_080DB820:
    .include "func/_F_080DB820.S"
F_080DB834:
    .include "func/_F_080DB834.S"
F_080DB9A4:
    .include "func/_F_080DB9A4.S"
F_080DB9BC:
    .include "func/_F_080DB9BC.S"
F_080DBB5C:
    .include "func/_F_080DBB5C.S"
F_080DBB6C:
    .include "func/_F_080DBB6C.S"
F_080DBB84:
    .include "func/_F_080DBB84.S"
F_080DBBC0:
    .include "func/_F_080DBBC0.S"
F_080DBC48:
    .include "func/_F_080DBC48.S"
F_080DBC70:
    .include "func/_F_080DBC70.S"
F_080DBD08:
    .include "func/_F_080DBD08.S"
F_080DBD58:
    .include "func/_F_080DBD58.S"
F_080DBDEC:
    .include "func/_F_080DBDEC.S"
F_080DBF90:
    .include "func/_F_080DBF90.S"
F_080DC120:
    .include "func/_F_080DC120.S"
F_080DC38C:
    .include "func/_F_080DC38C.S"
F_080DC3C4:
    .include "func/_F_080DC3C4.S"
F_080DC470:
    .include "func/_F_080DC470.S"
F_080DC4A4:
    .include "func/_F_080DC4A4.S"
F_080DC4EC:
    .include "func/_F_080DC4EC.S"
F_080DC548:
    .include "func/_F_080DC548.S"
F_080DC594:
    .include "func/_F_080DC594.S"
F_080DC664:
    .include "func/_F_080DC664.S"
F_080DC76C:
    .include "func/_F_080DC76C.S"
    .include "func/checkLeapYear.S"
    .include "func/getNumberOfDaysInMonth.S"
F_080DC880:
    .include "func/_F_080DC880.S"
F_080DC8FC:
    .include "func/_F_080DC8FC.S"
F_080DC914:
    .include "func/_F_080DC914.S"
F_080DC924:
    .include "func/_F_080DC924.S"
F_080DC944:
    .include "func/_F_080DC944.S"
F_080DC970:
    .include "func/_F_080DC970.S"
F_080DCA00:
    .include "func/_F_080DCA00.S"
F_080DCA50:
    .include "func/_F_080DCA50.S"
    .include "func/pdaFormatTime.S"
F_080DCD44:
    .include "func/_F_080DCD44.S"
F_080DCDC0:
    .include "func/_F_080DCDC0.S"
F_080DCE18:
    .include "func/_F_080DCE18.S"
F_080DCE58:
    .include "func/_F_080DCE58.S"
F_080DCED4:
    .include "func/_F_080DCED4.S"
F_080DD1CC:
    .include "func/_F_080DD1CC.S"
F_080DD328:
    .include "func/_F_080DD328.S"
F_080DD52C:
    .include "func/_F_080DD52C.S"
F_080DD55C:
    .include "func/_F_080DD55C.S"
F_080DD58C:
    .include "func/_F_080DD58C.S"
F_080DD610:
    .include "func/_F_080DD610.S"
F_080DD684:
    .include "func/_F_080DD684.S"
F_080DD6D0:
    .include "func/_F_080DD6D0.S"
F_080DD72C:
    .include "func/_F_080DD72C.S"
F_080DD78C:
    .include "func/_F_080DD78C.S"
F_080DD7C4:
    .include "func/_F_080DD7C4.S"
F_080DD830:
    .include "func/_F_080DD830.S"
F_080DD84C:
    .include "func/_F_080DD84C.S"
F_080DD860:
    .include "func/_F_080DD860.S"
F_080DD87C:
    .include "func/_F_080DD87C.S"
F_080DD8AC:
    .include "func/_F_080DD8AC.S"
F_080DD924:
    .include "func/_F_080DD924.S"
F_080DD954:
    .include "func/_F_080DD954.S"
F_080DD97C:
    .include "func/_F_080DD97C.S"
    .include "func/formatSpecialSummonDescription.S"
F_080DDA44:
    .include "func/_F_080DDA44.S"
F_080DDA84:
    .include "func/_F_080DDA84.S"
F_080DDBAC:
    .include "func/_F_080DDBAC.S"
F_080DDD10:
    .include "func/_F_080DDD10.S"
F_080DDD58:
    .include "func/_F_080DDD58.S"
F_080DDDA0:
    .include "func/_F_080DDDA0.S"
F_080DDEE0:
    .include "func/_F_080DDEE0.S"
F_080DDFF8:
    .include "func/_F_080DDFF8.S"
F_080DE098:
    .include "func/_F_080DE098.S"
F_080DE47C:
    .include "func/_F_080DE47C.S"
F_080DE640:
    .include "func/_F_080DE640.S"
F_080DE6B8:
    .include "func/_F_080DE6B8.S"
F_080DE6C8:
    .include "func/_F_080DE6C8.S"
F_080DE6D8:
    .include "func/_F_080DE6D8.S"
F_080DE72C:
    .include "func/_F_080DE72C.S"
F_080DE75C:
    .include "func/_F_080DE75C.S"
F_080DE8A8:
    .include "func/_F_080DE8A8.S"
F_080DE9F8:
    .include "func/_F_080DE9F8.S"
F_080DEA2C:
    .include "func/_F_080DEA2C.S"
F_080DEAA4:
    .include "func/_F_080DEAA4.S"
F_080DEBA4:
    .include "func/_F_080DEBA4.S"
F_080DEC9C:
    .include "func/_F_080DEC9C.S"
F_080DED44:
    .include "func/_F_080DED44.S"
F_080DEDE8:
    .include "func/_F_080DEDE8.S"
F_080DEE70:
    .include "func/_F_080DEE70.S"
F_080DEF70:
    .include "func/_F_080DEF70.S"
F_080DEFAC:
    .include "func/_F_080DEFAC.S"
F_080DF004:
    .include "func/_F_080DF004.S"
F_080DF06C:
    .include "func/_F_080DF06C.S"
F_080DF084:
    .include "func/_F_080DF084.S"
F_080DF0C4:
    .include "func/_F_080DF0C4.S"
F_080DF1A4:
    .include "func/_F_080DF1A4.S"
    .include "func/justReturns.S"
    .include "func/justReturns_080DF224.S"
    .include "func/justReturns_080DF228.S"
F_080DF32C:
    .include "func/_F_080DF32C.S"
F_080DF440:
    .include "func/_F_080DF440.S"
F_080DF5F0:
    .include "func/_F_080DF5F0.S"
F_080DF700:
    .include "func/_F_080DF700.S"
F_080DF814:
    .include "func/_F_080DF814.S"
F_080DF9C8:
    .include "func/_F_080DF9C8.S"
F_080DFB34:
    .include "func/_F_080DFB34.S"
F_080DFB58:
    .include "func/_F_080DFB58.S"
F_080DFCE0:
    .include "func/_F_080DFCE0.S"
F_080DFD34:
    .include "func/_F_080DFD34.S"
F_080DFD90:
    .include "func/_F_080DFD90.S"
F_080DFDC8:
    .include "func/_F_080DFDC8.S"
F_080DFF4C:
    .include "func/_F_080DFF4C.S"
F_080E00C4:
    .include "func/_F_080E00C4.S"
F_080E03A0:
    .include "func/_F_080E03A0.S"
F_080E03B8:
    .include "func/_F_080E03B8.S"
F_080E06F8:
    .include "func/_F_080E06F8.S"
F_080E086C:
    .include "func/_F_080E086C.S"
F_080E087C:
    .include "func/_F_080E087C.S"
F_080E088C:
    .include "func/_F_080E088C.S"
F_080E089C:
    .include "func/_F_080E089C.S"
F_080E08DC:
    .include "func/_F_080E08DC.S"
F_080E0918:
    .include "func/_F_080E0918.S"
F_080E0964:
    .include "func/_F_080E0964.S"
F_080E0A84:
    .include "func/_F_080E0A84.S"
F_080E0BAC:
    .include "func/_F_080E0BAC.S"
F_080E0CB8:
    .include "func/_F_080E0CB8.S"
F_080E0D54:
    .include "func/_F_080E0D54.S"
F_080E0DDC:
    .include "func/_F_080E0DDC.S"
F_080E0EA4:
    .include "func/_F_080E0EA4.S"
F_080E0FC8:
    .include "func/_F_080E0FC8.S"
F_080E10F4:
    .include "func/_F_080E10F4.S"
F_080E1218:
    .include "func/_F_080E1218.S"
F_080E1250:
    .include "func/_F_080E1250.S"
F_080E137C:
    .include "func/_F_080E137C.S"
F_080E1388:
    .include "func/_F_080E1388.S"
    .include "func/stringIsDifferent.S"
    .include "func/checkConsistencyYUGIOHGX.S"
F_080E1484:
    .include "func/_F_080E1484.S"
F_080E14A8:
    .include "func/_F_080E14A8.S"
F_080E14CC:
    .include "func/_F_080E14CC.S"
F_080E1574:
    .include "func/_F_080E1574.S"
F_080E15CC:
    .include "func/_F_080E15CC.S"
    .include "func/keyHandling.S"
F_080E1768:
    .include "func/_F_080E1768.S"
F_080E17AC:
    .include "func/_F_080E17AC.S"
    .include "func/cleanWRAMC1b2To1a3.S"
F_080E17E0:
    .include "func/_F_080E17E0.S"
F_080E1884:
    .include "func/_F_080E1884.S"
F_080E1934:
    .include "func/_F_080E1934.S"
F_080E1984:
    .include "func/_F_080E1984.S"
F_080E199C:
    .include "func/_F_080E199C.S"
F_080E19A0:
    .include "func/_F_080E19A0.S"
F_080E1A24:
    .include "func/_F_080E1A24.S"
F_080E1B9C:
    .include "func/_F_080E1B9C.S"
    .include "func/fastClearMemory.S"
    .include "func/callsFastClearMemory.S"
    .include "func/loadDataInWordChuncks.S"
F_080E1C9C:
    .include "func/_F_080E1C9C.S"
F_080E1CBC:
    .include "func/_F_080E1CBC.S"
F_080E1D84:
    .include "func/_F_080E1D84.S"
F_080E1E08:
    .include "func/_F_080E1E08.S"
F_080E1E20:
    .include "func/_F_080E1E20.S"
F_080E1E44:
    .include "func/_F_080E1E44.S"
    .include "func/stringConcatenateWithInt.S"
    .include "func/replaceStringInTemplate2.S"
F_080E1F40:
    .include "func/_F_080E1F40.S"
F_080E1F60:
    .include "func/_F_080E1F60.S"
F_080E1FF0:
    .include "func/_F_080E1FF0.S"
F_080E2048:
    .include "func/_F_080E2048.S"
    .include "func/replaceStringInTemplate.S"
    .include "func/replaceIntegerInTemplate.S"
    .include "func/stringLength.S"
F_080E22A0:
    .include "func/_F_080E22A0.S"
F_080E22C0:
    .include "func/_F_080E22C0.S"
F_080E22D4:
    .include "func/_F_080E22D4.S"
F_080E22EC:
    .include "func/_F_080E22EC.S"
F_080E2304:
    .include "func/_F_080E2304.S"
F_080E231C:
    .include "func/_F_080E231C.S"
F_080E2350:
    .include "func/_F_080E2350.S"
F_080E2378:
    .include "func/_F_080E2378.S"
F_080E23E4:
    .include "func/_F_080E23E4.S"
F_080E2458:
    .include "func/_F_080E2458.S"
F_080E24D4:
    .include "func/_F_080E24D4.S"
F_080E254C:
    .include "func/_F_080E254C.S"
F_080E2584:
    .include "func/_F_080E2584.S"
F_080E25BC:
    .include "func/_F_080E25BC.S"
F_080E2634:
    .include "func/_F_080E2634.S"
F_080E26A4:
    .include "func/_F_080E26A4.S"
F_080E271C:
    .include "func/_F_080E271C.S"
    .include "func/bgResetHorizontalOffsets.S"
    .include "func/bgResetVerticalOffsets.S"
    .include "func/bgResetOffsets.S"
F_080E27CC:
    .include "func/_F_080E27CC.S"
F_080E282C:
    .include "func/_F_080E282C.S"
F_080E2908:
    .include "func/_F_080E2908.S"
F_080E29AC:
    .include "func/_F_080E29AC.S"
F_080E2A50:
    .include "func/_F_080E2A50.S"
F_080E2ADC:
    .include "func/_F_080E2ADC.S"
F_080E2AFC:
    .include "func/_F_080E2AFC.S"
F_080E2B1C:
    .include "func/_F_080E2B1C.S"
F_080E2B98:
    .include "func/_F_080E2B98.S"
F_080E2BF4:
    .include "func/_F_080E2BF4.S"
F_080E2C28:
    .include "func/_F_080E2C28.S"
F_080E2CD8:
    .include "func/_F_080E2CD8.S"
F_080E2CFC:
    .include "func/_F_080E2CFC.S"
F_080E2D24:
    .include "func/_F_080E2D24.S"
F_080E2D98:
    .include "func/_F_080E2D98.S"
F_080E2DCC:
    .include "func/_F_080E2DCC.S"
F_080E2DF4:
    .include "func/_F_080E2DF4.S"
F_080E2E6C:
    .include "func/_F_080E2E6C.S"
F_080E2EE8:
    .include "func/_F_080E2EE8.S"
F_080E30D8:
    .include "func/_F_080E30D8.S"
F_080E3164:
    .include "func/_F_080E3164.S"
F_080E3200:
    .include "func/_F_080E3200.S"
F_080E328C:
    .include "func/_F_080E328C.S"
F_080E347C:
    .include "func/_F_080E347C.S"
F_080E3500:
    .include "func/_F_080E3500.S"
F_080E3574:
    .include "func/_F_080E3574.S"
F_080E3764:
    .include "func/_F_080E3764.S"
F_080E3954:
    .include "func/_F_080E3954.S"
F_080E3B50:
    .include "func/_F_080E3B50.S"
F_080E3B94:
    .include "func/_F_080E3B94.S"
F_080E3D74:
    .include "func/_F_080E3D74.S"
F_080E3DA8:
    .include "func/_F_080E3DA8.S"
F_080E3DF0:
    .include "func/_F_080E3DF0.S"
F_080E3E40:
    .include "func/_F_080E3E40.S"
F_080E3E60:
    .include "func/_F_080E3E60.S"
F_080E3E78:
    .include "func/_F_080E3E78.S"
F_080E3ED8:
    .include "func/_F_080E3ED8.S"
F_080E3F6C:
    .include "func/_F_080E3F6C.S"
F_080E401C:
    .include "func/_F_080E401C.S"
F_080E4060:
    .include "func/_F_080E4060.S"
F_080E4218:
    .include "func/_F_080E4218.S"
F_080E43D0:
    .include "func/_F_080E43D0.S"
F_080E45A8:
    .include "func/_F_080E45A8.S"
F_080E45CC:
    .include "func/_F_080E45CC.S"
F_080E45F4:
    .include "func/_F_080E45F4.S"
F_080E4618:
    .include "func/_F_080E4618.S"
F_080E4684:
    .include "func/_F_080E4684.S"
F_080E46C0:
    .include "func/_F_080E46C0.S"
F_080E4784:
    .include "func/_F_080E4784.S"
F_080E487C:
    .include "func/_F_080E487C.S"
F_080E4C20:
    .include "func/_F_080E4C20.S"
F_080E527C:
    .include "func/_F_080E527C.S"
F_080E5740:
    .include "func/_F_080E5740.S"
    .include "func/incrementDP.S"
    .include "func/decrementDP.S"
    .include "func/setDP.S"

    .include "func/getCardCollectionCount.S"
F_080E5820:
    .include "func/_F_080E5820.S"
F_080E58B8:
    .include "func/_F_080E58B8.S"
F_080E592C:
    .include "func/_F_080E592C.S"
F_080E5974:
    .include "func/_F_080E5974.S"
F_080E5A30:
    .include "func/_F_080E5A30.S"
F_080E5A74:
    .include "func/_F_080E5A74.S"
F_080E5AD4:
    .include "func/_F_080E5AD4.S"
F_080E5B3C:
    .include "func/_F_080E5B3C.S"
F_080E5BA4:
    .include "func/_F_080E5BA4.S"
F_080E5C78:
    .include "func/_F_080E5C78.S"
F_080E5D4C:
    .include "func/_F_080E5D4C.S"
F_080E5EDC:
    .include "func/_F_080E5EDC.S"
F_080E6074:
    .include "func/_F_080E6074.S"
    .include "func/getDuelStatByType.S"
F_080E6328:
    .include "func/_F_080E6328.S"
F_080E635C:
    .include "func/_F_080E635C.S"
F_080E63BC:
    .include "func/_F_080E63BC.S"
F_080E64BC:
    .include "func/_F_080E64BC.S"
F_080E6564:
    .include "func/_F_080E6564.S"
F_080E65F0:
    .include "func/_F_080E65F0.S"
F_080E6670:
    .include "func/_F_080E6670.S"
F_080E67A4:
    .include "func/_F_080E67A4.S"
F_080E6A4C:
    .include "func/_F_080E6A4C.S"
F_080E6A78:
    .include "func/_F_080E6A78.S"
F_080E6AA8:
    .include "func/_F_080E6AA8.S"
    .include "func/getFlag.S"
F_080E6AF4:
    .include "func/_F_080E6AF4.S"
F_080E6B1C:
    .include "func/_F_080E6B1C.S"
    .include "func/getWrittenExamHighScore.S"
F_080E6B7C:
    .include "func/_F_080E6B7C.S"
F_080E6BEC:
    .include "func/_F_080E6BEC.S"
    .include "func/getTimedDuelClearCount.S"
F_080E6C4C:
    .include "func/_F_080E6C4C.S"
F_080E6CAC:
    .include "func/_F_080E6CAC.S"
F_080E6CF8:
    .include "func/_F_080E6CF8.S"
F_080E6D88:
    .include "func/_F_080E6D88.S"
F_080E6DAC:
    .include "func/_F_080E6DAC.S"
F_080E6DC8:
    .include "func/_F_080E6DC8.S"
F_080E6DD2:
    .include "func/_F_080E6DD2.S"
F_080E6DE0:
    .include "func/_F_080E6DE0.S"
F_080E6DF4:
    .include "func/_F_080E6DF4.S"
F_080E6E10:
    .include "func/_F_080E6E10.S"
F_080E6E1C:
    .include "func/_F_080E6E1C.S"
F_080E6E26:
    .include "func/_F_080E6E26.S"
F_080E6E38:
    .include "func/_F_080E6E38.S"
F_080E6E70:
    .include "func/_F_080E6E70.S"
F_080E6EA8:
    .include "func/_F_080E6EA8.S"
    .include "func/checkConsistencyWRAMB.S"

F_080E6EF8:
    .include "func/_F_080E6EF8.S"
F_080E6F18:
    .include "func/_F_080E6F18.S"
F_080E6F38:
    .include "func/_F_080E6F38.S"
F_080E6F5C:
    .include "func/_F_080E6F5C.S"
F_080E7048:
    .include "func/_F_080E7048.S"
F_080E70B8:
    .include "func/_F_080E70B8.S"
F_080E7104:
    .include "func/_F_080E7104.S"
F_080E7124:
    .include "func/_F_080E7124.S"
F_080E71D4:
    .include "func/_F_080E71D4.S"
F_080E745C:
    .include "func/_F_080E745C.S"
F_080E74E8:
    .include "func/_F_080E74E8.S"
F_080E7514:
    .include "func/_F_080E7514.S"
F_080E75A8:
    .include "func/_F_080E75A8.S"
F_080E75E0:
    .include "func/_F_080E75E0.S"
F_080E7640:
    .include "func/_F_080E7640.S"
F_080E769C:
    .include "func/_F_080E769C.S"
F_080E76E8:
    .include "func/_F_080E76E8.S"
F_080E77D8:
    .include "func/_F_080E77D8.S"
F_080E795C:
    .include "func/_F_080E795C.S"
F_080E7998:
    .include "func/_F_080E7998.S"
F_080E79C0:
    .include "func/_F_080E79C0.S"
F_080E7A70:
    .include "func/_F_080E7A70.S"
F_080E81D0:
    .include "func/_F_080E81D0.S"
F_080E8334:
    .include "func/_F_080E8334.S"
F_080E8360:
    .include "func/_F_080E8360.S"
    .include "func/justReturns_080E83F4.S"
F_080E83F8:
    .include "func/_F_080E83F8.S"
F_080E83FC:
    .include "func/_F_080E83FC.S"
    .include "func/adds4RegistersInStackAndReturns.S"
F_080E8404:
    .include "func/_F_080E8404.S"
F_080E8408:
    .include "func/_F_080E8408.S"
    .include "func/justReturnsToo.S"
    .include "func/debugPrint.S"
    .include "func/movR01BxLr.S"
    .include "func/movR01BxLr_080E8418.S"
F_080E841C:
    .include "func/_F_080E841C.S"
F_080E843C:
    .include "func/_F_080E843C.S"
F_080E845C:
    .include "func/_F_080E845C.S"
F_080E84C0:
    .include "func/_F_080E84C0.S"
F_080E87B0:
    .include "func/_F_080E87B0.S"
F_080E88F8:
    .include "func/_F_080E88F8.S"
F_080E8A30:
    .include "func/_F_080E8A30.S"
F_080E8B30:
    .include "func/_F_080E8B30.S"
F_080E8BC8:
    .include "func/_F_080E8BC8.S"
F_080E8C30:
    .include "func/_F_080E8C30.S"
F_080E8C40:
    .include "func/_F_080E8C40.S"
F_080E8C44:
    .include "func/_F_080E8C44.S"
F_080E8C70:
    .include "func/_F_080E8C70.S"
F_080E8D10:
    .include "func/_F_080E8D10.S"
F_080E8DEC:
    .include "func/_F_080E8DEC.S"
F_080E8E2C:
    .include "func/_F_080E8E2C.S"
F_080E8FD4:
    .include "func/_F_080E8FD4.S"
F_080E920C:
    .include "func/_F_080E920C.S"
F_080E9230:
    .include "func/_F_080E9230.S"
F_080E92D4:
    .include "func/_F_080E92D4.S"
F_080E9370:
    .include "func/_F_080E9370.S"
F_080E938C:
    .include "func/_F_080E938C.S"
F_080E93D8:
    .include "func/_F_080E93D8.S"
F_080E9438:
    .include "func/_F_080E9438.S"
F_080E945C:
    .include "func/_F_080E945C.S"
F_080E94AC:
    .include "func/_F_080E94AC.S"
F_080E94E8:
    .include "func/_F_080E94E8.S"
F_080E95A4:
    .include "func/_F_080E95A4.S"
F_080E95CC:
    .include "func/_F_080E95CC.S"
F_080E9654:
    .include "func/_F_080E9654.S"
F_080E967C:
    .include "func/_F_080E967C.S"
F_080E96D4:
    .include "func/_F_080E96D4.S"
F_080E96FC:
    .include "func/_F_080E96FC.S"
F_080E971C:
    .include "func/_F_080E971C.S"
F_080E9738:
    .include "func/_F_080E9738.S"
F_080E9768:
    .include "func/_F_080E9768.S"
F_080E97B4:
    .include "func/_F_080E97B4.S"
F_080E99C0:
    .include "func/_F_080E99C0.S"
F_080E9B30:
    .include "func/_F_080E9B30.S"
F_080E9D84:
    .include "func/_F_080E9D84.S"
F_080EA084:
    .include "func/_F_080EA084.S"
F_080EA36C:
    .include "func/_F_080EA36C.S"
F_080EA41C:
    .include "func/_F_080EA41C.S"
F_080EA444:
    .include "func/_F_080EA444.S"
F_080EA480:
    .include "func/_F_080EA480.S"
F_080EA4D4:
    .include "func/_F_080EA4D4.S"
F_080EA540:
    .include "func/_F_080EA540.S"
F_080EA5A4:
    .include "func/_F_080EA5A4.S"
F_080EA614:
    .include "func/_F_080EA614.S"
F_080EA678:
    .include "func/_F_080EA678.S"
F_080EA6E4:
    .include "func/_F_080EA6E4.S"
F_080EA740:
    .include "func/_F_080EA740.S"
F_080EA7B8:
    .include "func/_F_080EA7B8.S"
F_080EA7DC:
    .include "func/_F_080EA7DC.S"
F_080EA814:
    .include "func/_F_080EA814.S"
F_080EA854:
    .include "func/_F_080EA854.S"
F_080EA8BC:
    .include "func/_F_080EA8BC.S"
F_080EA92C:
    .include "func/_F_080EA92C.S"
F_080EA9E0:
    .include "func/_F_080EA9E0.S"
F_080EAAF0:
    .include "func/_F_080EAAF0.S"
F_080EAB5C:
    .include "func/_F_080EAB5C.S"
F_080EAB8C:
    .include "func/_F_080EAB8C.S"
F_080EABD0:
    .include "func/_F_080EABD0.S"
F_080EACBC:
    .include "func/_F_080EACBC.S"
F_080EAD10:
    .include "func/_F_080EAD10.S"
F_080EAF8C:
    .include "func/_F_080EAF8C.S"
F_080EAFB0:
    .include "func/_F_080EAFB0.S"
F_080EB064:
    .include "func/_F_080EB064.S"
F_080EB120:
    .include "func/_F_080EB120.S"
F_080EB160:
    .include "func/_F_080EB160.S"
F_080EB380:
    .include "func/_F_080EB380.S"
F_080EB39C:
    .include "func/_F_080EB39C.S"
F_080EB4F8:
    .include "func/_F_080EB4F8.S"
F_080EB55C:
    .include "func/_F_080EB55C.S"
    .include "func/justReturns_080EB580.S"
F_080EB584:
    .include "func/_F_080EB584.S"
F_080EB698:
    .include "func/_F_080EB698.S"
F_080EB7C4:
    .include "func/_F_080EB7C4.S"
F_080EBB70:
    .include "func/_F_080EBB70.S"
F_080EBD78:
    .include "func/_F_080EBD78.S"
F_080EBDC4:
    .include "func/_F_080EBDC4.S"
F_080EBE9C:
    .include "func/_F_080EBE9C.S"
F_080EBFB0:
    .include "func/_F_080EBFB0.S"
F_080EBFF8:
    .include "func/_F_080EBFF8.S"
F_080EC098:
    .include "func/_F_080EC098.S"
F_080EC104:
    .include "func/_F_080EC104.S"
F_080EC1B4:
    .include "func/_F_080EC1B4.S"
F_080EC2D4:
    .include "func/_F_080EC2D4.S"
F_080EC398:
    .include "func/_F_080EC398.S"
F_080EC3F4:
    .include "func/_F_080EC3F4.S"
F_080EC48C:
    .include "func/_F_080EC48C.S"
F_080EC780:
    .include "func/_F_080EC780.S"
F_080EC850:
    .include "func/_F_080EC850.S"
F_080EC8E0:
    .include "func/_F_080EC8E0.S"
F_080EC910:
    .include "func/_F_080EC910.S"
F_080ECA4C:
    .include "func/_F_080ECA4C.S"
F_080ECAEC:
    .include "func/_F_080ECAEC.S"
F_080ECB8C:
    .include "func/_F_080ECB8C.S"
F_080ECBB8:
    .include "func/_F_080ECBB8.S"
F_080ECBEC:
    .include "func/_F_080ECBEC.S"
F_080ECC20:
    .include "func/_F_080ECC20.S"
F_080ECC54:
    .include "func/_F_080ECC54.S"
F_080ECCDC:
    .include "func/_F_080ECCDC.S"
F_080ECD6C:
    .include "func/_F_080ECD6C.S"
F_080ECE7C:
    .include "func/_F_080ECE7C.S"
F_080ECEE8:
    .include "func/_F_080ECEE8.S"
F_080ECFA0:
    .include "func/_F_080ECFA0.S"
F_080ED030:
    .include "func/_F_080ED030.S"
F_080ED064:
    .include "func/_F_080ED064.S"
F_080ED0EC:
    .include "func/_F_080ED0EC.S"
F_080ED120:
    .include "func/_F_080ED120.S"
F_080ED188:
    .include "func/_F_080ED188.S"
F_080ED20C:
    .include "func/_F_080ED20C.S"
F_080ED244:
    .include "func/_F_080ED244.S"
F_080ED298:
    .include "func/_F_080ED298.S"
F_080ED2DC:
    .include "func/_F_080ED2DC.S"
F_080ED358:
    .include "func/_F_080ED358.S"
F_080ED3A0:
    .include "func/_F_080ED3A0.S"
F_080ED3BC:
    .include "func/_F_080ED3BC.S"
F_080ED3C0:
    .include "func/_F_080ED3C0.S"
F_080ED3CC:
    .include "func/_F_080ED3CC.S"
F_080ED460:
    .include "func/_F_080ED460.S"
F_080ED570:
    .include "func/_F_080ED570.S"
F_080ED5F4:
    .include "func/_F_080ED5F4.S"
F_080ED61C:
    .include "func/_F_080ED61C.S"
F_080ED890:
    .include "func/_F_080ED890.S"
F_080EE254:
    .include "func/_F_080EE254.S"
F_080EE534:
    .include "func/_F_080EE534.S"
F_080EE7D4:
    .include "func/_F_080EE7D4.S"
F_080EE978:
    .include "func/_F_080EE978.S"
F_080EEA64:
    .include "func/_F_080EEA64.S"
F_080EEB54:
    .include "func/_F_080EEB54.S"
F_080EEC40:
    .include "func/_F_080EEC40.S"
F_080EED00:
    .include "func/_F_080EED00.S"
F_080EEDC4:
    .include "func/_F_080EEDC4.S"
    .include "func/soundLoadWaveData.S"
F_080EEEB4:
    .include "func/_F_080EEEB4.S"
F_080EEF60:
    .include "func/_F_080EEF60.S"
F_080EEFC0:
    .include "func/_F_080EEFC0.S"
F_080EF024:
    .include "func/_F_080EF024.S"
F_080EF164:
    .include "func/_F_080EF164.S"
F_080EF234:
    .include "func/_F_080EF234.S"
F_080EF248:
    .include "func/_F_080EF248.S"
F_080EF25C:
    .include "func/_F_080EF25C.S"
F_080EF2FC:
    .include "func/_F_080EF2FC.S"
F_080EFA64:
    .include "func/_F_080EFA64.S"
F_080F0884:
    .include "func/_F_080F0884.S"
F_080F08E8:
    .include "func/_F_080F08E8.S"
F_080F091C:
    .include "func/_F_080F091C.S"
F_080F0BEC:
    .include "func/_F_080F0BEC.S"
F_080F0D5C:
    .include "func/_F_080F0D5C.S"
F_080F0DA0:
    .include "func/_F_080F0DA0.S"
F_080F0DAC:
    .include "func/_F_080F0DAC.S"
F_080F0DF4:
    .include "func/_F_080F0DF4.S"
F_080F0E28:
    .include "func/_F_080F0E28.S"
F_080F0E4C:
    .include "func/_F_080F0E4C.S"
F_080F0E64:
    .include "func/_F_080F0E64.S"
F_080F0E90:
    .include "func/_F_080F0E90.S"
F_080F0EE8:
    .include "func/_F_080F0EE8.S"
F_080F0F04:
    .include "func/_F_080F0F04.S"
F_080F0F38:
    .include "func/_F_080F0F38.S"
F_080F0F6C:
    .include "func/_F_080F0F6C.S"
F_080F0F94:
    .include "func/_F_080F0F94.S"
F_080F1040:
    .include "func/_F_080F1040.S"
F_080F1058:
    .include "func/_F_080F1058.S"
F_080F108E:
    .include "func/_F_080F108E.S"
F_080F10E4:
    .include "func/_F_080F10E4.S"
F_080F1104:
    .include "func/_F_080F1104.S"
F_080F1130:
    .include "func/_F_080F1130.S"
F_080F115C:
    .include "func/_F_080F115C.S"
F_080F11B4:
    .include "func/_F_080F11B4.S"
F_080F11D4:
    .include "func/_F_080F11D4.S"
F_080F1200:
    .include "func/_F_080F1200.S"
F_080F1248:
    .include "func/_F_080F1248.S"
F_080F125C:
    .include "func/_F_080F125C.S"
F_080F1270:
    .include "func/_F_080F1270.S"
F_080F12A4:
    .include "func/_F_080F12A4.S"
F_080F12C0:
    .include "func/_F_080F12C0.S"
F_080F12F8:
    .include "func/_F_080F12F8.S"
F_080F1338:
    .include "func/_F_080F1338.S"
F_080F1368:
    .include "func/_F_080F1368.S"
F_080F13E8:
    .include "func/_F_080F13E8.S"
F_080F1454:
    .include "func/_F_080F1454.S"
F_080F1498:
    .include "func/_F_080F1498.S"
    .include "func/soundNoteInit.S"
F_080F15CC:
    .include "func/_F_080F15CC.S"
F_080F15E4:
    .include "func/_F_080F15E4.S"
F_080F1604:
    .include "func/_F_080F1604.S"
F_080F1630:
    .include "func/_F_080F1630.S"
F_080F163C:
    .include "func/_F_080F163C.S"
F_080F166C:
    .include "func/_F_080F166C.S"
F_080F176C:
    .include "func/_F_080F176C.S"
F_080F1820:
    .include "func/_F_080F1820.S"
F_080F18C4:
    .include "func/_F_080F18C4.S"
F_080F18F4:
    .include "func/_F_080F18F4.S"
F_080F1934:
    .include "func/_F_080F1934.S"
F_080F1990:
    .include "func/_F_080F1990.S"
F_080F19D4:
    .include "func/_F_080F19D4.S"
F_080F19F0:
    .include "func/_F_080F19F0.S"
F_080F1A48:
    .include "func/_F_080F1A48.S"
F_080F1A88:
    .include "func/_F_080F1A88.S"
F_080F1B00:
    .include "func/_F_080F1B00.S"
F_080F1B5C:
    .include "func/_F_080F1B5C.S"
F_080F1B80:
    .include "func/_F_080F1B80.S"
F_080F1BAC:
    .include "func/_F_080F1BAC.S"
F_080F1BD4:
    .include "func/_F_080F1BD4.S"
F_080F1C14:
    .include "func/_F_080F1C14.S"
F_080F1C70:
    .include "func/_F_080F1C70.S"
F_080F1CC4:
    .include "func/_F_080F1CC4.S"
F_080F1CD4:
    .include "func/_F_080F1CD4.S"
F_080F1CF0:
    .include "func/_F_080F1CF0.S"
F_080F1D08:
    .include "func/_F_080F1D08.S"
F_080F1D20:
    .include "func/_F_080F1D20.S"
F_080F1D38:
    .include "func/_F_080F1D38.S"
    .include "func/biosChecksum.S"
F_080F21FC:
    .include "func/_F_080F21FC.S"
    .include "func/biosDiv.S"
    .include "func/biosMod.S"
    .include "func/biosChecksumUnsigned.S"
    .include "func/biosRamReset.S"
    .include "func/biosSqrt.S"
F_080F223C:
    .include "func/_F_080F223C.S"
F_080F2260:
    .include "func/_F_080F2260.S"
F_080F22C4:
    .include "func/_F_080F22C4.S"
F_080F2334:
    .include "func/_F_080F2334.S"
F_080F2398:
    .include "func/_F_080F2398.S"
    .include "func/callFunctionBxR0.S"
    .include "func/callFunctionBxR1.S"
    .include "func/callFunctionBxR2.S"
    .include "func/callFunctionBxR3.S"
    .include "func/callFunctionBxR4.S"
    .include "func/callFunctionBxR5.S"
    .include "func/callFunctionBxR6.S"
    .include "func/callFunctionBxR7.S"
    .include "func/callFunctionBxR8.S"
    .include "func/callFunctionBxR9.S"
    .include "func/callFunctionBxR10.S"
    .include "func/callFunctionBxR11.S"
    .include "func/callFunctionBxR12.S"
    .include "func/callFunctionBxSp.S"
    .include "func/callFunctionBxLr.S"
F_080F240C:
    .include "func/_F_080F240C.S"
    .include "func/movPcLr.S"
F_080F24A4:
    .include "func/_F_080F24A4.S"
F_080F2574:
    .include "func/_F_080F2574.S"
    .include "func/fastModulo.S"
F_080F26AC:
    .include "func/_F_080F26AC.S"
    .include "sfx_direct.S"   @ 0xF2710; generated by tools/format_sfx_direct.py from src/data/sfx_direct.json
    .include "sound_direct.S"      @ auto-generated by tools/format_sound.py from src/audio/direct WAVs
    .include "music.S"   @ songs (0x191970); generated by tools/format_music.py from the song MIDI files
    .balign 16
    .include "sound_archive.S"     @ auto-generated by tools/format_sound.py (labeled raw blocks; see gxda/sound.py)
    .include "sound_tables.S"   @ 0x5E66C0; generated by tools/format_sound_tables.py
skip_arrows_ptrs:
    .word ui_system_skip_arrows, ui_system_skip_arrows_pal
    .include "ui/system/skip_arrows_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/system/skip_arrows_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "boot_screens.S"   @ 0x5EF6F8; generated by tools/boot_screens.py from src/png/boot
    .include "dialog_sprites.S"   @ generated by tools/format_dialog_sprites.py
    .include "card_ordinals.S"      @ auto-generated by tools/format_cards.py from src/data/card.json
    .balign 4
    .include "card_password_keys.S" @ auto-generated by tools/format_cards.py from src/data/card.json
card_palettes:
    .include "card_palettes.S"      @ auto-generated by tools/format_cards.py; bins derived from src/png/cards PNGs
card_bitmaps:
    .include "card_bitmaps.S"       @ (see tools/export_card_art.py)
    .include "card_stats.S"         @ auto-generated by tools/format_cards.py from src/data/card.json
    .include "card_names.S"         @ auto-generated by tools/format_cards.py from src/data/card.json
    .include "card_descriptions.S"  @ auto-generated by tools/format_cards.py from src/data/card.json
    .include "card_sort_rank.S"       @ auto-generated by tools/format_cards.py from src/data/card.json
    .include "card_names_jp.S"        @ auto-generated by tools/format_cards.py from src/data/card.json
card_thumb_palettes:
    .include "card_thumb_palettes.S"  @ auto-generated by tools/format_cards.py; bins from src/png/card_thumbs PNGs
card_thumb_bitmaps:
    .include "card_thumb_bitmaps.S"
    .include "tokens_jp.S"   @ unused JP token names/records; generated by tools/format_tokens.py
    .include "tokens.S"         @ 0x10A0490; generated by tools/format_tokens.py from src/data/tokens.json
    .include "token_thumbs.S"   @ 0x10B51C8; generated by tools/format_tokens.py
    .include "ui/card_info/monster_card_frame.S"   @ 0x10B8D48
    .include "ui/card_info/spell_trap_card_frame.S"   @ 0x10BA260
    .include "card_frame_palettes.S"   @ 0x10BB778; generated by tools/scene_palette_steps.py from the card frame scenes
    .include "ui/card_info/frame_small_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/card_info/frame_small_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "icon_set_attribute_small.S"   @ generated by tools/format_icon_sets.py from src/data/icon_sets.jsonc
    .include "icon_set_attribute_large.S"   @ generated by tools/format_icon_sets.py from src/data/icon_sets.jsonc

.include "types_icons.S"       @ generated by tools/format_types.py from the type CSVs
    .include "icon_set_spell_trap.S"   @ 0x10BD7B8; generated by tools/format_icon_sets.py from src/data/icon_sets.jsonc
    .include "ui/duel/subtype_marks_palettes_1.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/subtype_marks_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/subtype_marks_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "stat_font.S"   @ 0x10BDC58; generated by tools/font_1bpp.py from src/png/font/stat8.png
blue_box_set:   @ {tiles, palette}
    .word ui_duel_blue_box, ui_duel_blue_box_pal
    .include "ui/duel/blue_box_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/blue_box_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "duel_fields.S"   @ 0x10BDE20; generated by tools/duel_fields.py from src/png/duel_fields
    .include "duel_field_maps.S"   @ 0x1104C7C; generated by tools/duel_fields.py
box_map_unused:   @ 30x4 screen map (box frame of tiles 1-6, palette bank 8); nothing references it
    .hword 0x8000, 0x8000, 0x8000, 0x8001, 0x8002, 0x8401, 0x8806, 0x8002, 0x8002, 0x8003, 0x8002, 0x8002, 0x8002, 0x8003, 0x8002, 0x8002, 0x8002, 0x8002, 0x8403, 0x8002, 0x8002, 0x8002, 0x8403, 0x8002, 0x8002, 0x8C06, 0x8001, 0x8002, 0x8401, 0x8000
    .hword 0x8000, 0x8000, 0x8000, 0x8004, 0x8000, 0x8404, 0x8004, 0x8000, 0x8000, 0x8005, 0x8000, 0x8000, 0x8000, 0x8005, 0x8000, 0x8000, 0x8000, 0x8000, 0x8405, 0x8000, 0x8000, 0x8000, 0x8405, 0x8000, 0x8000, 0x8404, 0x8004, 0x8000, 0x8404, 0x8000
    .hword 0x8000, 0x8000, 0x8000, 0x8004, 0x8000, 0x8404, 0x8004, 0x8000, 0x8000, 0x8005, 0x8000, 0x8000, 0x8000, 0x8005, 0x8000, 0x8000, 0x8000, 0x8000, 0x8405, 0x8000, 0x8000, 0x8000, 0x8405, 0x8000, 0x8000, 0x8404, 0x8004, 0x8000, 0x8404, 0x8000
    .hword 0x8000, 0x8000, 0x8000, 0x8801, 0x8802, 0x8C01, 0x8801, 0x8802, 0x8802, 0x8803, 0x8802, 0x8802, 0x8802, 0x8803, 0x8802, 0x8802, 0x8802, 0x8802, 0x8C03, 0x8802, 0x8802, 0x8802, 0x8C03, 0x8802, 0x8802, 0x8C01, 0x8801, 0x8802, 0x8C01, 0x8000
    .include "ui/duel/number_glyphs_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/unused/tile_1106348_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "bg/bg_duel_hud_map_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
room_frame_tiles_table:
    .word ui_room_frames_default
    .word ui_room_frames_duel_arena
    .word ui_room_frames_test_room
    .word ui_room_frames_offices
    .word ui_room_frames_gym_shop
    .word ui_room_frames_obelisk_dorm
    .word ui_room_frames_ra_dorm
    .word ui_room_frames_slifer_dorm
    .word ui_room_frames_ocean
    .word ui_room_frames_volcano
    .word ui_room_frames_harbor
    .word ui_room_frames_outdoors
    .include "ui/room_frames/default_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/room_frames/duel_arena_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/room_frames/test_room_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/room_frames/offices_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/room_frames/gym_shop_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/room_frames/obelisk_dorm_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/room_frames/ra_dorm_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/room_frames/slifer_dorm_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/room_frames/ocean_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/room_frames/volcano_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/room_frames/harbor_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/room_frames/outdoors_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
room_frame_palette_table:
    .word ui_room_frames_default_pal_main
    .word ui_room_frames_duel_arena_pal
    .word ui_room_frames_test_room_pal
    .word ui_room_frames_offices_pal
    .word ui_room_frames_gym_shop_pal
    .word ui_room_frames_obelisk_dorm_pal
    .word ui_room_frames_ra_dorm_pal
    .word ui_room_frames_slifer_dorm_pal
    .word ui_room_frames_ocean_pal
    .word ui_room_frames_volcano_pal
    .word ui_room_frames_harbor_pal
    .word ui_room_frames_outdoors_pal
    .include "ui/room_frames/default_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/room_frames/duel_arena_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/room_frames/test_room_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/room_frames/offices_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/room_frames/gym_shop_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/room_frames/obelisk_dorm_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/room_frames/ra_dorm_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/room_frames/slifer_dorm_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/room_frames/ocean_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/room_frames/volcano_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/room_frames/harbor_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/room_frames/outdoors_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "bg/bg_duel_hud_map_1.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "ui/duel/number_glyphs_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/cursor_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/counters_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/timer_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/small_digits_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/small_icons_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/lp_bar_a_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/bar_tile_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/lp_bar_b_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/slash_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/counter_boxes_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/arrow_parts_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/lp_digits_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/command_icons_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/cursor_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/zone_parts_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/dice_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/dice_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/dice_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/coin_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/coin_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/coin_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "fx/special_win_a_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "fx/special_win_b_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "fx/special_win_a_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "fx/sparkle_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "fx/sparkle_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/phases_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
duel_text_phases_tiles:   @ by language: JP, EN
    .word ui_duel_text_phases_jp, ui_duel_text_phases
    .include "ui/duel_text/phases_jp_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/phases_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
duel_text_phases_layouts:   @ by language: JP, EN
    .word ui_duel_text_phases_jp_layout, ui_duel_text_phases_layout
    .include "ui/duel_text/phases_jp_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/phases_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/win_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/win_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/lose_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/lose_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/lose_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/draw_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/draw_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/draw_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/duel_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/duel_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/duel_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
result_banner_palettes:   @ by result (_F_0808DAA0)
    .word fx_result_failed_pal_0, fx_result_succeeded_pal_0
    .include "fx/result/failed_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "fx/result/succeeded_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
result_banner_images:   @ by result, then {JP, EN}
    .word .L_result_failed, .L_result_succeeded
.L_result_failed:
    .word fx_result_failed, fx_result_failed + 0x1000
.L_result_succeeded:
    .word fx_result_succeeded, fx_result_succeeded + 0x1000
    .include "fx/result/failed_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "fx/result/succeeded_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/surrender_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
duel_text_surrender_tiles:   @ by language: JP, EN
    .word ui_duel_text_surrender_jp, ui_duel_text_surrender
    .include "ui/duel_text/surrender_jp_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/surrender_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
duel_text_surrender_layouts:   @ by language: JP, EN
    .word ui_duel_text_surrender_jp_layout, ui_duel_text_surrender_layout
    .include "ui/duel_text/surrender_jp_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/surrender_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/time_is_up_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
duel_text_time_is_up_tiles:   @ by language: JP, EN
    .word ui_duel_text_time_is_up_jp, ui_duel_text_time_is_up
    .include "ui/duel_text/time_is_up_jp_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/time_is_up_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
duel_text_time_is_up_layouts:   @ by language: JP, EN
    .word ui_duel_text_time_is_up_jp_layout, ui_duel_text_time_is_up_layout
    .include "ui/duel_text/time_is_up_jp_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/time_is_up_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/direct_attack_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/direct_attack_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/direct_attack_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/direct_attack_2_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/direct_attack_2_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/chain_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/chain_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/chain_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/just_a_moment_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
duel_text_just_a_moment_tiles:   @ by language: JP, EN
    .word ui_duel_text_just_a_moment_jp, ui_duel_text_just_a_moment
    .include "ui/duel_text/just_a_moment_jp_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/just_a_moment_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
duel_text_just_a_moment_layouts:   @ by language: JP, EN
    .word ui_duel_text_just_a_moment_jp_layout, ui_duel_text_just_a_moment_layout
    .include "ui/duel_text/just_a_moment_jp_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/just_a_moment_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/round_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/round_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_text/round_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "bg/bg_menu_a.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_menu_a_pal_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_menu_a_pal_1.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_menu_a_map_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_menu_a_map_1.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "ui/duel/checkbox_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel/checkbox_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "bg/bg_menu_b_pal_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_menu_b.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_menu_b_map_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_menu_b_map_1.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_menu_b_map_2.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "ui/scroll_arrows_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/scroll_arrows_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "bg/bg_menu_c.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_menu_c_pal_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_menu_c_map_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_menu_c_map_1.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "fx/burst_ring_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "fx/burst_ring_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "fx/shatter_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "fx/shatter_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "bg/bg_menu_d.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_menu_d_pal_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_menu_d_map_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "cutins.S"   @ generated by tools/format_cutins.py
    .include "fx/cutin_backdrop_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "fx/cutin_backdrop_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "fx/exodia/sprites.S"   @ tile image (tools/tile_images.py), file 0x118EB78
    .include "fx/exodia/head.S"   @ 0x1196D38 8bpp
    .include "fx/exodia/blast.S"   @ 0x11A4144 8bpp
    .include "fx/exodia/hand.S"   @ 0x11A8A0C 8bpp
    .include "fx/exodia/charge.S"   @ 0x11AE700 8bpp
    .include "fx/exodia/attack_1.S"   @ tile image (tools/tile_images.py), file 0x11BD5A8
    .include "fx/exodia/attack_2.S"   @ tile image (tools/tile_images.py), file 0x11C8EA8
    .include "fx/explosion.S"   @ 0x11D47A8
    .include "sprites/destiny_board.S"   @ 0x11D71C0
    .include "destiny_board_palette_steps.S"   @ 0x11D79B4; generated by tools/scene_palette_steps.py from src/png/sprites/destiny_board_steps_*.png
    .include "sprites/destiny_board_letters_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "sprites/destiny_board_letters_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "sprites/destiny_board_effects_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "sprites/destiny_board_letters_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "sprites/destiny_board_effects_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "fx/fire_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "fx/fire_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "fx/fire_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "bg/bg_final_countdown.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_final_countdown_map_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_final_countdown_map_1.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_final_countdown_map_2.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_final_countdown_pal_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_final_countdown_palettes.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "fx/spiral_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "fx/spiral_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "fx/wipe_mask_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "fx/wipe_mask_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "fx/spiral_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "duelist_art.S"       @ auto-generated by tools/format_duelists.py; bins derived from src/png/duelists PNGs
card_pile_backgrounds:
    .include "scenes/card_list_background_table.S"
    .include "scenes/card_list_background.S"   @ generated from src/data/scene_tables.jsonc
    .balign 4
    .include "ui/card_list/count_gems_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/card_list/count_gems_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/card_list/check_icon_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/card_list/check_icon_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
palettes_unused_126FD70:   @ 15 palettes, nothing references them
    .rept 60
    .hword 0x0842, 0xCE73, 0xCA52, 0x0000
    .endr
    .include "ui/card_list/frame_parts_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/card_list/frame_parts_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/card_list/filters.S"   @ 0x1270070
    .include "ui/card_list/big_digits_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/card_list/big_digits_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/card_info/frame_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/card_info/frame_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/card_info/digits_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/deck/buttons/sort_order_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/deck/buttons/sort_order_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/card_info/lr_buttons_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/deck/command_arrows_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_field/zones_a_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "sprites/field/card_back_a_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "sprites/field/card_slot_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "sprites/field/hands_a_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "sprites/field_cards/a.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_field/zones_b_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "sprites/field/card_back_b_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "sprites/field/marker_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "sprites/field/card_dark_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "sprites/field/card_light_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "sprites/field/hands_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "sprites/field/shadow_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "sprites/field_cards/b.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/duel_field/zones_c_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "sprites/field/card_back_c_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "sprites/field/card_icon_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "sprites/field/hands_c_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "sprites/field_cards/c.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .balign 16
    .include "location_backgrounds.S"   @ 0x12A45D0; generated by tools/format_location_backgrounds.py
message_window_set:   @ {tiles, palette, map, 0} (_F_0809C9A8)
    .word bg_message_window, bg_message_window_pal_0, bg_message_window_map_0, 0
    .include "bg/bg_message_window.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_message_window_map_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_message_window_pal_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
location_banner_set:   @ {tiles, palette, map, 0} (F_0809CD50)
    .word bg_location_banner, bg_location_banner_pal_0, bg_location_banner_map_0, 0
    .include "bg/bg_location_banner.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_location_banner_map_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_location_banner_pal_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
clock_day_icons:   @ by the day counter mod 7 (_F_0809CBF4)
    .word ui_clock_sun, ui_clock_mon, ui_clock_tue, ui_clock_wed, ui_clock_thu, ui_clock_fri, ui_clock_sat
clock_period_icons:   @ by period (_F_0809CC60)
    .word ui_clock_morning, ui_clock_afternoon, ui_clock_night, 0
    .balign 16
    .include "ui/clock/sun.S"   @ generated by tools/tile_images.py from src/data/tile_images.jsonc
    .include "ui/clock/mon.S"   @ generated by tools/tile_images.py from src/data/tile_images.jsonc
    .include "ui/clock/tue.S"   @ generated by tools/tile_images.py from src/data/tile_images.jsonc
    .include "ui/clock/wed.S"   @ generated by tools/tile_images.py from src/data/tile_images.jsonc
    .include "ui/clock/thu.S"   @ generated by tools/tile_images.py from src/data/tile_images.jsonc
    .include "ui/clock/fri.S"   @ generated by tools/tile_images.py from src/data/tile_images.jsonc
    .include "ui/clock/sat.S"   @ generated by tools/tile_images.py from src/data/tile_images.jsonc
    .include "ui/clock/morning.S"   @ generated by tools/tile_images.py from src/data/tile_images.jsonc
    .include "ui/clock/afternoon.S"   @ generated by tools/tile_images.py from src/data/tile_images.jsonc
    .include "ui/clock/night.S"   @ generated by tools/tile_images.py from src/data/tile_images.jsonc
    .include "events.S"   @ event scripts (0x13EB200); generated by tools/format_events.py from src/data/events
    .balign 16
    .include "npc_schedules.S"   @ 0x13F6020; generated by tools/format_npc_schedules.py
    .balign 16

    .include "text_pool.S"   @ text pool (0x13F6DF0); generated by tools/format_text_pool.py
    .balign 16
    .include "text_offsets.S"   @ 0x14280B0; generated by tools/format_text_pool.py
    .include "duel_ids.S"   @ 0x142C75C; generated by tools/format_duel_ids.py from src/data/duel_ids.json
    .include "exam_ui.S"   @ 0x142CA90; generated by tools/exam_ui.py from src/png/exam_ui
    .include "exam_questions.S"   @ 0x1430BE0; generated by tools/format_exam.py
    .include "data/text/exam.S"

    .include "data/text/system_string.S"
    .hword 0x0024   @ unreferenced
    .include "pack_art.S"             @ auto-generated by tools/format_shop.py; bins derived from src/png/packs PNGs (see tools/export_card_packs.py)
    .include "pack_art_small.S"   @ 0x14C34D4; generated by tools/format_shop.py; bins from src/png/packs/small

    .include "shop_strings.S"         @ auto-generated by tools/format_shop.py from src/data/shop.json
L_0814EEF58:
    .include "ui/pda/ui_1.S"   @ 0x14EEF58
    .include "ui/pda/ui_2.S"   @ 0x14F02B8
    .include "ui/pda/ui_3.S"   @ 0x14F1E5C
    .include "ui/pda/dp_digits_palettes_1.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/dp_digits_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/dp_digits_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/hex_tiles_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/hex_tiles_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/menu_icons_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/menu_icons_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
palettes_unused_14F4664:   @ 12 all-white palettes, nothing references them
    .rept 12 * 16
    .hword 0x7FFF
    .endr
    .include "ui/pda/icon_2_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/icon_2_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/vs_icons_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/vs_icons_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/hexagon_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/hexagon_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/record_labels_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/record_labels_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/record_digits_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/record_digits_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/call_dialog_element.S"   @ 0x14F53C4
    .include "ui/bg_tiles/grass_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/bg_tiles/grass_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/duelist_icons.S"   @ tile image (tools/tile_images.py), file 0x14F5A78
    .include "ui/pda/progress_bar_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/progress_bar_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/mail_icon_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/mail_icon_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/duelist_icons_gray.S"   @ tile image (tools/tile_images.py), file 0x15045B8
    .include "ui/pda/schedule_panels_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/schedule_panels_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/unknown_01.S"   @ 0x150A0D8
    .include "ui/calendar/grid_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/calendar/grid_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/calendar/days_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/calendar/days_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/calendar/icons_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/calendar/icons_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/unused/tiles_150E5E4_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/call_dialog_element_2.S"   @ 0x150E884
    .include "ui/pda/green_panel_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/green_panel_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/red_arrows_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/red_arrows_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "bg/bg_gray_panels.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_gray_panels_pal_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_gray_panels_palettes.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_gray_panels_map_1.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_gray_panels_map_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "ui/cursor_arrows_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/cursor_arrows_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/cursor_arrows_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "bg/bg_pda.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_pda_pal_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_pda_pal_1.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_pda_pal_2.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_pda_pal_3.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_pda_maps.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_pda_map_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_pda_map_1.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_pda_map_2.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "ui/card_info/lr_buttons_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
tile_grid_unused:   @ 15 x 16 u16: 0x40 * (row + 1) + 2 * col; nothing references it
    .set tile_grid_row, 1
    .rept 15
    .set tile_grid_col, 0
    .rept 16
    .hword 0x40 * tile_grid_row + 2 * tile_grid_col
    .set tile_grid_col, tile_grid_col + 1
    .endr
    .set tile_grid_row, tile_grid_row + 1
    .endr
    .include "ui/pda/deck_menu_icons_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/deck/status_icons_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/deck/status_icons_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/deck_menu_buttons_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pda/deck_menu_buttons_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/deck/warning_box_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/deck/warning_box_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/backgrounds/duel_puzzle.S"   @ 0x15179A0
    .include "ui/backgrounds/tutorial.S"   @ 0x1518C18
    .include "ui/puzzle/unknown_02.S"   @ 0x1519C30
    .include "ui/puzzle/numbers_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/puzzle/numbers_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
puzzle_plate_tiles:   @ by color (_F_080C9820)
    .word ui_puzzle_plate_0, ui_puzzle_plate_1, ui_puzzle_plate_2, ui_puzzle_plate_3, ui_puzzle_plate_4
    .include "ui/puzzle/plate_0.S"   @ tile image (tools/tile_images.py), file 0x151A114
    .include "ui/puzzle/plate_1.S"   @ tile image (tools/tile_images.py), file 0x151AB94
    .include "ui/puzzle/plate_2.S"   @ tile image (tools/tile_images.py), file 0x151B614
    .include "ui/puzzle/plate_3.S"   @ tile image (tools/tile_images.py), file 0x151C094
    .include "ui/puzzle/plate_4.S"   @ tile image (tools/tile_images.py), file 0x151CB14
puzzle_plate_palettes:
    .word ui_puzzle_plate_0_pal, ui_puzzle_plate_1_pal, ui_puzzle_plate_2_pal, ui_puzzle_plate_3_pal, ui_puzzle_plate_4_pal
    .include "ui/puzzle/plate_0_palette.S"   @ generated by tools/tile_images.py
    .include "ui/puzzle/plate_1_palette.S"   @ generated by tools/tile_images.py
    .include "ui/puzzle/plate_2_palette.S"   @ generated by tools/tile_images.py
    .include "ui/puzzle/plate_3_palette.S"   @ generated by tools/tile_images.py
    .include "ui/puzzle/plate_4_palette.S"   @ generated by tools/tile_images.py
    .include "ui/puzzle/puzzle_bars_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/puzzle/puzzle_bars_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/puzzle/puzzle_bars_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/puzzle/puzzle_digits_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/puzzle/puzzle_digits_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/puzzle/puzzle_digits_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "bg/bg_puzzle.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_puzzle_pal_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_puzzle_map_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_puzzle_map_1.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_puzzle_map_2.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_puzzle_map_3.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_puzzle_map_4.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "ui/puzzle/selector_arrows_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/puzzle/selector_arrows_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/puzzle/selector_arrows_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "shopkeepers/dorothy.S"   @ generated by tools/format_shopkeepers.py (src/data/shop.json)
    .balign 16
    .include "shopkeepers/sadie.S"   @ generated by tools/format_shopkeepers.py (src/data/shop.json)
    .balign 16
    .include "ui/text_background.S"   @ 0x15289D0
    .include "ui/bg_tiles/yellow_grid_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/ui_elements_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/password/ui_password_digits_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pack/ui_pack_digits_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pack/ui_pack_digits_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pack/ui_pack_icons_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pack/ui_pack_icons_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pack/buttons_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pack/buttons_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .fill 0x1E0, 1, 0xFF   @ unreferenced filler
    .include "bg/bg_card_spread_map_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_card_spread.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_card_spread_pal_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "ui/pack/opening_briefcase.S"   @ 0x152D158
    .include "ui/pack/opening_controls.S"   @ 0x152E470
    .include "ui/pack/opening_bits_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pack/card_backs_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pack/card_backs_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "fx/transition_patterns_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "fx/transition_patterns_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "fx/transition_patterns_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "bg/bg_deck_map_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_deck.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_deck_pal_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_deck_pal_1.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "ui/deck/slot_blink_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/deck/slot_blink_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pack/complete_new_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/pack/complete_new_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "bg/bg_gradient.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_gradient_pal_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_gradient_map_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "ui/password/entry_screen.S"   @ 0x153779C
    .include "ui/password/ui_password_digits_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/password/ui_password_digits_palettes_1.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/password/swirl_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/unused/tiles_1539C14_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/password/swirl_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "sprites/winged_kuriboh_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "sprites/winged_kuriboh_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
color_ramp_153DD54:   @ 16 BGR555 colors (a pink ramp, color 0 = 0x7C1F); nothing references it
    .hword 0x7C1F, 0x001F, 0x5ADF, 0x5ADF, 0x5EFF, 0x5EFF, 0x631F, 0x673F
    .hword 0x673F, 0x6B5F, 0x6B5F, 0x6F7F, 0x739F, 0x739F, 0x77BF, 0x7BDF
    .include "sprites/winged_kuriboh_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/title/konami_logo.S"   @ 0x153E050
    .include "ui/ending/congratulations.S"   @ 0x153EB0C
    .include "ui/ending/king_of_games_title.S"   @ 0x153F954
    .include "card_rotation/back.S"   @ 0x1540648
    .include "card_rotation/hero_signal.S"   @ 0x154BB8C; loaded directly by code for a specific use, not part of the random card-rotation table at 0x17F3A18
    .include "card_rotation/winged_kuriboh.S"   @ 0x1559330; loaded directly by code for a specific use, not part of the random card-rotation table at 0x17F3A18
    .include "scenes/card_rotation.S"   @ generated from src/data/scene_tables.jsonc
    .include "bg/bg_title_scenery.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_title_logo_jp.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_title_logo_en.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_title_castle.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_title_scenery_map_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_title_logo_jp_map_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_title_logo_en_map_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_title_logo_jp_map_1.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_title_logo_en_map_1.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_title_castle_map_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_title_logo_jp_pal_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_title_logo_en_pal_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_title_scenery_palettes.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "ui/title/backdrop_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/title/menu_buttons_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/title/backdrop_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/title/menu_buttons_layout.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/title/backdrop_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "bg/bg_title_logo_trial_map_0.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "bg/bg_title_logo_trial.S"   @ generated by tools/bg_screens.py from src/data/bg_screens.jsonc
    .include "island_map.S"   @ 0x173E920; generated by tools/island_map.py from src/png/island_map
    .include "location_thumbs.S"   @ auto-generated by tools/format_locations.py; bins derived from src/png/locations PNGs
island_map_sprites_a:   @ {tiles, palette} (_F_080EC1B4)
    .word ui_island_map_location_marker, ui_island_map_location_marker_pal
    .include "ui/island_map/location_marker_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/island_map/location_marker_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
island_map_sprites_b:   @ {tiles, palette} (_F_080EBDC4)
    .word ui_island_map_arrows, ui_island_map_arrows_pal
    .include "ui/island_map/arrows_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/island_map/arrows_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
island_map_sprites_c:   @ 4 tile blocks, palette (_F_080EC48C)
    .word ui_island_map_panel_blue, ui_island_map_panel_red, ui_island_map_bar_blue, ui_island_map_bar_red, ui_island_map_panel_blue_pal
    .include "ui/island_map/panel_blue_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/island_map/panel_red_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/island_map/bar_blue_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/island_map/bar_red_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/island_map/panel_blue_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
island_map_sprites_d:   @ 4 tile blocks, 4 palettes (_F_080EB7C4)
    .word ui_island_map_ring, ui_island_map_ring_plus, ui_island_map_arrow_left, ui_island_map_arrow_up
    .word ui_island_map_ring_pal_0, ui_island_map_ring_pal_1, ui_island_map_ring_pal_2, ui_island_map_ring_pal_2
    .include "ui/island_map/ring_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/island_map/ring_plus_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/island_map/arrow_left_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/island_map/arrow_up_tiles.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc
    .include "ui/island_map/ring_palettes.S"   @ generated by tools/format_ui_gfx.py from src/data/ui_gfx.jsonc

str_licensed_by_nintendo:
    .asciz "LICENSED BY NINTENDO"
L_0817D5F3A:
    .hword 0x0000
    .word 0x00000000
table_17D5F40:   @ _F_08004334; meaning not traced
    .word 0x40000000, 0xFFFF4040, 0x00408000, 0xFFFF4080, 0x80808040, 0x40C00080, 0xFFFFFFFF, 0x00C080C0
quote_none:   @ a zero byte the duel-quote table uses as its empty string
    .word 0x00000000
table_17D5F64:   @ replaceMonsterOrSpellInTemplate; meaning not traced
    .word 0x00003640
table_17D5F68:   @ replaceMonsterOrSpellInTemplate; meaning not traced
    .word 0x00003740
table_17D5F6C:   @ replaceMonsterOrSpellInTemplate; meaning not traced
    .word 0x00003540
table_17D5F70:   @ replaceMonsterOrSpellInTemplate; meaning not traced
    .word 0x00003240
table_17D5F74:   @ _F_08009EE8, _F_08009F5C, _F_08009FA8, _F_08009FE4, _F_0800A10C; meaning not traced
    .word 0x00000002, 0x00000001, 0x00000003, 0x00000001, 0x00000004, 0x00000001, 0x00000005, 0x00000001
    .word 0x00000006, 0x00000001, 0x00000002, 0x00000000, 0x00000003, 0x00000000, 0x00000004, 0x00000000
    .word 0x00000005, 0x00000000, 0x00000006, 0x00000000, 0x00000001, 0x00000001, 0x00000001, 0x00000000
    .word 0x00000007, 0x00000000, 0x00000007, 0x00000001, 0x00000008, 0x00000001, 0x00000006, 0x00000002
    .word 0x00000005, 0x00000002, 0x00000004, 0x00000002, 0x00000003, 0x00000002, 0x00000002, 0x00000002
    .word 0x00000006, 0x00000003, 0x00000005, 0x00000003, 0x00000004, 0x00000003, 0x00000003, 0x00000003
    .word 0x00000002, 0x00000003, 0x00000007, 0x00000002, 0x00000007, 0x00000003, 0x00000001, 0x00000003
    .word 0x00000001, 0x00000002, 0x00000000, 0x00000002
table_17D6064:   @ _F_08009D78; meaning not traced
    .word 0xFFFFFFFF, 0xFFFFFFFF, 0x0000000B, 0x00000000, 0x00000005, 0x00000000, 0x00000006, 0x00000000
    .word 0x00000007, 0x00000000, 0x00000008, 0x00000000, 0x00000009, 0x00000000, 0x0000000C, 0x00000000
    .word 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0x0000000A, 0x00000000, 0x00000000, 0x00000000
    .word 0x00000001, 0x00000000, 0x00000002, 0x00000000, 0x00000003, 0x00000000, 0x00000004, 0x00000000
    .word 0x0000000D, 0x00000000, 0x0000000E, 0x00000000, 0x0000000E, 0xFFFFFFFF, 0x0000000D, 0x00000001
    .word 0x00000004, 0x00000001, 0x00000003, 0x00000001, 0x00000002, 0x00000001, 0x00000001, 0x00000001
    .word 0x00000000, 0x00000001, 0x0000000A, 0x00000001, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF
    .word 0x0000000C, 0x00000001, 0x00000009, 0x00000001, 0x00000008, 0x00000001, 0x00000007, 0x00000001
    .word 0x00000006, 0x00000001, 0x00000005, 0x00000001, 0x0000000B, 0x00000001, 0xFFFFFFFF, 0xFFFFFFFF
    .c_snippet "duel/kernel/basic/d_accs_exclude.c"
L_0817D621C:
table_17D621C:   @ _F_08012460; meaning not traced
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00C800C8, 0x00C800C8, 0x00000000
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000000C8, 0x00000000, 0x000000C8
    .word 0x00C80000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
    .word 0x00C80000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
    .word 0x000000C8, 0x00C80000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
    .word 0x00000000, 0x00000000, 0x000000C8, 0x00C80000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
    .word 0x00000000, 0x00000000, 0x00C8FF38, 0xFF380000, 0x000000C8, 0x00000000, 0x00000000, 0x000000C8
    .word 0x00000000, 0x00C80000, 0x00000000, 0x00000000, 0x00000000, 0x00C80000, 0x00000000, 0x00000000
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0xFF380000, 0x000000C8, 0x00000000, 0x00000000
    .c_snippet "duel/kernel/d_duelmagic.c"
    .c_snippet "duel/kernel/effects/d_magic_lock3.c"
    .c_snippet "duel/tutorial/d_tut_script.c"
    .include "field_positions.S"   @ 0x17D643E; generated by tools/format_field_positions.py

    .include "data/text/debug_strings.S"
    .include "data/text/duelist_names.S"
    .byte 0x00, 0x00
table_17D7A44:
    .byte 0x76, 0x73, 0x00, 0x00, 0x14, 0x00, 0x12, 0x00, 0x13, 0x00, 0x15, 0x00, 0x16
    .byte 0x00, 0x11, 0x00, 0x0f, 0x00, 0x10, 0x00, 0x0b, 0x00, 0x09, 0x00, 0x0a, 0x00, 0x0c, 0x00, 0x0d
    .byte 0x00, 0x0e, 0x00, 0x01, 0x00, 0x02, 0x00, 0x03, 0x00, 0x04, 0x00, 0x05, 0x00, 0x06, 0x00, 0x07
    .byte 0x00, 0x08, 0x00, 0x17, 0x00, 0x18, 0x00, 0x19, 0x00, 0x00, 0x00
table_17D7A7C:
    .byte 0x99, 0x00, 0x60, 0x00, 0x12
    .byte 0x00, 0x00, 0x00, 0x48, 0x7a, 0x7d, 0x09, 0x05, 0x00, 0x00, 0x00, 0x84, 0x00, 0x84, 0x00, 0x0f
    .byte 0x00, 0x00, 0x00, 0x52, 0x7a, 0x7d, 0x09, 0x03, 0x00, 0x00, 0x00, 0xd2, 0x00, 0x90, 0x00, 0x09
    .byte 0x00, 0x00, 0x00, 0x58, 0x7a, 0x7d, 0x09, 0x03, 0x00, 0x00, 0x00, 0xfd, 0x00, 0x9b, 0x00, 0x0c
    .byte 0x00, 0x00, 0x00, 0x5e, 0x7a, 0x7d, 0x09, 0x03, 0x00, 0x00, 0x00, 0xd8, 0x00, 0x71, 0x00, 0x01
    .byte 0x00, 0x00, 0x00, 0x64, 0x7a, 0x7d, 0x09, 0x08, 0x00, 0x00, 0x00, 0xb1, 0x00, 0x50, 0x00, 0x17
    .byte 0x00, 0x00, 0x00, 0x74, 0x7a, 0x7d, 0x09, 0x01, 0x00, 0x00, 0x00, 0xb5, 0x01, 0x20, 0x00, 0x18
    .byte 0x00, 0x00, 0x00, 0x76, 0x7a, 0x7d, 0x09, 0x01, 0x00, 0x00, 0x00, 0x3c, 0x00, 0x78, 0x00, 0x19
    .byte 0x00, 0x00, 0x00, 0x78, 0x7a, 0x7d, 0x09, 0x01, 0x00, 0x00, 0x00
    .asciz "SRAM_V113"
L_0817D7B06:
    .balign 4
    .word F_080F223C+1, F_080F2260+1, F_080F2304+1, F_080F2334+1
D_097D7B18:
    .word str_yes, str_no, 0x00000000, 0x00000000
D_097D7B28:
    .word F_08000E58+1, F_080012E8+1, F_0800130C+1
    .word 0   @ end of table
    .include "types_ptr_table_main.S"   @ generated by tools/format_types.py (39 entries @ 0x17D7B38)
    .include "toupper_table.S"   @ 0x17D7BD4; generated by tools/format_math_tables.py
D_097D7CD4:
    .word F_08004A24+1, F_08004F1C+1, ScreenRouterDispatch+1, 0x00000000
    .word F_08005354+1
    .word 0   @ end of table
    .include "decks_story.S"          @ auto-generated by tools/format_decks.py from src/data/decks/story/
D_097D8054:
    .word F_08005640+1, F_08005830+1, F_0800586C+1, 0x00000000
D_097D8064:
    .word F_08005CEC+1, F_08005D5C+1, F_08005D8C+1, 0x00000000
D_097D8074:
    .word F_08005F5C+1, F_08005FDC+1, F_08006014+1, 0x00000000
D_097D8084:
    .word F_080060B0+1, F_08006138+1, F_08006150+1, F_08006160+1
    .word 0x00000000
D_097D8098:
    .word 0x00010001, F_080054C4+1, 0x00000002, F_08005928+1
    .word 0x00000003, F_08006040+1, 0x00000004, F_08006178+1
    .word 0x00000005, F_08005D9C+1
    .include "demo_duels_tables.S"   @ 0x17D80C0; generated by tools/format_demo_duels.py
    .include "roster_en_duel_quote_table.S"   @ 0x17D8364; generated by tools/format_characters.py
D_097D948C:
    .word F_0800BC20 + 0x11, F_0800BC20 + 0x21, F_0800BC20 + 0x31, F_0800BC20 + 0x41
    .word 0x00000000
D_097D94A0:
    .word 0x00020001, 0x00040003, 0x00060005, 0x00080007
    .word 0x000A0009, 0x000E000B, 0x0010000F, 0x00150011
D_097D94C0:
    .word F_08064B20+1, F_08063DC0+1, F_080652C0+1, F_08074A4C+1
    .word F_08071E94+1, F_08074AA4+1, F_08074AE8+1, F_08064388+1
    .word F_08065BF8+1, 0x00000000
D_097D94E8:
    .word F_08025CA8+1, F_08022C90+1, F_08064B20+1, F_08063DC0+1
    .word F_080652C0+1, StateMachineBattlePhase+1, F_08064388+1, F_08065BF8+1
    .word F_0806652C+1, F_08025D58+1, 0x00000000, F_080048A8+1
    .word F_0800496C+1, F_080049B0+1
    .word 0x00000000
table_17D9524:   @ _F_0804D3FC; meaning not traced
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000001, 0x00000001, 0x00000000
    .word 0x00000000, 0x00000000, 0x00000001, 0x00000002, 0x00000000, 0x00000000, 0x00000000, 0x00000002
    .word 0x00000001, 0x00000002, 0x00000000, 0x00000000, 0x00000001, 0x00000003, 0x00000000, 0x00000000
    .word 0x00000000, 0x00000002, 0x00000001, 0x00000003, 0x00000000, 0x00000000, 0x00000002, 0x00000002
    .word 0x00000003, 0x00000000, 0x00000000, 0x00000003, 0x00000001, 0x00000002, 0x00000003, 0x00000000
    .word 0x00000001, 0x00000004, 0x00000000, 0x00000000, 0x00000000, 0x00000002, 0x00000001, 0x00000004
    .word 0x00000000, 0x00000000, 0x00000002, 0x00000002, 0x00000004, 0x00000000, 0x00000000, 0x00000003
    .word 0x00000001, 0x00000002, 0x00000004, 0x00000000, 0x00000002, 0x00000003, 0x00000004, 0x00000000
    .word 0x00000000, 0x00000003, 0x00000001, 0x00000003, 0x00000004, 0x00000000, 0x00000003, 0x00000002
    .word 0x00000003, 0x00000004, 0x00000000, 0x00000004, 0x00000001, 0x00000002, 0x00000003, 0x00000004
D_097D9664:
    .word str_there_is_no_valid_effect_you_can_select, str_destroy_all_monsters_on_opponent_s_field
    .word str_destroy_all_spell_trap_cards_on_opponent, str_discard_2_random_cards_in_opponent_s_han
    .word str_draw_2_cards_from_your_deck
    .include "fusions.S"   @ 0x17D9678; generated by tools/format_fusions.py
    .include "upkeep_costs.S"   @ 0x17D9B78; generated by tools/format_upkeep_costs.py
    .include "rituals.S"   @ 0x17D9B90; generated by tools/format_rituals.py
D_097D9BEC:
    .word 0x00000FB6, F_0803869C+1, 0xFFFFFFFF, 0x00000000
    .word F_080318A8+1, 0x00000000, 0x00000000, 0x00000FD6
    .word F_08038BA0+1, 0xFFFFFFFF, 0x00000000, F_080318E4+1
    .word 0x00000000, 0x00000000, 0x00000FEE, CardEffectHandlerCommon33cards+1
    .word 0xFFFFFFFF, F_080296D0+1, F_08031940+1, 0x00000000
    .word F_08051F10+1, 0x00000FF9, F_08038D68+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000
    .word 0x00000FFA, F_08038DD0+1, 0xFFFFFFFF, F_0802955C+1
    .word 0x00000000, 0x00000000, F_08051B90+1, 0x00000FFF
    .word F_08038F70+1, 0xFFFFFFFF, 0x00000000, F_0803196C+1
    .word F_0802D338+1, 0x00000000, 0x00001005, F_0803B424+1
    .word 0xFFFFFFFF, F_080295E4+1, 0x00000000, 0x00000000
    .word F_08051CF8+1, 0x0000100C, F_08039058+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, F_08051758+1
    .word 0x00001018, F_080390CC+1, 0xFFFFFFFF, 0x00000000
    .word 0x00000000, 0x00000000, 0x00000000, 0x0000101E
    .word CardEffectHandlerAtkDefChange24cards+1, 0xFFFFFFFF, F_080295E4+1, 0x00000000
    .word 0x00000000, F_08051CF8+1, 0x00001048, F_08039100+1
    .word 0xFFFFFFFF, 0x00000000, 0x00000000, 0x00000000
    .word 0x00000000, 0x0000104C, F_0803A20C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000
    .word 0x00001051, F_0803912C+1, 0xFFFFFFFF, 0x00000000
    .word F_08031A0C+1, 0x00000000, 0x00000000, 0x0000106D
    .word F_08039300+1, 0xFFFFFFFF, 0x00000000, 0x00000000
    .word 0x00000000, 0x00000000, 0x00001082, F_08039320+1
    .word 0xFFFFFFFF, 0x00000000, 0x00000000, 0x00000000
    .word 0x00000000, 0x00001086, F_08038DD0+1, 0xFFFFFFFF
    .word F_0802955C+1, 0x00000000, 0x00000000, F_08051B90+1
    .word 0x000010A6, F_08039460+1, 0xFFFFFFFF, 0x00000000
    .word 0x00000000, 0x00000000, 0x00000000, 0x000010AC
    .word F_08039874+1, 0xFFFFFFFF, 0x00000000, F_0803196C+1
    .word F_0802D338+1, 0x00000000, 0x000010B0, F_080398C0+1
    .word 0xFFFFFFFF, 0x00000000, 0x00000000, 0x00000000
    .word 0x00000000, 0x000010D3, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1
    .word 0x000010D4, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF, F_080296D0+1
    .word 0x00000000, 0x00000000, F_08051F10+1, 0x000010D5
    .word CardEffectHandlerCommon33cards+1, 0xFFFFFFFF, F_080296D0+1, 0x00000000
    .word 0x00000000, F_08051F10+1, 0x000010D6, F_08039A84+1
    .word 0xFFFFFFFF, F_080296D0+1, 0x00000000, 0x00000000
    .word F_08051F10+1, 0x000010D7, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1
    .word 0x000010D8, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF, F_080296D0+1
    .word 0x00000000, 0x00000000, F_08051F10+1, 0x000010D9
    .word CardEffectHandlerCommon33cards+1, 0xFFFFFFFF, F_080296D0+1, 0x00000000
    .word 0x00000000, F_08051F10+1, 0x000010DA, CardEffectHandlerCommon33cards+1
    .word 0xFFFFFFFF, F_080296D0+1, 0x00000000, 0x00000000
    .word F_08051F10+1, 0x000010DB, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1
    .word 0x000010DC, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF, F_080296D0+1
    .word 0x00000000, 0x00000000, F_08051F10+1, 0x000010DD
    .word CardEffectHandlerCommon33cards+1, 0xFFFFFFFF, F_080296D0+1, 0x00000000
    .word 0x00000000, F_08051F10+1, 0x000010DE, CardEffectHandlerCommon33cards+1
    .word 0xFFFFFFFF, F_080296D0+1, 0x00000000, 0x00000000
    .word F_08051F10+1, 0x000010DF, F_08039C40+1, 0xFFFFFFFF
    .word F_0802A008+1, F_08031A34+1, 0x00000000, F_08051F10+1
    .word 0x000010E0, F_08039DDC+1, 0xFFFFFFFF, F_0802A008+1
    .word 0x00000000, 0x00000000, F_08051F10+1, 0x000010E1
    .word CardEffectHandlerCommon33cards+1, 0xFFFFFFFF, F_080296D0+1, 0x00000000
    .word 0x00000000, F_08051F10+1, 0x000010E2, CardEffectHandlerCommon33cards+1
    .word 0xFFFFFFFF, F_080296D0+1, 0x00000000, 0x00000000
    .word F_08051F10+1, 0x000010E3, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1
    .word 0x000010E4, F_08039E50+1, 0xFFFFFFFF, 0x00000000
    .word F_08031A6C+1, 0x00000000, F_08051758+1, 0x000010E5
    .word CardEffectHandlerCommon33cards+1, 0xFFFFFFFF, F_080296D0+1, 0x00000000
    .word 0x00000000, F_08051F10+1, 0x000010E6, F_08039F48+1
    .word 0xFFFFFFFF, F_0802A038+1, 0x00000000, 0x00000000
    .word F_08052140+1, 0x000010E7, F_08039C40+1, 0xFFFFFFFF
    .word F_0802A008+1, F_08031A34+1, 0x00000000, F_08051F10+1
    .word 0x000010E8, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF, F_080296D0+1
    .word 0x00000000, 0x00000000, F_08051F10+1, 0x000010E9
    .word CardEffectHandlerCommon33cards+1, 0xFFFFFFFF, F_080296D0+1, 0x00000000
    .word 0x00000000, F_08051F10+1, 0x000010EA, CardEffectHandlerCommon33cards+1
    .word 0xFFFFFFFF, F_080296D0+1, 0x00000000, 0x00000000
    .word F_08051F10+1, 0x000010EB, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1
    .word 0x000010EC, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF, F_080296D0+1
    .word 0x00000000, 0x00000000, F_08051F10+1, 0x000010ED
    .word CardEffectHandlerCommon33cards+1, 0xFFFFFFFF, F_080296D0+1, 0x00000000
    .word 0x00000000, F_08051F10+1, 0x000010EE, CardEffectHandlerCommon33cards+1
    .word 0xFFFFFFFF, F_080296D0+1, 0x00000000, 0x00000000
    .word F_08051F10+1, 0x000010F0, F_08039FF4+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000
    .word 0x000010F1, F_08039FF4+1, 0xFFFFFFFF, 0x00000000
    .word 0x00000000, 0x00000000, 0x00000000, 0x000010F2
    .word F_08039FF4+1, 0xFFFFFFFF, 0x00000000, 0x00000000
    .word 0x00000000, 0x00000000, 0x000010F3, F_08039FF4+1
    .word 0xFFFFFFFF, 0x00000000, 0x00000000, 0x00000000
    .word 0x00000000, 0x000010F4, F_08039FF4+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000
    .word 0x000010F5, F_08039FF4+1, 0xFFFFFFFF, 0x00000000
    .word 0x00000000, 0x00000000, 0x00000000, 0x000010F6
    .word F_0803A140+1, 0xFFFFFFFF, F_0802A218+1, 0x00000000
    .word 0x00000000, 0x00000000, 0x000010F7, F_0803A1B0+1
    .word 0xFFFFFFFF, F_080295E4+1, 0x00000000, 0x00000000
    .word 0x00000000, 0x000010F8, F_0803A20C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000
    .word 0x000010F9, F_0803A20C+1, 0xFFFFFFFF, 0x00000000
    .word 0x00000000, 0x00000000, 0x00000000, 0x000010FA
    .word F_0803A20C+1, 0xFFFFFFFF, 0x00000000, 0x00000000
    .word 0x00000000, 0x00000000, 0x000010FB, F_0803A20C+1
    .word 0xFFFFFFFF, 0x00000000, 0x00000000, 0x00000000
    .word 0x00000000, 0x000010FC, F_0803A20C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000
    .word 0x000010FD, F_0803A48C+1, 0xFFFFFFFF, 0x00000000
    .word 0x00000000, 0x00000000, 0x00000000, 0x000010FE
    .word F_0803A48C+1, 0xFFFFFFFF, 0x00000000, 0x00000000
    .word 0x00000000, 0x00000000, 0x000010FF, F_0803A48C+1
    .word 0xFFFFFFFF, 0x00000000, 0x00000000, 0x00000000
    .word 0x00000000, 0x00001100, F_0803A48C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000
    .word 0x00001101, F_0803A48C+1, 0xFFFFFFFF, 0x00000000
    .word 0x00000000, 0x00000000, 0x00000000, 0x00001102
    .word F_0803A870+1, 0xFFFFFFFF, 0x00000000, 0x00000000
    .word 0x00000000, 0x00000000, 0x00001103, F_0803A93C+1
    .word 0xFFFFFFFF, F_080295E4+1, 0x00000000, 0x00000000
    .word F_08051CF8+1, 0x00001104, F_0803A9E8+1, 0xFFFFFFFF
    .word 0x00000000, F_08031B24+1, 0x00000000, 0x00000000
    .word 0x0000112F, F_0803AA58+1, 0xFFFFFFFF, 0x00000000
    .word 0x00000000, 0x00000000, 0x00000000, 0x00001135
    .word F_0803AA58+1, 0xFFFFFFFF, 0x00000000, 0x00000000
    .word 0x00000000, 0x00000000, 0x00001138, F_08039058+1
    .word 0xFFFFFFFF, 0x00000000, F_08031C1C+1, F_0802D6EC+1
    .word F_08051758+1, 0x00001147, F_0803AAF8+1, 0xFFFFFFFF
    .word F_0802A098+1, F_08031B84+1, F_0802D840+1, F_080521E0+1
    .word 0x0000114A, F_0803AB5C+1, 0xFFFFFFFF, 0x00000000
    .word F_08031C1C+1, F_0802D6EC+1, 0x00000000, 0x0000114F
    .word F_0803AD58+1, 0xFFFFFFFF, 0x00000000, F_08031D48+1
    .word 0x00000000, 0x00000000, 0x00001152, F_08039058+1
    .word 0xFFFFFFFF, 0x00000000, 0x00000000, 0x00000000
    .word F_08051758+1, 0x00001153, F_0803AEE8+1, 0xFFFFFFFF
    .word 0x00000000, F_08031FD0+1, 0x00000000, 0x00000000
    .word 0x00001174, F_0803AF9C+1, 0xFFFFFFFF, 0x00000000
    .word 0x00000000, 0x00000000, 0x00000000, 0x00001175
    .word F_08039320+1, 0xFFFFFFFF, 0x00000000, 0x00000000
    .word 0x00000000, 0x00000000, 0x0000117B, F_08038DD0+1
    .word 0xFFFFFFFF, F_0802A108+1, 0x00000000, 0x00000000
    .word F_08052354+1, 0x00001181, F_0803B024+1, 0x00000004
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000
    .word 0x00001185, F_0803B108+1, 0x00004000, 0x00000000
    .word 0x00000000, 0x00000000, 0x00000000, 0x00001190
    .word F_0803B160+1, 0xFFFFFFFF, 0x00000000, 0x00000000
    .word 0x00000000, 0x00000000, 0x00001197, F_0803B224+1
    .word 0xFFFFFFFF, 0x00000000, 0x00000000, 0x00000000
    .word 0x00000000, 0x0000119A, F_0803B2F4+1, 0xFFFFFFFF
    .word F_0802A1B8+1, 0x00000000, 0x00000000, F_08052490+1
    .word 0x0000119B, CardEffectHandlerAtkDefChange24cards+1, 0xFFFFFFFF, F_0802A218+1
    .word 0x00000000, 0x00000000, F_080525C8+1, 0x000011A0
    .word F_0803AB5C+1, 0xFFFFFFFF, 0x00000000, F_08031C1C+1
    .word F_0802D6EC+1, 0x00000000, 0x000011A6, F_08038F70+1
    .word 0xFFFFFFFF, 0x00000000, F_0803196C+1, F_0802D338+1
    .word 0x00000000, 0x000011B1, F_0803B40C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000
    .word 0x000011BC, F_0803A48C+1, 0xFFFFFFFF, 0x00000000
    .word 0x00000000, 0x00000000, 0x00000000, 0x000011C2
    .word F_08039320+1, 0xFFFFFFFF, 0x00000000, 0x00000000
    .word 0x00000000, 0x00000000, 0x000011C3, F_0803B424+1
    .word 0xFFFFFFFF, F_0802A218+1, 0x00000000, 0x00000000
    .word F_080525C8+1, 0x000011D8, F_0803B468+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000
    .word 0x000011E4, F_08038BA0+1, 0xFFFFFFFF, 0x00000000
    .word F_080318E4+1, 0x00000000, 0x00000000, 0x000011ED
    .word ReturnZero+1, 0xFFFFFFFF, 0x00000000, 0x00000000
    .word 0x00000000, 0x00000000, 0x000011F0, F_0803B4A0+1
    .word 0xFFFFFFFF, 0x00000000, F_08031DA8+1, 0x00000000
    .word F_080528B0+1, 0x000011F5, F_0803B518+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000
    .word 0x00001200, F_0803B5F4+1, 0xFFFFFFFF, F_0802A218+1
    .word 0x00000000, 0x00000000, F_08052998+1, 0x00001209
    .word F_0803B6E4+1, 0xFFFFFFFF, 0x00000000, 0x00000000
    .word 0x00000000, 0x00000000, 0x00001227, F_0803B7C4+1
    .word 0xFFFFFFFF, F_080295E4+1, 0x00000000, 0x00000000
    .word F_08052BE0+1, 0x00001231, F_0803B7D0+1, 0xFFFFFFFF
    .word 0x00000000, F_08031DD0+1, 0x00000000, F_08052E7C+1
    .word 0x00001232, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF, F_080296D0+1
    .word 0x00000000, 0x00000000, F_08051F10+1, 0x00001233
    .word F_0803B820+1, 0xFFFFFFFF, F_0802A25C+1, 0x00000000
    .word 0x00000000, 0x00000000, 0x00001234, CardEffectHandlerCommon33cards+1
    .word 0xFFFFFFFF, F_080296D0+1, 0x00000000, 0x00000000
    .word F_08051F10+1, 0x00001236, F_0803B820+1, 0xFFFFFFFF
    .word F_0802A25C+1, 0x00000000, 0x00000000, 0x00000000
    .word 0x00001237, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF, F_080296D0+1
    .word 0x00000000, 0x00000000, F_08051F10+1, 0x00001238
    .word CardEffectHandlerCommon33cards+1, 0xFFFFFFFF, F_080296D0+1, 0x00000000
    .word 0x00000000, F_08051F10+1, 0x0000123A, F_0803B820+1
    .word 0xFFFFFFFF, F_0802A25C+1, 0x00000000, 0x00000000
    .word 0x00000000, 0x0000123B, F_0803B8A0+1, 0xFFFFFFFF
    .word 0x00000000, F_08031E2C+1, F_0802D88C+1, 0x00000000
    .word 0x0000123C, F_0803B820+1, 0xFFFFFFFF, F_0802A25C+1
    .word 0x00000000, 0x00000000, 0x00000000, 0x0000123D
    .word F_0803B820+1, 0xFFFFFFFF, F_0802A25C+1, 0x00000000
    .word 0x00000000, 0x00000000, 0x0000123E, F_0803B820+1
    .word 0xFFFFFFFF   @ end of table
card_effect_table:
    .word F_0802A25C+1, 0x00000000, 0x00000000, 0x00000000, 0x00001242, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x00001243, F_0803A93C+1, 0xFFFFFFFF
    .word F_0802A540+1, 0x00000000, 0x00000000, F_08052BE0+1, 0x00001244, CardSpecificEffectDispatcher+1, 0xFFFFFFFF
    .word 0x00000000, CardSpecificConditionCheck+1, 0x00000000, 0x00000000, 0x00001245, CardSpecificEffectDispatcher+1, 0xFFFFFFFF
    .word 0x00000000, CardSpecificConditionCheck+1, 0x00000000, 0x00000000, 0x00001246, F_0803BB04+1, 0xFFFFFFFF
    .word F_0802A3D4+1, 0x00000000, 0x00000000, 0x00000000, 0x00001247, CardSpecificEffectDispatcher+1, 0xFFFFFFFF
    .word 0x00000000, CardSpecificConditionCheck+1, 0x00000000, 0x00000000, 0x00001248, CardSpecificEffectDispatcher+1, 0xFFFFFFFF
    .word 0x00000000, CardSpecificConditionCheck+1, 0x00000000, 0x00000000, 0x0000124A, CardSpecificEffectDispatcher+1, 0xFFFFFFFF
    .word 0x00000000, CardSpecificConditionCheck+1, 0x00000000, 0x00000000, 0x0000124B, CardSpecificEffectDispatcher+1, 0xFFFFFFFF
    .word 0x00000000, CardSpecificConditionCheck+1, 0x00000000, 0x00000000, 0x0000124D, CardSpecificEffectDispatcher+1, 0xFFFFFFFF
    .word 0x00000000, CardSpecificConditionCheck+1, 0x00000000, 0x00000000, 0x0000124F, F_0803DC04+1, 0x000000C0
    .word 0x00000000, F_08032470+1, 0x00000000, 0x00000000, 0x00001250, F_0803DC04+1, 0x000000C0
    .word 0x00000000, F_08032470+1, 0x00000000, 0x00000000, 0x00001253, F_0803BB7C+1, 0xFFFFFFFF
    .word F_0802A460+1, 0x00000000, 0x00000000, F_08052F2C+1, 0x00001254, F_0803BC28+1, 0x00010000
    .word 0x00000000, F_08033010+1, 0x00000000, 0x00000000, 0x00001257, F_0803BE10+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000125A, CardSpecificEffectDispatcher+1, 0xFFFFFFFF
    .word 0x00000000, CardSpecificConditionCheck+1, 0x00000000, 0x00000000, 0x0000125C, CardSpecificEffectDispatcher+1, 0xFFFFFFFF
    .word 0x00000000, CardSpecificConditionCheck+1, 0x00000000, 0x00000000, 0x0000125E, CardSpecificEffectDispatcher+1, 0xFFFFFFFF
    .word 0x00000000, CardSpecificConditionCheck+1, 0x00000000, 0x00000000, 0x0000125F, CardSpecificEffectDispatcher+1, 0xFFFFFFFF
    .word 0x00000000, CardSpecificConditionCheck+1, 0x00000000, 0x00000000, 0x00001261, CardSpecificEffectDispatcher+1, 0xFFFFFFFF
    .word 0x00000000, CardSpecificConditionCheck+1, 0x00000000, 0x00000000, 0x00001262, CardSpecificEffectDispatcher+1, 0xFFFFFFFF
    .word 0x00000000, CardSpecificConditionCheck+1, 0x00000000, 0x00000000, 0x00001277, CardSpecificEffectDispatcher+1, 0xFFFFFFFF
    .word 0x00000000, CardSpecificConditionCheck+1, 0x00000000, 0x00000000, 0x00001280, F_0803BE1C+1, 0xFFFFFFFF
    .word F_080295E4+1, 0x00000000, 0x00000000, F_08051CF8+1, 0x00001281, F_0803BE9C+1, 0xFFFFFFFF
    .word F_080295E4+1, F_08031EA4+1, 0x00000000, F_08051CF8+1, 0x00001284, F_0803BE9C+1, 0xFFFFFFFF
    .word F_080295E4+1, F_08031EA4+1, 0x00000000, F_08051CF8+1, 0x00001286, F_0803C038+1, 0x00000004
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000128A, F_0803BE1C+1, 0xFFFFFFFF
    .word F_080295E4+1, 0x00000000, 0x00000000, F_08051CF8+1, 0x0000128D, F_0803C168+1, 0xFFFFFFFF
    .word F_080295E4+1, F_08031FD0+1, 0x00000000, F_08051CF8+1, 0x0000128E, CardEffectHandlerAtkDefChange24cards+1, 0xFFFFFFFF
    .word F_08029450+1, F_0803200C+1, F_0802D9AC+1, F_080531C4+1, 0x00001293, F_0803C1D8+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001294, F_0803DCE0+1, 0xFFFFFFFF
    .word 0x00000000, F_08032578+1, 0x00000000, F_08051758+1, 0x00001295, F_0803C458+1, 0xFFFFFFFF
    .word 0x00000000, F_08032048+1, F_0802D6EC+1, 0x00000000, 0x00001296, F_0803C484+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000012A0, F_0803C928+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000012A1, F_0803C990+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000012A2, F_0803A20C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000012A4, F_0803FD30+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000012A7, F_0803C9BC+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000012A9, F_0803CA38+1, 0xFFFFFFFF
    .word F_0802A7CC+1, 0x00000000, 0x00000000, F_080533F8+1, 0x000012AC, F_0803CA6C+1, 0x00000020
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000012B1, F_0803CAB8+1, 0xFFFFFFFF
    .word F_0802A7CC+1, 0x00000000, 0x00000000, 0x00000000, 0x000012BB, F_0803CB08+1, 0x000001C0
    .word F_0802A540+1, 0x00000000, 0x00000000, F_08052FE8+1, 0x000012BE, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, F_0803209C+1, F_0802D6EC+1, 0x00000000, 0x000012C2, CardSpecificEffectDispatcher+1, 0xFFFFFFFF
    .word 0x00000000, CardSpecificConditionCheck+1, 0x00000000, 0x00000000, 0x000012C4, F_0803CC10+1, 0x00010000
    .word 0x00000000, F_08033010+1, 0x00000000, 0x00000000, 0x000012C5, F_0803CC40+1, 0xFFFFFFFF
    .word F_0802A4B8+1, EffectActivationGatekeeper+1, F_0802D9C0+1, 0x00000000, 0x000012CC, F_0803CF00+1, 0xFFFFFFFF
    .word 0x00000000, F_08031824+1, 0x00000000, 0x00000000, 0x000012CD, F_0803CF5C+1, 0x000001C0
    .word 0x00000000, F_080321F0+1, 0x00000000, 0x00000000, 0x000012CE, F_0803D180+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000012CF, F_0803D1B0+1, 0xFFFFFFFF
    .word 0x00000000, F_08032250+1, 0x00000000, 0x00000000, 0x000012D0, F_0803D1B0+1, 0xFFFFFFFF
    .word 0x00000000, F_08032270+1, 0x00000000, 0x00000000, 0x000012D2, F_0803D2F0+1, 0xFFFFFFFF
    .word 0x00000000, F_08032294+1, 0x00000000, 0x00000000, 0x000012D5, F_0803D3A8+1, 0xFFFFFFFF
    .word 0x00000000, F_080322F4+1, 0x00000000, 0x00000000, 0x000012D7, F_0803B820+1, 0x00000800
    .word F_0802A038+1, F_0803239C+1, 0x00000000, 0x00000000, 0x000012DA, F_0803D4E4+1, 0xFFFFFFFF
    .word 0x00000000, F_08032640+1, 0x00000000, 0x00000000, 0x000012DE, F_0803D674+1, 0xFFFFFFFF
    .word 0x00000000, F_0803240C+1, F_0802DBAC+1, 0x00000000, 0x000012E0, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000012E3, F_0803D844+1, 0xFFFFFFFF
    .word F_0802A540+1, 0x00000000, 0x00000000, 0x00000000, 0x000012E4, F_0803DC04+1, 0x000000C0
    .word 0x00000000, F_08032470+1, 0x00000000, 0x00000000, 0x000012E5, EffectDispatchExecute+1, 0xFFFFFFFF
    .word 0x00000000, EffectTargetingDispatch+1, 0x00000000, 0x00000000, 0x000012E6, F_0803DC38+1, 0xFFFFFFFF
    .word F_08029450+1, 0x00000000, 0x00000000, F_080531C4+1, 0x000012E7, F_0803DC88+1, 0xFFFFFFFF
    .word 0x00000000, F_080325A0+1, 0x00000000, F_08053274+1, 0x000012E8, F_0803A20C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000012E9, F_0803A48C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000012EA, F_0803DCE0+1, 0xFFFFFFFF
    .word 0x00000000, F_080325D0+1, 0x00000000, F_08051758+1, 0x000012EB, F_08038DD0+1, 0xFFFFFFFF
    .word F_0802A108+1, 0x00000000, 0x00000000, F_08052354+1, 0x000012EC, F_0803DFE4+1, 0xFFFFFFFF
    .word 0x00000000, F_08031824+1, 0x00000000, 0x00000000, 0x000012ED, F_0803E0CC+1, 0xFFFFFFFF
    .word 0x00000000, F_08032614+1, 0x00000000, 0x00000000, 0x000012EE, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x000012EF, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x000012F0, F_0803E3AC+1, 0xFFFFFFFF
    .word 0x00000000, F_080320BC+1, 0x00000000, 0x00000000, 0x000012F1, F_0803E400+1, 0xFFFFFFFF
    .word F_0802A7CC+1, 0x00000000, 0x00000000, F_080533F8+1, 0x000012F2, F_0803E400+1, 0xFFFFFFFF
    .word F_0802A7CC+1, 0x00000000, 0x00000000, F_080533F8+1, 0x000012F3, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000012F4, F_0803E458+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000012F5, F_0803E538+1, 0xFFFFFFFF
    .word 0x00000000, F_08032640+1, 0x00000000, 0x00000000, 0x000012F6, F_0803E5EC+1, 0xFFFFFFFF
    .word 0x00000000, F_08032640+1, 0x00000000, 0x00000000, 0x000012F7, F_0803E538+1, 0xFFFFFFFF
    .word 0x00000000, F_08032640+1, 0x00000000, 0x00000000, 0x000012F8, CardEffectHandlerAtkDefChange24cards+1, 0xFFFFFFFF
    .word F_0802A218+1, F_08032CE4+1, F_0802DA7C+1, F_080525C8+1, 0x000012F9, F_0803E0CC+1, 0xFFFFFFFF
    .word 0x00000000, F_08032CE4 + 0x81, 0x00000000, 0x00000000, 0x000012FA, F_0803E9E0+1, 0xFFFFFFFF
    .word 0x00000000, F_08032DA4+1, 0x00000000, 0x00000000, 0x000012FB, F_0803EB18+1, 0xFFFFFFFF
    .word F_0802A5A0+1, 0x00000000, 0x00000000, 0x00000000, 0x000012FC, F_0803EB98+1, 0xFFFFFFFF
    .word F_080295E4+1, F_08032E44+1, 0x00000000, F_08052BE0+1, 0x000012FE, F_0803E5EC+1, 0xFFFFFFFF
    .word 0x00000000, F_08032E74+1, F_0802DA7C+1, 0x00000000, 0x000012FF, F_0803E5EC+1, 0xFFFFFFFF
    .word 0x00000000, F_08032E74 + 0xC9, F_0802D6EC+1, 0x00000000, 0x00001301, F_0803EC48+1, 0xFFFFFFFF
    .word F_080295E4+1, 0x00000000, 0x00000000, 0x00000000, 0x00001302, F_0803C484+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001303, EffectDispatchExecute+1, 0xFFFFFFFF
    .word 0x00000000, EffectTargetingDispatch+1, 0x00000000, 0x00000000, 0x00001304, F_0803B820+1, 0xFFFFFFFF
    .word F_0802A25C+1, 0x00000000, 0x00000000, 0x00000000, 0x00001305, F_0803B820+1, 0xFFFFFFFF
    .word F_0802A25C+1, 0x00000000, 0x00000000, 0x00000000, 0x00001306, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001307, F_0803A48C+1, 0xFFFFFFFF
    .word 0x00000000, F_08032E74 + 0x145, 0x00000000, 0x00000000, 0x00001308, F_08038BA0+1, 0xFFFFFFFF
    .word 0x00000000, F_080318E4+1, 0x00000000, 0x00000000, 0x00001309, F_08039DDC+1, 0xFFFFFFFF
    .word F_0802A008+1, 0x00000000, 0x00000000, F_08051F10+1, 0x0000130A, F_0803EC88+1, 0xFFFFFFFF
    .word F_0802A608+1, 0x00000000, 0x00000000, F_080535E4+1, 0x0000130B, F_0803CC10+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000130C, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000130D, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x0000130E, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x0000130F, F_0803ED14+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001310, F_0803EDEC+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001316, F_0803EE44+1, 0xFFFFFFFF
    .word 0x00000000, F_08032E74 + 0x175, 0x00000000, 0x00000000, 0x00001317, F_0803EE78+1, 0x00010000
    .word 0x00000000, F_08033010+1, 0x00000000, 0x00000000, 0x00001318, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x00001319, F_0803F0D4+1, 0xFFFFFFFF
    .word 0x00000000, F_0803196C+1, F_0802D338+1, 0x00000000, 0x0000131A, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x0000131B, F_0803F13C+1, 0xFFFFFFFF
    .word F_0802A670+1, 0x00000000, 0x00000000, 0x00000000, 0x0000131C, F_0803E538+1, 0xFFFFFFFF
    .word 0x00000000, F_08032640+1, 0x00000000, 0x00000000, 0x0000131D, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000131E, F_0803F1BC+1, 0xFFFFFFFF
    .word 0x00000000, F_08033180+1, 0x00000000, 0x00000000, 0x0000131F, F_0803F234+1, 0xFFFFFFFF
    .word 0x00000000, F_08031824+1, 0x00000000, 0x00000000, 0x00001320, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001321, F_0803F268+1, 0xFFFFFFFF
    .word F_0802A670 + 0x85, F_080331C8+1, F_0802DA7C+1, 0x00000000, 0x00001322, F_0803F2E8+1, 0xFFFFFFFF
    .word F_0802A750+1, F_08033254+1, 0x00000000, F_08052BE0+1, 0x00001323, F_08039FF4+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001324, F_0803F4A0+1, 0xFFFFFFFF
    .word 0x00000000, F_08033254 + 0x31, F_0802D6EC+1, 0x00000000, 0x00001325, F_0803F6F4+1, 0xFFFFFFFF
    .word 0x00000000, F_08033254 + 0x31, F_0802D6EC+1, 0x00000000, 0x00001326, F_0803F75C+1, 0xFFFFFFFF
    .word F_0802B38C + 0x7D, F_080332D4+1, F_0802DA7C+1, F_08053678+1, 0x00001329, F_0803E400+1, 0xFFFFFFFF
    .word F_0802A7CC+1, 0x00000000, 0x00000000, F_080533F8+1, 0x0000132A, F_0803E400+1, 0xFFFFFFFF
    .word F_0802A7CC+1, 0x00000000, 0x00000000, F_080533F8+1, 0x0000132B, F_0803F4A0+1, 0xFFFFFFFF
    .word 0x00000000, F_080320BC+1, 0x00000000, 0x00000000, 0x0000132C, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000132D, CardEffectHandlerAtkDefChange24cards+1, 0xFFFFFFFF
    .word F_0802A670+1, 0x00000000, 0x00000000, F_08053850+1, 0x0000132E, F_0803F8B4+1, 0xFFFFFFFF
    .word F_0802A670+1, 0x00000000, 0x00000000, 0x00000000, 0x0000132F, F_0803F938+1, 0xFFFFFFFF
    .word 0x00000000, F_08033370+1, 0x00000000, 0x00000000, 0x00001330, F_0803E400+1, 0xFFFFFFFF
    .word F_0802A7CC+1, 0x00000000, 0x00000000, F_080533F8+1, 0x00001331, F_0803FA8C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001333, F_0803FD30+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001334, F_0803C1D8+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001335, F_0803FD30+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001337, F_0803FFF4+1, 0xFFFFFFFF
    .word 0x00000000, F_08033398+1, 0x00000000, 0x00000000, 0x00001339, F_08040080+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000133A, F_08040080+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000133B, F_08040394+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000133C, F_0803FD30+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000133E, F_0803FD30+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000133F, F_0803FD30+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001341, F_0803C1D8+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001342, F_0803FD30+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001344, F_08039FF4+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001345, F_08039FF4+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001346, F_08039FF4+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001347, F_08039FF4+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001348, F_08039FF4+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001349, F_08039FF4+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000134A, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000134B, CardEffectHandlerAtkDefChange24cards+1, 0x00004000
    .word F_0802A218+1, F_08033398 + 0x41, 0x00000000, F_080525C8+1, 0x00001352, F_08040394 + 0x261, 0x00300000
    .word 0x00000000, F_08033398 + 0x41, 0x00000000, 0x00000000, 0x00001355, F_08040394 + 0x36D, 0xFFFFFFFF
    .word 0x00000000, F_08033710+1, 0x00000000, 0x00000000, 0x00001356, F_08040394 + 0x3CD, 0xFFFFFFFF
    .word 0x00000000, F_08033760+1, 0x00000000, 0x00000000, 0x00001357, F_08040820+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, F_080539FC+1, 0x00001358, F_08040820+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, F_080539FC+1, 0x00001359, F_08040820 + 0x5D, 0xFFFFFFFF
    .word 0x00000000, F_080337C8+1, 0x00000000, F_08053A74+1, 0x0000135A, F_08040394 + 0x261, 0x00300000
    .word 0x00000000, F_08033398 + 0x41, 0x00000000, 0x00000000, 0x0000135C, F_080408F4+1, 0xFFFFFFFF
    .word 0x00000000, F_08033890+1, 0x00000000, 0x00000000, 0x0000135D, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000135E, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001360, F_0803C484+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001361, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001363, F_08040AD8+1, 0xFFFFFFFF
    .word F_0802A8DC+1, 0x00000000, 0x00000000, F_08053D34+1, 0x00001364, F_08040AD8+1, 0xFFFFFFFF
    .word F_0802A92C+1, 0x00000000, 0x00000000, F_08053DD8+1, 0x00001365, F_08040394+1, 0xFFFFFFFF
    .word 0x00000000, F_08033890 + 0x79, 0x00000000, 0x00000000, 0x00001366, F_08040E30+1, 0xFFFFFFFF
    .word 0x00000000, F_08033944+1, F_0802D6EC+1, F_08051758+1, 0x00001367, F_08041104+1, 0xFFFFFFFF
    .word 0x00000000, F_08033944 + 0xC1, 0x00000000, 0x00000000, 0x00001369, F_080412D4+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000136A, F_08040080+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001370, F_0803C038+1, 0x00000004
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001378, F_08041730+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001379, F_08041730 + 0x31, 0xFFFFFFFF
    .word 0x00000000, F_08033AF0+1, 0x00000000, F_08051758+1, 0x0000137A, F_08041778+1, 0xFFFFFFFF
    .word F_0802A218+1, 0x00000000, 0x00000000, 0x00000000, 0x0000137B, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000137C, F_080417D8+1, 0xFFFFFFFF
    .word F_0802A98C+1, 0x00000000, 0x00000000, F_08053E7C+1, 0x0000137D, F_08040E30+1, 0xFFFFFFFF
    .word 0x00000000, F_08032578+1, 0x00000000, F_08051758+1, 0x0000137E, F_08041AC4+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000137F, F_08041AF4+1, 0xFFFFFFFF
    .word 0x00000000, F_08033BA0+1, 0x00000000, F_08053E7C + 0xB9, 0x00001380, F_0803EE78+1, 0x00010000
    .word 0x00000000, F_08033010+1, 0x00000000, 0x00000000, 0x00001381, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001389, F_08041B5C+1, 0xFFFFFFFF
    .word F_0802A540+1, 0x00000000, 0x00000000, 0x00000000, 0x0000138A, F_08041BD0+1, 0xFFFFFFFF
    .word 0x00000000, F_08033BE0 + 0xF1, F_0802D840+1, 0x00000000, 0x0000138D, F_08041BD0 + 0x139, 0xFFFFFFFF
    .word F_0802A7CC+1, 0x00000000, 0x00000000, F_08053FF4+1, 0x0000138E, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000138F, F_08041E64+1, 0x00100000
    .word 0x00000000, F_08033BE0 + 0x131, 0x00000000, 0x00000000, 0x00001390, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001391, F_08041E84+1, 0xFFFFFFFF
    .word F_0802A7CC+1, F_08033D7C+1, 0x00000000, F_0805425C+1, 0x00001392, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x00001393, F_08041F04+1, 0xFFFFFFFF
    .word 0x00000000, F_08033D7C + 0x2D, F_0802D6EC+1, 0x00000000, 0x00001399, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000139C, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000139D, F_0803C1D8+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000139E, F_08041FD4+1, 0xFFFFFFFF
    .word F_080295E4+1, 0x00000000, 0x00000000, F_08051CF8+1, 0x0000139F, F_08039320+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000013A7, F_08041FD4 + 0x71, 0x00040000
    .word 0x00000000, F_08033E00+1, F_0802D6EC+1, 0x00000000, 0x000013A8, F_08038F70+1, 0xFFFFFFFF
    .word F_0802A9EC+1, F_08030304+1, F_0802DBDC+1, 0x00000000, 0x000013AB, F_0803EB98+1, 0xFFFFFFFF
    .word F_080295E4+1, F_08032E44+1, 0x00000000, F_08052BE0+1, 0x000013AD, F_08042078+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000013B0, F_08042174+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, F_0805425C + 0x111, 0x000013B4, F_08042228+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000013E9, F_080422E8+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, 0x00000000, 0x000013EA, F_080422E8 + 0xED, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000013EB, F_080422E8 + 0x119, 0xFFFFFFFF
    .word F_0802A218+1, F_08033EAC+1, F_0802DBDC + 0x99, F_0805446C+1, 0x000013ED, F_08042404+1, 0xFFFFFFFF
    .word 0x00000000, F_08033FB0+1, 0x00000000, 0x00000000, 0x000013EE, F_0803EE78+1, 0x00030000
    .word 0x00000000, F_08033010+1, 0x00000000, 0x00000000, 0x000013EF, CardSpecificEffectDispatcher+1, 0xFFFFFFFF
    .word 0x00000000, CardSpecificConditionCheck+1, 0x00000000, 0x00000000, 0x000013F0, F_08042598+1, 0xFFFFFFFF
    .word F_0802AABC+1, 0x00000000, 0x00000000, F_0805450C+1, 0x000013F2, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000013F3, F_08042598 + 0xF5, 0xFFFFFFFF
    .word F_0802AB4C+1, 0x00000000, 0x00000000, F_0805450C + 0xCD, 0x000013F4, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_0802AB4C + 0x31, 0x00000000, 0x00000000, F_0805450C + 0xCD, 0x000013F5, F_080430AC+1, 0xFFFFFFFF
    .word 0x00000000, F_08033FB0 + 0x121, 0x00000000, F_0802DDB4 + 0x61, 0x000013F6, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x000013F7, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000013F9, F_08042724+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000013FA, F_0803A140+1, 0x000001C0
    .word F_0802A218+1, 0x00000000, 0x00000000, 0x00000000, 0x000013FC, F_080427EC+1, 0xFFFFFFFF
    .word F_0802ABAC+1, F_08034104+1, F_0802DCA0+1, 0x00000000, 0x000013FE, F_080427EC + 0x99, 0xFFFFFFFF
    .word F_0802AC1C+1, 0x00000000, 0x00000000, F_08054610 + 0x31, 0x000013FF, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001400, F_0803A870+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001401, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001403, F_080429A8+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001404, F_08042A30+1, 0x00010000
    .word 0x00000000, F_08033010+1, 0x00000000, 0x00000000, 0x00001405, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001406, F_08042BDC+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001408, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x00001409, F_08042C54+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, 0x00000000, 0x0000140D, F_08042CCC + 0x29, 0xFFFFFFFF
    .word 0x00000000, F_08034104 + 0x29, 0x00000000, 0x00000000, 0x0000140E, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000140F, F_08042CCC + 0x181, 0x00000200
    .word 0x00000000, F_080341C4+1, 0x00000000, 0x00000000, 0x00001413, F_08042E7C+1, 0xFFFFFFFF
    .word F_0802ACD8+1, 0x00000000, 0x00000000, 0x00000000, 0x00001415, 0x00000000, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000141F, F_0803A20C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001420, F_08042EF4+1, 0xFFFFFFFF
    .word F_0802AD40+1, F_08032CE4+1, 0x00000000, F_08053C0C+1, 0x00001421, F_08042FBC+1, 0xFFFFFFFF
    .word 0x00000000, F_08034230+1, F_0802DDB4+1, 0x00000000, 0x00001429, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000142A, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000142C, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000142E, CardEffectHandlerAtkDefChange24cards+1, 0xFFFFFFFF
    .word F_080295E4+1, F_08034230 + 0xBD, 0x00000000, F_08051CF8+1, 0x00001432, F_08042FBC + 0x29, 0xFFFFFFFF
    .word 0x00000000, F_08034230 + 0x149, 0x00000000, F_080546C4+1, 0x00001449, F_080430AC+1, 0xFFFFFFFF
    .word 0x00000000, F_08034230 + 0x1C5, F_0802D840+1, 0x00000000, 0x0000144A, F_08043234+1, 0x00000004
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000144B, F_08043234 + 0x131, 0xFFFFFFFF
    .word 0x00000000, F_08034430+1, 0x00000000, F_080546C4 + 0x20D, 0x0000144C, F_080430AC+1, 0xFFFFFFFF
    .word 0x00000000, F_08034230 + 0x1C5, F_0802D840+1, 0x00000000, 0x0000144E, F_0803A48C+1, 0xFFFFFFFF
    .word 0x00000000, F_08034430 + 0x29, F_0802DE2C+1, 0x00000000, 0x0000144F, F_0803A48C+1, 0xFFFFFFFF
    .word 0x00000000, F_08034430 + 0x51, F_0802DEA0+1, 0x00000000, 0x00001450, F_08043234 + 0x1F1, 0x00000004
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001451, F_08043234 + 0x1F1, 0x00000004
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001452, F_08043904+1, 0xFFFFFFFF
    .word 0x00000000, F_080344B0+1, F_0802D840+1, 0x00000000, 0x00001454, F_08043234 + 0x1F1, 0x00000004
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001455, F_08043234 + 0x131, 0xFFFFFFFF
    .word 0x00000000, F_08034430+1, 0x00000000, F_080546C4 + 0x20D, 0x00001457, F_080430AC+1, 0xFFFFFFFF
    .word 0x00000000, F_08034230 + 0x1C5, F_0802D840+1, 0x00000000, 0x00001459, F_08043234 + 0x1F1, 0x00000004
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000145A, F_08039320+1, 0xFFFFFFFF
    .word 0x00000000, F_08031824+1, 0x00000000, 0x00000000, 0x0000145B, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_080546C4 + 0x319, 0x0000145C, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x0000145D, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x0000145E, F_08041BD0 + 0x139, 0xFFFFFFFF
    .word F_0802A7CC+1, 0x00000000, 0x00000000, F_08053FF4+1, 0x00001460, F_0803A48C+1, 0xFFFFFFFF
    .word 0x00000000, F_080344B0 + 0x3D, 0x00000000, 0x00000000, 0x00001461, F_08043904 + 0x71, 0xFFFFFFFF
    .word F_0802A540+1, F_08032CE4+1, F_0802DA7C+1, 0x00000000, 0x00001462, F_08043A08+1, 0xFFFFFFFF
    .word 0x00000000, F_0803451C+1, 0x00000000, 0x00000000, 0x00001466, F_08043A08 + 0x91, 0xFFFFFFFF
    .word F_0802A750+1, 0x00000000, 0x00000000, F_08052BE0+1, 0x00001467, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x00001468, F_08043A9C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001469, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000146E, F_08043A9C + 0x211, 0x00000100
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000146F, F_08043E08+1, 0xFFFFFFFF
    .word 0x00000000, F_0803451C + 0x4D, F_0802DEF0+1, 0x00000000, 0x00001472, F_08043EE8+1, 0xFFFFFFFF
    .word 0x00000000, F_0803451C + 0x18D, 0x00000000, 0x00000000, 0x00001474, F_08044054+1, 0xFFFFFFFF
    .word 0x00000000, F_08034718+1, 0x00000000, 0x00000000, 0x00001475, F_080441CC+1, 0xFFFFFFFF
    .word F_0802ADA4+1, F_08034718 + 0x39, F_0802DBDC + 0x99, F_08054B10+1, 0x00001476, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000147E, F_080442B4+1, 0xFFFFFFFF
    .word F_0802A98C+1, 0x00000000, 0x00000000, F_08054C00 + 0x1B9, 0x0000147F, F_080442B4 + 0x21, 0xFFFFFFFF
    .word F_0802AE48+1, F_08034770+1, F_0802E010+1, 0x00000000, 0x00001480, F_08044354+1, 0x00100000
    .word 0x00000000, F_08034770 + 0x29, 0x00000000, 0x00000000, 0x00001481, F_0804455C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001482, F_08044704+1, 0xFFFFFFFF
    .word 0x00000000, F_08034770 + 0x65, 0x00000000, 0x00000000, 0x00001485, F_080448CC+1, 0x00000004
    .word F_0802A540+1, 0x00000000, 0x00000000, 0x00000000, 0x00001487, F_080448CC+1, 0x00000020
    .word F_0802A540+1, 0x00000000, 0x00000000, 0x00000000, 0x00001488, F_08044A40+1, 0x00000100
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000148B, F_08044B44+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000148C, F_0803E5EC+1, 0xFFFFFFFF
    .word 0x00000000, F_080347F8+1, 0x00000000, F_0802D840+1, 0x0000148D, F_08044B44 + 0x129, 0xFFFFFFFF
    .word 0x00000000, F_080348CC+1, 0x00000000, F_08053FF4+1, 0x0000148E, F_0803E5EC+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000148F, F_0803E5EC+1, 0xFFFFFFFF
    .word 0x00000000, F_08032640+1, 0x00000000, 0x00000000, 0x00001490, F_08044C78+1, 0xFFFFFFFF
    .word 0x00000000, F_080348CC + 0x95, 0x00000000, F_08054C00+1, 0x00001491, F_08044CC0+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001492, F_0803E400+1, 0xFFFFFFFF
    .word F_0802A7CC+1, 0x00000000, 0x00000000, F_080533F8+1, 0x00001493, F_08044DB8+1, 0xFFFFFFFF
    .word 0x00000000, F_080348CC + 0xE5, 0x00000000, 0x00000000, 0x00001494, F_08044DEC+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001495, F_0803C484+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001496, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x0000149C, F_08044F24+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000149D, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x0000149E, F_08044F48+1, 0xFFFFFFFF
    .word 0x00000000, F_080349B4+1, 0x00000000, 0x00000000, 0x0000149F, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x000014A1, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014A5, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014AA, F_0804504C+1, 0xFFFFFFFF
    .word F_0802AEB4+1, 0x00000000, 0x00000000, 0x00000000, 0x000014B2, F_0803A93C+1, 0xFFFFFFFF
    .word F_080295E4+1, 0x00000000, 0x00000000, F_08051CF8+1, 0x000014B4, F_080450E8+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014B8, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, F_0802D840+1, 0x00000000, 0x000014B9, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, F_0802D840+1, 0x00000000, 0x000014BA, F_08045178+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014BB, F_0803CA38+1, 0xFFFFFFFF
    .word F_0802A7CC+1, 0x00000000, 0x00000000, F_080533F8+1, 0x000014BE, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014BF, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014C0, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014C1, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014C2, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014C3, CardEffectHandlerAtkDefChange24cards+1, 0xFFFFFFFF
    .word F_0802AEB4 + 0x75, 0x00000000, 0x00000000, F_08054EBC+1, 0x000014C4, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014C5, F_08045200+1, 0xFFFFFFFF
    .word F_0802AEB4 + 0xE5, F_080349E4+1, 0x00000000, F_08054F48+1, 0x000014C6, F_08045298+1, 0xFFFFFFFF
    .word 0x00000000, F_080317F8+1, 0x00000000, F_080553EC+1, 0x000014C7, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014C9, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014CA, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014CB, CardEffectHandlerAtkDefChange24cards+1, 0xFFFFFFFF
    .word F_0802B02C + 0xC5, F_080315DC + 0x1E9, F_0802D840+1, F_080525C8+1, 0x000014CC, F_08040820+1, 0x000000C0
    .word 0x00000000, 0x00000000, 0x00000000, F_080539FC+1, 0x000014CD, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014CE, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014CF, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014D0, F_08038BA0+1, 0xFFFFFFFF
    .word 0x00000000, F_080318E4+1, 0x00000000, 0x00000000, 0x000014D1, F_08040820+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, F_080539FC+1, 0x000014D2, F_08039058+1, 0xFFFFFFFF
    .word 0x00000000, F_080318E4+1, 0x00000000, F_08051758+1, 0x000014D3, F_080452EC+1, 0xFFFFFFFF
    .word F_0802B140+1, 0x00000000, 0x00000000, F_080553EC + 0x171, 0x000014D4, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014D5, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014D7, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014DA, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014DC, F_080452EC + 0xA1, 0xFFFFFFFF
    .word 0x00000000, F_080349E4 + 0x75, F_0802DA7C+1, 0x00000000, 0x000014DD, F_08040080+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014DE, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014E2, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014E3, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014E4, F_080453B8+1, 0xFFFFFFFF
    .word F_0802B1A4+1, 0x00000000, 0x00000000, F_080553EC + 0x209, 0x000014E6, F_08045464+1, 0xFFFFFFFF
    .word F_0802B20C+1, F_08030304+1, 0x00000000, F_08055714+1, 0x000014E7, F_08045464 + 0x31, 0xFFFFFFFF
    .word 0x00000000, F_08034B14+1, 0x00000000, F_080558AC+1, 0x000014E9, F_0803B424+1, 0xFFFFFFFF
    .word F_0802B20C + 0x89, 0x00000000, 0x00000000, F_080525C8+1, 0x000014EA, F_08039058+1, 0xFFFFFFFF
    .word 0x00000000, F_08034B70+1, F_0802E060+1, F_08051758+1, 0x000014ED, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x000014EF, F_080454F0+1, 0xFFFFFFFF
    .word F_0802B2E4+1, 0x00000000, 0x00000000, F_08051758+1, 0x000014F0, F_08045570+1, 0xFFFFFFFF
    .word 0x00000000, F_08034C50+1, F_0802D6EC+1, 0x00000000, 0x000014F1, F_0803EDEC+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014F3, F_0803A20C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014F6, F_080456D4+1, 0xFFFFFFFF
    .word 0x00000000, F_08034C94+1, 0x00000000, 0x00000000, 0x000014FB, F_0804587C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014FC, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000014FF, F_08041730+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001501, F_08045A50+1, 0xFFFFFFFF
    .word 0x00000000, F_08031824+1, 0x00000000, 0x00000000, 0x00001502, F_08045A50 + 0x55, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001504, F_08045A50 + 0x75, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001506, F_08041E64+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001507, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001508, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001509, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000150A, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000150B, F_08039FF4+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000150C, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x0000150D, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000150E, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000150F, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001510, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001511, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001512, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001513, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001514, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001515, F_0803E0CC+1, 0xFFFFFFFF
    .word 0x00000000, F_08034C94 + 0x29, 0x00000000, 0x00000000, 0x00001516, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001517, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001518, F_08045AEC+1, 0x000001C0
    .word 0x00000000, F_08034D00+1, 0x00000000, 0x00000000, 0x00001519, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000151A, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000151B, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000151C, F_08045B2C+1, 0xFFFFFFFF
    .word 0x00000000, F_08034D00 + 0x89, 0x00000000, 0x00000000, 0x0000151D, F_08045B5C+1, 0xFFFFFFFF
    .word 0x00000000, F_08034D00 + 0x8D, 0x00000000, 0x00000000, 0x00001521, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001522, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001523, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001524, F_08045CA8+1, 0x00020000
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001525, F_0803A48C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001526, F_08045D44+1, 0x000008C0
    .word F_0802B334+1, 0x00000000, 0x00000000, 0x00000000, 0x0000152A, F_08045E58+1, 0xFFFFFFFF
    .word F_0802B38C+1, F_08034E70+1, 0x00000000, F_08055A30+1, 0x0000152B, F_08045E58+1, 0xFFFFFFFF
    .word F_0802A98C+1, F_08034E70+1, 0x00000000, F_08055A64+1, 0x0000152C, F_08045DBC+1, 0xFFFFFFFF
    .word 0x00000000, F_08034DE8+1, 0x00000000, 0x00000000, 0x0000152D, F_08045DBC+1, 0xFFFFFFFF
    .word 0x00000000, F_08034DE8+1, 0x00000000, 0x00000000, 0x0000152E, F_08045E58 + 0x41, 0xFFFFFFFF
    .word 0x00000000, F_08034E70+1, 0x00000000, 0x00000000, 0x0000152F, F_0803FD30+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001530, F_08045E58 + 0xE1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001531, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001532, F_08045E58 + 0x1B1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, StateMachineEffectSelectionUi+1, 0x00001533, F_08045E58 + 0x215, 0xFFFFFFFF
    .word 0x00000000, F_08034E70+1, 0x00000000, 0x00000000, 0x00001534, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001535, F_08045E58 + 0x255, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001536, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001537, F_08045E58 + 0x31D, 0xFFFFFFFF
    .word F_0802B38C + 0x2D, 0x00000000, 0x00000000, F_08055D38+1, 0x00001538, F_08045E58 + 0x35D, 0xFFFFFFFF
    .word F_0802B38C + 0x7D, F_08034DB8+1, 0x00000000, F_08053678+1, 0x00001539, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000153A, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000153B, F_0804622C+1, 0xFFFFFFFF
    .word 0x00000000, F_08034F04+1, 0x00000000, 0x00000000, 0x0000153C, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000153E, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000153F, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001540, F_080462BC+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001541, F_0803E5EC+1, 0xFFFFFFFF
    .word 0x00000000, F_08032640+1, 0x00000000, 0x00000000, 0x00001543, F_08046690+1, 0x00004000
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001545, F_080466E0+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001546, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001547, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001548, F_08046824+1, 0xFFFFFFFF
    .word 0x00000000, F_08031824+1, 0x00000000, 0x00000000, 0x00001549, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000154D, F_08046864+1, 0x00000004
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001561, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001562, F_08038BA0+1, 0xFFFFFFFF
    .word 0x00000000, F_080318E4+1, 0x00000000, 0x00000000, 0x00001563, F_08039320+1, 0xFFFFFFFF
    .word 0x00000000, F_08031824+1, 0x00000000, 0x00000000, 0x00001564, F_080390CC+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001565, F_08038F70+1, 0xFFFFFFFF
    .word 0x00000000, F_0803196C+1, F_0802D338+1, 0x00000000, 0x00001567, F_08039320+1, 0xFFFFFFFF
    .word 0x00000000, F_08035090+1, F_0802E1F8+1, 0x00000000, 0x0000156C, CardEffectHandlerAtkDefChange24cards+1, 0xFFFFFFFF
    .word F_0802B20C + 0x89, 0x00000000, 0x00000000, F_080525C8+1, 0x00001570, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001572, F_0803DCE0+1, 0x000000C0
    .word 0x00000000, F_08035164+1, 0x00000000, F_08051758+1, 0x00001574, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001575, F_0803F13C+1, 0x00010000
    .word F_0802A670+1, F_08033010+1, 0x00000000, 0x00000000, 0x00001578, F_08043234 + 0x1F1, 0x00000004
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001585, F_08046920+1, 0xFFFFFFFF
    .word 0x00000000, F_08032578+1, 0x00000000, F_08051758+1, 0x00001586, F_0803A48C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001587, F_0803B424+1, 0xFFFFFFFF
    .word F_080295E4+1, 0x00000000, 0x00000000, F_08051CF8+1, 0x0000158C, F_08038F70+1, 0xFFFFFFFF
    .word F_0802B46C+1, 0x00000000, F_0802D338+1, 0x00000000, 0x0000158E, F_08046920 + 0x85, 0xFFFFFFFF
    .word 0x00000000, F_080351E8+1, 0x00000000, 0x00000000, 0x00001591, F_08046920 + 0x101, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001595, F_08046AD8+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000159A, F_08046AD8 + 0xA9, 0xFFFFFFFF
    .word 0x00000000, F_080351E8 + 0x5D, 0x00000000, 0x00000000, 0x0000159B, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000159E, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x0000159F, F_08046AD8 + 0xED, 0xFFFFFFFF
    .word 0x00000000, F_08035290+1, F_0802D6EC+1, 0x00000000, 0x000015A0, F_08046BEC+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000015A1, F_08038BA0+1, 0xFFFFFFFF
    .word 0x00000000, F_080318E4+1, 0x00000000, 0x00000000, 0x000015A2, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000015A3, F_08046DDC+1, 0xFFFFFFFF
    .word 0x00000000, F_08035350+1, 0x00000000, F_08055DC8+1, 0x000015A5, F_08046E6C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, F_0802E2A4+1, 0x00000000, 0x000015A6, F_08047040+1, 0xFFFFFFFF
    .word 0x00000000, F_080353D4+1, F_0802DA7C+1, 0x00000000, 0x000015A8, CardEffectHandlerAtkDefChange24cards+1, 0xFFFFFFFF
    .word F_0802A670 + 0x85, F_08032CE4+1, F_0802DA7C+1, F_08055FE8+1, 0x000015A9, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, F_080353D4 + 0x25, 0x00000000, 0x00000000, 0x000015AA, F_080470DC+1, 0xFFFFFFFF
    .word 0x00000000, F_080320BC+1, 0x00000000, 0x00000000, 0x000015AD, F_08047170+1, 0xFFFFFFFF
    .word 0x00000000, F_08035418+1, F_0802DA7C+1, 0x00000000, 0x000015AE, F_08047170 + 0x31, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000015B0, CardEffectHandlerDraw11cards+1, 0xFFFFFFFF
    .word F_080619A8+1, F_08061A10+1, 0x00000000, F_08051F10+1, 0x000015B1, CardEffectHandlerAtkDefChange24cards+1, 0xFFFFFFFF
    .word F_0802B4F4+1, F_08032CE4+1, F_0802DA7C+1, F_08055FE8 + 0x9D, 0x000015B3, CardEffectHandlerDraw11cards+1, 0xFFFFFFFF
    .word F_080619A8+1, F_08061A10+1, 0x00000000, F_08051F10+1, 0x000015B4, CardEffectHandlerAtkDefChange24cards+1, 0xFFFFFFFF
    .word F_0802B564+1, F_08032CE4+1, F_0802DA7C+1, F_08055FE8 + 0x9D, 0x000015B6, F_080471AC+1, 0x00000040
    .word 0x00000000, F_0803545C+1, 0x00000000, 0x00000000, 0x000015CE, CardEffectHandlerDraw11cards+1, 0xFFFFFFFF
    .word F_080619A8+1, F_08061A10+1, 0x00000000, F_08051F10+1, 0x000015CF, CardEffectHandlerDraw11cards+1, 0xFFFFFFFF
    .word F_080619A8+1, F_08061A10+1, 0x00000000, F_08051F10+1, 0x000015D0, F_080472EC+1, 0xFFFFFFFF
    .word 0x00000000, F_080317F8+1, 0x00000000, 0x00000000, 0x000015D1, CardEffectHandlerDraw11cards+1, 0xFFFFFFFF
    .word F_080619A8+1, F_08061A10+1, 0x00000000, F_08051F10+1, 0x000015D3, CardEffectHandlerDraw11cards+1, 0xFFFFFFFF
    .word F_080619A8+1, F_08061A10+1, 0x00000000, F_08051F10+1, 0x000015D4, F_080472EC+1, 0xFFFFFFFF
    .word 0x00000000, F_080317F8+1, 0x00000000, 0x00000000, 0x000015D5, CardEffectHandlerDraw11cards+1, 0xFFFFFFFF
    .word F_080619A8+1, F_08061A10+1, 0x00000000, F_08051F10+1, 0x000015D6, CardEffectHandlerDraw11cards+1, 0xFFFFFFFF
    .word F_080619A8+1, F_08061A10+1, 0x00000000, F_08051F10+1, 0x000015D7, CardEffectHandlerDraw11cards+1, 0xFFFFFFFF
    .word F_080619A8+1, F_08061A10+1, 0x00000000, F_08051F10+1, 0x000015D9, F_08039460+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000015DA, F_0803C484+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000015E0, F_080474C8+1, 0xFFFFFFFF
    .word 0x00000000, F_080354A4+1, 0x00000000, 0x00000000, 0x000015E1, CardSpecificEffectDispatcher+1, 0xFFFFFFFF
    .word 0x00000000, CardSpecificConditionCheck+1, 0x00000000, 0x00000000, 0x000015E3, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x000015E6, F_08040E30+1, 0xFFFFFFFF
    .word 0x00000000, F_08033944+1, F_0802D6EC+1, F_08051758+1, 0x000015E7, F_080474C8 + 0x229, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, F_08056368+1, 0x000015EC, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000015EE, F_0804774C+1, 0xFFFFFFFF
    .word 0x00000000, F_08035524+1, 0x00000000, 0x00000000, 0x000015EF, F_08047938+1, 0xFFFFFFFF
    .word F_0802B564 + 0x6D, F_080355D8+1, 0x00000000, 0x00000000, 0x000015F0, F_08047938 + 0xE5, 0x00000004
    .word 0x00000000, F_080355D8 + 0xB1, 0x00000000, 0x00000000, 0x000015F2, F_08047938 + 0x11D, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000015F4, F_08047A8C+1, 0xFFFFFFFF
    .word F_0802B640+1, 0x00000000, 0x00000000, 0x00000000, 0x000015F9, CardEffectHandlerAtkDefChange24cards+1, 0xFFFFFFFF
    .word F_0802B6D4+1, F_08032CE4+1, F_0802DA7C+1, F_08055FE8 + 0x9D, 0x000015FA, CardEffectHandlerAtkDefChange24cards+1, 0xFFFFFFFF
    .word F_0802B744+1, F_08032CE4+1, F_0802DA7C+1, F_08055FE8 + 0x9D, 0x000015FC, F_0803E5EC+1, 0xFFFFFFFF
    .word 0x00000000, F_08032E74+1, F_0802DA7C+1, 0x00000000, 0x00001610, F_08047B04+1, 0xFFFFFFFF
    .word 0x00000000, F_080356B8+1, F_0802D840+1, 0x00000000, 0x00001611, F_08047B04+1, 0xFFFFFFFF
    .word 0x00000000, F_080356B8+1, F_0802D840+1, 0x00000000, 0x00001612, F_08047B04 + 0x1CD, 0x000021C0
    .word F_0802B744 + 0x6D, F_08035718+1, 0x00000000, 0x00000000, 0x00001613, CardEffectHandlerAtkDefChange24cards+1, 0xFFFFFFFF
    .word F_080295E4+1, 0x00000000, 0x00000000, F_08051CF8+1, 0x00001615, CardEffectHandlerAtkDefChange24cards+1, 0xFFFFFFFF
    .word F_0802A218+1, F_08035718 + 0x29, F_0802E2A4 + 0xB5, F_080525C8+1, 0x00001617, CardEffectHandlerAtkDefChange24cards+1, 0xFFFFFFFF
    .word F_0802A670+1, F_0803200C+1, F_0802D9AC+1, F_08053850+1, 0x00001618, F_08047B04 + 0x419, 0xFFFFFFFF
    .word F_0802B744 + 0xF1, 0x00000000, 0x00000000, 0x00000000, 0x00001619, F_08047F84+1, 0xFFFFFFFF
    .word 0x00000000, F_08031C1C+1, F_0802D6EC+1, 0x00000000, 0x0000161A, F_08039320+1, 0xFFFFFFFF
    .word 0x00000000, F_0803577C+1, F_0802E2A4 + 0xC9, 0x00000000, 0x0000161B, F_08047F84 + 0x18D, 0x00000004
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000161C, F_080482E8+1, 0xFFFFFFFF
    .word F_0802B744 + 0x161, F_08032CE4+1, F_0802DA7C+1, F_080539FC+1, 0x0000161D, F_0803A48C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001620, CardEffectHandlerDraw11cards+1, 0xFFFFFFFF
    .word F_080619A8+1, F_08061A10+1, 0x00000000, F_08051F10+1, 0x00001624, F_0804838C+1, 0xFFFFFFFF
    .word F_0802B8F0+1, F_080357C8+1, 0x00000000, 0x00000000, 0x00001625, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x00001627, F_080485F0+1, 0xFFFFFFFF
    .word 0x00000000, F_080357C8 + 0x69, 0x00000000, F_080563E4+1, 0x00001628, F_0804865C+1, 0xFFFFFFFF
    .word 0x00000000, F_08035888+1, 0x00000000, 0x00000000, 0x00001629, F_080486E8+1, 0xFFFFFFFF
    .word 0x00000000, F_080318E4+1, 0x00000000, 0x00000000, 0x0000162A, F_0803E5EC+1, 0xFFFFFFFF
    .word 0x00000000, F_0803596C+1, 0x00000000, 0x00000000, 0x0000162D, F_0804889C+1, 0xFFFFFFFF
    .word F_0802B564+1, F_0803596C + 0x69, F_0802E380+1, 0x00000000, 0x0000162E, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000162F, F_08048910+1, 0xFFFFFFFF
    .word F_0802B8F0 + 0x7D, 0x00000000, 0x00000000, 0x00000000, 0x00001630, F_080489A4+1, 0xFFFFFFFF
    .word 0x00000000, F_0803596C + 0xD1, 0x00000000, F_08056514+1, 0x00001631, F_08040E30+1, 0xFFFFFFFF
    .word 0x00000000, F_0803596C + 0x115, F_0802E380+1, F_08051758+1, 0x00001633, F_0803B820+1, 0xFFFFFFFF
    .word F_0802B8F0 + 0xD9, 0x00000000, 0x00000000, 0x00000000, 0x00001634, F_0803E5EC+1, 0xFFFFFFFF
    .word 0x00000000, F_0803596C + 0x189, F_0802E380+1, 0x00000000, 0x00001635, F_080408F4+1, 0xFFFFFFFF
    .word 0x00000000, F_08033890+1, 0x00000000, 0x00000000, 0x00001636, F_08043EE8+1, 0xFFFFFFFF
    .word 0x00000000, F_080317F8+1, 0x00000000, 0x00000000, 0x00001637, F_08043234 + 0x1F1, 0x00000004
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000163F, F_08048A40+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001641, F_08048A80+1, 0x00004000
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001642, F_0803DCE0+1, 0xFFFFFFFF
    .word 0x00000000, F_080318E4+1, 0x00000000, F_08051758+1, 0x00001645, F_08046864+1, 0x00000004
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001657, F_08039460+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001659, CardSpecificEffectDispatcher+1, 0xFFFFFFFF
    .word 0x00000000, CardSpecificConditionCheck+1, 0x00000000, 0x00000000, 0x0000165B, F_08048ABC+1, 0xFFFFFFFF
    .word 0x00000000, F_08035BA4+1, 0x00000000, 0x00000000, 0x0000165C, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x0000165D, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x0000165E, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x0000165F, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, F_0802DA7C+1, F_08051F10+1, 0x00001660, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x00001661, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, F_08032CE4+1, F_0802DA7C+1, F_08051F10+1, 0x00001662, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001663, F_08039C40+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x00001665, F_08048B98+1, 0xFFFFFFFF
    .word 0x00000000, F_08035BA4 + 0x1B9, 0x00000000, 0x00000000, 0x00001666, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000166A, F_08048C2C+1, 0xFFFFFFFF
    .word 0x00000000, F_08035DA0+1, 0x00000000, 0x00000000, 0x0000166D, F_0803B820+1, 0xFFFFFFFF
    .word F_0802A25C+1, 0x00000000, 0x00000000, 0x00000000, 0x0000167C, CardEffectHandlerAtkDefChange24cards+1, 0xFFFFFFFF
    .word F_0802BBF8 + 0x99, 0x00000000, 0x00000000, F_08055FE8+1, 0x0000167D, F_0803DCE0+1, 0xFFFFFFFF
    .word F_0802BCE4+1, F_08036508+1, F_0802E5E8+1, F_08051758+1, 0x0000167E, F_0803DCE0+1, 0xFFFFFFFF
    .word 0x00000000, F_08035DA0 + 0x2D, 0x00000000, F_08051758+1, 0x00001687, F_08048C2C + 0x95, 0x00004000
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001689, F_08038BA0+1, 0xFFFFFFFF
    .word 0x00000000, F_080318E4+1, 0x00000000, 0x00000000, 0x0000168B, F_080390CC+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001694, F_08045E58 + 0x35D, 0x000008C0
    .word F_0802B38C + 0x7D, F_08034DB8+1, 0x00000000, F_08053678+1, 0x00001695, F_0803F268+1, 0xFFFFFFFF
    .word F_0802B02C + 0xC5, F_08035DA0 + 0x75, F_0802E380 + 0x1D1, 0x00000000, 0x00001696, F_08048DC0+1, 0xFFFFFFFF
    .word F_080295E4+1, F_08031FD0+1, 0x00000000, 0x00000000, 0x00001697, CardSpecificEffectDispatcher+1, 0xFFFFFFFF
    .word 0x00000000, CardSpecificConditionCheck+1, 0x00000000, 0x00000000, 0x00001698, CardSpecificEffectDispatcher+1, 0xFFFFFFFF
    .word 0x00000000, CardSpecificConditionCheck+1, 0x00000000, 0x00000000, 0x00001699, CardSpecificEffectDispatcher+1, 0xFFFFFFFF
    .word 0x00000000, CardSpecificConditionCheck+1, 0x00000000, 0x00000000, 0x0000169C, F_08048F80+1, 0xFFFFFFFF
    .word 0x00000000, F_08035290+1, F_0802D6EC+1, 0x00000000, 0x000016A0, F_0803A20C+1, 0xFFFFFFFF
    .word 0x00000000, F_08035E50+1, F_0802D338+1, 0x00000000, 0x000016A1, F_08045A50 + 0x55, 0xFFFFFFFF
    .word 0x00000000, F_08035E74+1, 0x00000000, 0x00000000, 0x000016A7, F_0803EE78+1, 0x00010000
    .word 0x00000000, F_08033010+1, 0x00000000, 0x00000000, 0x000016A8, F_080489A4+1, 0xFFFFFFFF
    .word 0x00000000, F_08035E74 + 0x41, 0x00000000, F_08056514+1, 0x000016B8, F_08038DD0+1, 0xFFFFFFFF
    .word F_0802955C+1, 0x00000000, 0x00000000, F_08051B90+1, 0x000016BA, F_0803B424+1, 0xFFFFFFFF
    .word F_080295E4+1, 0x00000000, 0x00000000, F_08051CF8+1, 0x000016BD, F_08048FB4+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000016C2, F_08048FF8+1, 0xFFFFFFFF
    .word F_0802BA2C+1, F_08035E74 + 0x65, 0x00000000, F_08051758+1, 0x000016C5, F_0803A48C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000016C6, F_08041730+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000016C7, F_0803F13C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000016C8, F_080390CC+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000016C9, F_08049058+1, 0xFFFFFFFF
    .word F_0802A7CC+1, F_08035EEC+1, 0x00000000, F_08056638+1, 0x000016CB, F_080490C4+1, 0xFFFFFFFF
    .word F_0802A218+1, F_08035EEC + 0x31, 0x00000000, F_0805670C+1, 0x000016CC, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x000016CD, F_0804918C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000016CE, F_08042C54+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, 0x00000000, 0x000016CF, F_0804889C+1, 0xFFFFFFFF
    .word F_0802B564+1, F_08035EEC + 0x95, 0x00000000, 0x00000000, 0x000016D0, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000016D1, F_0804923C+1, 0xFFFFFFFF
    .word F_0802BA8C+1, F_08035EEC + 0x139, 0x00000000, 0x00000000, 0x000016D2, F_08039320+1, 0xFFFFFFFF
    .word 0x00000000, F_08036058+1, 0x00000000, 0x00000000, 0x000016D4, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000016D5, F_080492B8+1, 0xFFFFFFFF
    .word 0x00000000, F_080360B0+1, 0x00000000, 0x00000000, 0x000016D6, F_080492B8 + 0x175, 0xFFFFFFFF
    .word 0x00000000, F_080360B0 + 0xD1, 0x00000000, F_080567E0+1, 0x000016D7, F_080494BC+1, 0xFFFFFFFF
    .word F_0802BB30+1, 0x00000000, 0x00000000, 0x00000000, 0x000016D8, F_0803DCE0+1, 0xFFFFFFFF
    .word 0x00000000, F_080360B0 + 0x149, 0x00000000, F_08051758+1, 0x000016D9, F_0804952C+1, 0xFFFFFFFF
    .word 0x00000000, F_0803624C+1, 0x00000000, 0x00000000, 0x000016DA, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000016DB, F_080495C4+1, 0xFFFFFFFF
    .word 0x00000000, F_0803624C + 0x69, 0x00000000, 0x00000000, 0x000016DC, F_0803A48C+1, 0xFFFFFFFF
    .word 0x00000000, F_0803624C + 0x159, 0x00000000, 0x00000000, 0x000016DE, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000016E0, F_08049680+1, 0x000001C0
    .word 0x00000000, F_0803624C + 0x181, 0x00000000, 0x00000000, 0x000016E1, F_080498BC+1, 0xFFFFFFFF
    .word F_0802A7CC+1, 0x00000000, 0x00000000, 0x00000000, 0x000016E2, F_0803EE78+1, 0x00010000
    .word 0x00000000, F_08033010+1, 0x00000000, 0x00000000, 0x000016E3, F_0803E400+1, 0xFFFFFFFF
    .word F_0802A7CC+1, 0x00000000, 0x00000000, F_080533F8+1, 0x000016E4, F_08049944+1, 0xFFFFFFFF
    .word 0x00000000, F_08035290+1, F_0802D6EC+1, 0x00000000, 0x000016F5, F_0803A20C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000016F6, F_0803FD30+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000016F7, F_08039320+1, 0xFFFFFFFF
    .word 0x00000000, F_08031824+1, 0x00000000, 0x00000000, 0x000016F8, F_08049944 + 0x12D, 0xFFFFFFFF
    .word 0x00000000, F_080318E4+1, 0x00000000, F_080568F4+1, 0x000016FA, F_08049B04+1, 0xFFFFFFFF
    .word 0x00000000, F_08034E70+1, 0x00000000, 0x00000000, 0x000016FB, F_08039320+1, 0xFFFFFFFF
    .word 0x00000000, F_08031824+1, 0x00000000, 0x00000000, 0x000016FD, F_08049B04 + 0x41, 0xFFFFFFFF
    .word 0x00000000, F_080317F8+1, 0x00000000, 0x00000000, 0x000016FE, F_08046864+1, 0x00000004
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001702, F_08038F70+1, 0xFFFFFFFF
    .word F_0802BB88+1, 0x00000000, F_0802D338+1, 0x00000000, 0x00001707, F_08049B04 + 0x209, 0xFFFFFFFF
    .word 0x00000000, F_08036428+1, F_0802E564+1, 0x00000000, 0x0000170B, F_08049D78+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000170C, F_08049EB0+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000170F, F_0804A05C+1, 0xFFFFFFFF
    .word F_0802BBF8+1, 0x00000000, 0x00000000, 0x00000000, 0x00001710, F_0804A0EC+1, 0xFFFFFFFF
    .word 0x00000000, F_080364A8+1, 0x00000000, 0x00000000, 0x00001711, F_0803D844+1, 0xFFFFFFFF
    .word F_0802A540+1, 0x00000000, 0x00000000, 0x00000000, 0x00001713, F_0803DCE0+1, 0xFFFFFFFF
    .word F_0802BCE4+1, F_08036508+1, F_0802E5E8+1, F_08051758+1, 0x00001714, F_0804A1A4+1, 0xFFFFFFFF
    .word 0x00000000, F_08036508 + 0x65, 0x00000000, F_08056A0C+1, 0x00001715, F_0803DCE0+1, 0xFFFFFFFF
    .word F_0802BDF0+1, F_08036508+1, F_0802E5E8+1, F_08051758+1, 0x00001716, CardSpecificEffectDispatcher+1, 0xFFFFFFFF
    .word 0x00000000, CardSpecificConditionCheck+1, 0x00000000, 0x00000000, 0x00001718, F_08041BD0 + 0x139, 0xFFFFFFFF
    .word F_0802BE6C+1, 0x00000000, 0x00000000, F_08056B1C+1, 0x0000171A, F_0803B424+1, 0xFFFFFFFF
    .word F_0802A218+1, 0x00000000, 0x00000000, F_080525C8+1, 0x0000171B, F_0804A228+1, 0x00010000
    .word 0x00000000, F_080365C8+1, 0x00000000, 0x00000000, 0x0000171C, F_0804A4A4+1, 0xFFFFFFFF
    .word 0x00000000, F_08036660+1, 0x00000000, 0x00000000, 0x0000171D, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000171E, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000171F, F_0804A520+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, F_08056B1C + 0xBD, 0x00001720, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001721, F_0803E5EC+1, 0xFFFFFFFF
    .word 0x00000000, F_08032640+1, 0x00000000, 0x00000000, 0x0000172A, F_0804A598+1, 0x00080000
    .word F_0802A540+1, F_08034DB8+1, 0x00000000, 0x00000000, 0x0000172B, F_0803CA6C+1, 0x00080000
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000172C, F_08039460+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000172F, F_08043EE8+1, 0xFFFFFFFF
    .word 0x00000000, F_080317F8+1, 0x00000000, 0x00000000, 0x00001738, F_0804A598 + 0x185, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000174A, F_08049D78+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000174B, F_08049D78+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000174C, F_0803C168+1, 0xFFFFFFFF
    .word F_0802B564+1, F_08031FD0+1, 0x00000000, F_08055FE8 + 0x9D, 0x0000174D, CardEffectHandlerAtkDefChange24cards+1, 0x00000040
    .word F_0802A218+1, 0x00000000, 0x00000000, F_080525C8+1, 0x0000174E, F_0803A48C+1, 0x00080000
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001752, F_0804A8D4+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001754, F_0803F8B4+1, 0xFFFFFFFF
    .word F_0802A3D4+1, F_080366A0+1, F_0802E734+1, 0x00000000, 0x00001757, F_08043234 + 0x1F1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001758, F_0804A96C+1, 0xFFFFFFFF
    .word F_080295E4+1, F_0803675C+1, F_0802E8D4+1, 0x00000000, 0x0000175A, F_0803A20C+1, 0xFFFFFFFF
    .word 0x00000000, F_0803196C+1, 0x00000000, F_08056CE4+1, 0x0000175B, F_0804A96C + 0xE9, 0xFFFFFFFF
    .word F_080295E4+1, F_0803675C + 0xBD, 0x00000000, 0x00000000, 0x0000175C, F_0804AAD8+1, 0xFFFFFFFF
    .word 0x00000000, F_0803196C+1, F_0802D338+1, 0x00000000, 0x0000175E, F_08039FF4+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000175F, F_0804AD1C+1, 0xFFFFFFFF
    .word F_0802A7CC+1, F_0803675C + 0xE9, 0x00000000, 0x00000000, 0x00001761, F_0803A48C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001762, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001764, F_0804ADAC+1, 0xFFFFFFFF
    .word F_0802BE6C + 0x55, F_0803675C + 0x14D, F_0802E8D4+1, 0x00000000, 0x00001767, F_0804ADAC + 0x11D, 0xFFFFFFFF
    .word F_0802BE6C + 0xC5, 0x00000000, 0x00000000, 0x00000000, 0x00001768, F_0804AF2C+1, 0xFFFFFFFF
    .word F_0802BFA0+1, EffectActivationGatekeeper+1, 0x00000000, F_08056ED4+1, 0x00001769, F_0804B09C+1, 0xFFFFFFFF
    .word 0x00000000, F_08036978+1, 0x00000000, 0x00000000, 0x0000176A, F_08042A30+1, 0x00010000
    .word 0x00000000, F_08033010+1, 0x00000000, 0x00000000, 0x0000176B, F_0803E5EC+1, 0xFFFFFFFF
    .word 0x00000000, F_08032640+1, 0x00000000, 0x00000000, 0x00001770, F_0803A48C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001773, CardEffectHandlerAtkDefChange24cards+1, 0xFFFFFFFF
    .word F_0802BFA0 + 0xC5, 0x00000000, 0x00000000, F_080525C8+1, 0x00001775, F_0804B268+1, 0x00000004
    .word 0x00000000, F_08036978 + 0xB5, F_0802D6EC+1, 0x00000000, 0x00001776, F_08039320+1, 0xFFFFFFFF
    .word 0x00000000, F_08031824+1, 0x00000000, F_08056FBC+1, 0x00001788, F_0804B2E8+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000178A, F_0804B2E8 + 0x1D1, 0xFFFFFFFF
    .word 0x00000000, F_080318E4+1, 0x00000000, 0x00000000, 0x0000178C, F_0804B2E8 + 0x1D1, 0xFFFFFFFF
    .word 0x00000000, F_080318E4+1, 0x00000000, 0x00000000, 0x0000178E, F_080452EC+1, 0xFFFFFFFF
    .word F_0802C0C0+1, 0x00000000, 0x00000000, F_080570D4+1, 0x0000178F, F_0804B610+1, 0xFFFFFFFF
    .word 0x00000000, F_08031FD0+1, 0x00000000, 0x00000000, 0x00001792, F_08049D78+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001795, F_0803DCE0+1, 0xFFFFFFFF
    .word 0x00000000, F_08032578+1, 0x00000000, F_080571F0+1, 0x0000179A, CardEffectHandlerAtkDefChange24cards+1, 0xFFFFFFFF
    .word F_0802A218+1, 0x00000000, 0x00000000, F_080525C8+1, 0x0000179B, F_08038F70+1, 0xFFFFFFFF
    .word 0x00000000, F_0803196C+1, F_0802D338+1, 0x00000000, 0x0000179E, F_0803B820+1, 0xFFFFFFFF
    .word F_0802AE48+1, F_08032CE4+1, F_0802DA7C+1, 0x00000000, 0x0000179F, F_0804B700+1, 0xFFFFFFFF
    .word F_0802C13C+1, F_08036AD0+1, 0x00000000, F_080573B8+1, 0x000017A2, F_0804B7E8+1, 0xFFFFFFFF
    .word 0x00000000, F_080318E4+1, 0x00000000, F_08057480+1, 0x000017A5, F_0804B850+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000017A8, F_0804B978+1, 0xFFFFFFFF
    .word F_0802C1F4+1, F_08036AD0 + 0x39, 0x00000000, 0x00000000, 0x000017A9, F_0803BB04+1, 0xFFFFFFFF
    .word F_0802A3D4+1, F_08034230 + 0xBD, 0x00000000, 0x00000000, 0x000017AF, F_0804BA74+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000017B4, F_0804BA74 + 0x455, 0xFFFFFFFF
    .word F_0802AC78+1, F_08036AD0 + 0xE9, 0x00000000, 0x00000000, 0x000017B5, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000017B6, F_0804BF5C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, F_08051758+1, 0x000017B7, F_08040E30+1, 0xFFFFFFFF
    .word 0x00000000, F_08032578+1, 0x00000000, F_08051758+1, 0x000017BF, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000017C5, F_0803DCE0+1, 0xFFFFFFFF
    .word 0x00000000, F_08036C1C+1, 0x00000000, F_08057560+1, 0x000017C7, F_0804BFE4+1, 0x00002000
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000017C8, F_0804BFE4+1, 0x00002000
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000017C9, F_0804BFE4 + 0xD1, 0x00001100
    .word 0x00000000, F_08036CA4+1, 0x00000000, 0x00000000, 0x000017CA, F_0804BFE4 + 0x33D, 0x00100000
    .word 0x00000000, F_08036D08+1, 0x00000000, 0x00000000, 0x000017D5, F_0804C480+1, 0xFFFFFFFF
    .word 0x00000000, F_08036D80+1, F_0802EA74+1, F_080577BC+1, 0x000017D6, F_0804C544+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000017DD, F_0804C544 + 0x31, 0xFFFFFFFF
    .word 0x00000000, F_08036E34+1, F_0802EAA4+1, 0x00000000, 0x000017DF, F_0804C65C+1, 0x00020000
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000017E1, F_08038F70+1, 0xFFFFFFFF
    .word F_0802C2B8+1, F_08035E50+1, F_0802D338+1, 0x00000000, 0x000017E2, F_0803AAF8+1, 0x00000040
    .word F_0802A670+1, 0x00000000, 0x00000000, StateMachineEffectResolution+1, 0x000017E5, F_0803FD30+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000017E6, F_0803FD30+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000017EC, F_0803B5F4+1, 0xFFFFFFFF
    .word F_0802A218+1, 0x00000000, 0x00000000, F_08052998+1, 0x000017EE, F_0804C6F8+1, 0xFFFFFFFF
    .word 0x00000000, F_08036E34 + 0x12D, 0x00000000, F_08057A0C+1, 0x000017F1, F_0804C7C0+1, 0xFFFFFFFF
    .word F_0802C354+1, F_08034B14+1, 0x00000000, F_08057A0C + 0x28D, 0x000017F2, F_0804C7C0 + 0x49, 0xFFFFFFFF
    .word F_0802A7CC+1, 0x00000000, 0x00000000, 0x00000000, 0x000017F3, F_0804C7C0 + 0x1C5, 0xFFFFFFFF
    .word 0x00000000, F_08036E34 + 0x18D, 0x00000000, 0x00000000, 0x000017F6, F_0804CA1C+1, 0xFFFFFFFF
    .word F_0802C3E0+1, F_08036E34 + 0x1E9, 0x00000000, F_08057E10+1, 0x000017F7, F_0804CA84+1, 0xFFFFFFFF
    .word 0x00000000, F_08034B14+1, 0x00000000, F_080558AC+1, 0x000017FA, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x000017FB, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x000017FE, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000017FF, F_0803A93C+1, 0xFFFFFFFF
    .word F_0802C464+1, 0x00000000, 0x00000000, F_08057EE8+1, 0x00001801, F_0804CAE0+1, 0xFFFFFFFF
    .word 0x00000000, F_08036E34 + 0x215, 0x00000000, 0x00000000, 0x00001804, F_0803A48C+1, 0xFFFFFFFF
    .word 0x00000000, F_08036E34 + 0x249, 0x00000000, 0x00000000, 0x00001807, F_0804CB9C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001809, F_08043EE8+1, 0xFFFFFFFF
    .word 0x00000000, F_080317F8+1, 0x00000000, 0x00000000, 0x0000180B, F_0804CB9C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000180C, F_0804CB9C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000180E, F_0804CDB4+1, 0xFFFFFFFF
    .word F_0802C508+1, F_080370A8+1, F_0802EAC0+1, 0x00000000, 0x00001820, F_0804CE64+1, 0xFFFFFFFF
    .word 0x00000000, F_080370F8+1, 0x00000000, F_08051758+1, 0x00001821, F_0804CF58+1, 0xFFFFFFFF
    .word 0x00000000, F_0803711C+1, F_0802D840+1, 0x00000000, 0x00001828, F_08048C2C + 0x95, 0x00004000
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001829, F_0804D030+1, 0x00040000
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000182C, F_0804D094+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000182E, F_0804D124+1, 0x00000040
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001839, F_0804D1E8+1, 0xFFFFFFFF
    .word 0x00000000, F_08031824+1, 0x00000000, 0x00000000, 0x0000183A, F_0803E5EC+1, 0xFFFFFFFF
    .word 0x00000000, F_080371E4+1, 0x00000000, F_0802D840+1, 0x0000183B, F_0804A520+1, 0xFFFFFFFF
    .word 0x00000000, F_08031FD0+1, 0x00000000, F_08056B1C + 0xBD, 0x0000183C, F_08044354+1, 0x00100000
    .word 0x00000000, F_08034770 + 0x29, 0x00000000, 0x00000000, 0x0000183D, F_0804D29C+1, 0x00004000
    .word 0x00000000, F_08037268+1, 0x00000000, 0x00000000, 0x0000183F, F_0804D3D8+1, 0xFFFFFFFF
    .word F_0802C5E0+1, 0x00000000, 0x00000000, F_08057FBC+1, 0x00001843, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001844, F_0804D3FC+1, 0xFFFFFFFF
    .word F_0802A218+1, F_08032CE4+1, F_0802DA7C+1, F_080525C8+1, 0x00001845, F_08039058+1, 0xFFFFFFFF
    .word 0x00000000, F_08037314+1, F_0802DA7C+1, F_08051758+1, 0x00001848, F_0803B820+1, 0xFFFFFFFF
    .word F_0802C5E0 + 0x31, F_08032CE4+1, F_0802DA7C+1, 0x00000000, 0x00001849, F_0803E5EC+1, 0xFFFFFFFF
    .word 0x00000000, F_08037338+1, F_0802DA7C+1, 0x00000000, 0x0000184C, F_0803912C+1, 0xFFFFFFFF
    .word 0x00000000, F_08031A0C+1, 0x00000000, 0x00000000, 0x0000184E, F_0804D3FC + 0xFD, 0xFFFFFFFF
    .word 0x00000000, F_080374E4+1, 0x00000000, 0x00000000, 0x0000184F, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001851, F_0803F268+1, 0xFFFFFFFF
    .word F_0802C5E0 + 0xA1, F_08032CE4+1, F_0802DA7C+1, 0x00000000, 0x00001855, F_08038F70+1, 0xFFFFFFFF
    .word F_0802C708+1, F_080374E4 + 0xD9, F_0802D338+1, 0x00000000, 0x0000185F, CardEffectHandlerAtkDefChange24cards+1, 0x00000040
    .word F_0802C788+1, 0x00000000, 0x00000000, F_08057FDC+1, 0x00001862, F_0804D8BC+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001867, F_0803FD30+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001868, CardEffectHandlerAtkDefChange24cards+1, 0xFFFFFFFF
    .word F_080295E4+1, 0x00000000, 0x00000000, F_08051CF8+1, 0x00001869, F_0804D948+1, 0x00004000
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000186A, F_0804D984+1, 0xFFFFFFFF
    .word F_0802C808+1, 0x00000000, 0x00000000, F_080580E0+1, 0x0000186B, CardEffectHandlerAtkDefChange24cards+1, 0x00008000
    .word F_080295E4+1, 0x00000000, 0x00000000, F_08051CF8+1, 0x0000186E, F_0804D9FC+1, 0xFFFFFFFF
    .word F_0802B38C+1, F_08034E70+1, 0x00000000, F_08055A30+1, 0x0000186F, F_0804D9FC + 0x41, 0xFFFFFFFF
    .word 0x00000000, F_08031FD0+1, 0x00000000, 0x00000000, 0x00001878, F_0804D9FC + 0xC1, 0xFFFFFFFF
    .word F_0802A218+1, F_08031FD0+1, 0x00000000, 0x00000000, 0x0000187A, F_0804D3FC+1, 0xFFFFFFFF
    .word 0x00000000, F_08037314+1, F_0802DA7C+1, F_08051758+1, 0x0000187B, CardEffectHandlerNoEffect+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000187D, F_0804DCD8+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000187E, F_0803DCE0+1, 0xFFFFFFFF
    .word F_0802C898+1, F_08032578+1, F_0802EB7C+1, F_08051758+1, 0x00001880, F_08040E30+1, 0xFFFFFFFF
    .word 0x00000000, F_08033944+1, F_0802D6EC+1, F_08051758+1, 0x00001881, F_08040E30+1, 0xFFFFFFFF
    .word 0x00000000, F_08033944+1, F_0802D6EC+1, F_08051758+1, 0x00001882, F_0804DD4C+1, 0xFFFFFFFF
    .word F_0802C920 + 0x115, 0x00000000, 0x00000000, 0x00000000, 0x00001886, F_0804DDC0+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001887, F_0804D3FC+1, 0xFFFFFFFF
    .word F_0802C920+1, F_08032CE4+1, F_0802DA7C+1, F_08058280+1, 0x00001888, F_0804DDF4+1, 0xFFFFFFFF
    .word 0x00000000, F_08031824+1, 0x00000000, 0x00000000, 0x0000188A, F_0804DFAC+1, 0xFFFFFFFF
    .word F_0802AC78+1, 0x00000000, 0x00000000, F_08053C0C+1, 0x0000188B, F_0804E074+1, 0xFFFFFFFF
    .word 0x00000000, F_080374E4 + 0x15D, 0x00000000, 0x00000000, 0x0000188C, F_0804E0C4+1, 0xFFFFFFFF
    .word 0x00000000, F_08037678+1, F_0802EC38+1, 0x00000000, 0x0000188D, F_0804889C+1, 0xFFFFFFFF
    .word F_0802B564+1, F_08037858+1, F_0802ED5C+1, 0x00000000, 0x00001893, F_0803E400+1, 0xFFFFFFFF
    .word F_0802CAAC+1, F_08037858 + 0x79, 0x00000000, F_08058280 + 0xB9, 0x0000189A, F_0804E328+1, 0xFFFFFFFF
    .word 0x00000000, F_080378F0+1, F_0802D840+1, 0x00000000, 0x000018AA, F_0804E404+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000018AE, F_0804D8BC+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000018B3, F_08045DBC+1, 0xFFFFFFFF
    .word 0x00000000, F_08034DE8+1, 0x00000000, 0x00000000, 0x000018B7, F_0803A48C+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000018BA, F_0804D9FC+1, 0xFFFFFFFF
    .word F_0802B38C+1, F_08034E70+1, 0x00000000, F_08055A30+1, 0x000018BB, F_08045E58+1, 0xFFFFFFFF
    .word F_0802B38C+1, F_08034E70+1, 0x00000000, F_08055A30+1, 0x000018BE, CardEffectHandlerAtkDefChange24cards+1, 0xFFFFFFFF
    .word F_0802BFA0 + 0xC5, 0x00000000, 0x00000000, F_080525C8+1, 0x000018C5, F_0804E438+1, 0xFFFFFFFF
    .word F_0802CAAC + 0x75, F_080379BC+1, F_0802ED5C + 0x159, 0x00000000, 0x000018C6, F_0803EB98+1, 0xFFFFFFFF
    .word F_080295E4+1, F_08037A44+1, F_0802EFAC+1, F_08052BE0+1, 0x000018C8, F_08049D78+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000018C9, F_0804E490+1, 0xFFFFFFFF
    .word F_0802CB88+1, F_08032CE4+1, F_0802DA7C+1, F_080525C8+1, 0x000018CC, F_08040E30+1, 0xFFFFFFFF
    .word 0x00000000, F_08033944+1, F_0802D6EC+1, F_08051758+1, 0x000018CD, F_0804E490 + 0x4D, 0xFFFFFFFF
    .word 0x00000000, F_08037B28+1, 0x00000000, 0x00000000, 0x000018CE, CardSpecificEffectDispatcher+1, 0xFFFFFFFF
    .word 0x00000000, CardSpecificConditionCheck+1, 0x00000000, 0x00000000, 0x000018CF, CardSpecificEffectDispatcher+1, 0xFFFFFFFF
    .word 0x00000000, CardSpecificConditionCheck+1, 0x00000000, 0x00000000, 0x000018D0, CardEffectHandlerCommon33cards+1, 0xFFFFFFFF
    .word F_080296D0+1, 0x00000000, 0x00000000, F_08051F10+1, 0x000018D4, F_0803DCE0+1, 0x00004000
    .word 0x00000000, F_08037B28 + 0x91, 0x00000000, F_08051758+1, 0x000018D6, F_0804E520+1, 0xFFFFFFFF
    .word F_0802CC50+1, 0x00000000, 0x00000000, 0x00000000, 0x000018D7, F_0803A48C+1, 0x00004000
    .word 0x00000000, F_08037B28 + 0x101, 0x00000000, 0x00000000, 0x000018D8, F_0804E5A8+1, 0x00000100
    .word 0x00000000, F_08037C4C+1, 0x00000000, 0x00000000, 0x000018DA, F_0804E664+1, 0xFFFFFFFF
    .word 0x00000000, F_08037CAC+1, F_0802F124+1, 0x00000000, 0x000018DC, F_0804E6A0+1, 0x00000100
    .word 0x00000000, F_08037CD0+1, 0x00000000, 0x00000000, 0x000018DD, F_0803E5EC+1, 0xFFFFFFFF
    .word 0x00000000, F_08032640+1, 0x00000000, 0x00000000, 0x000018DE, F_0803E5EC+1, 0xFFFFFFFF
    .word 0x00000000, F_08032640+1, 0x00000000, 0x00000000, 0x000018E8, F_0804E738+1, 0xFFFFFFFF
    .word 0x00000000, F_08036428+1, F_0802E564+1, 0x00000000, 0x000018F0, F_0804E824+1, 0xFFFFFFFF
    .word F_0802CCD4+1, F_08031FD0+1, 0x00000000, 0x00000000, 0x000018F3, F_0804A8D4+1, 0x00020000
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000018F4, F_0803FD30+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x000018F7, F_0804E824 + 0x185, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, F_08058410+1, 0x000018F9, F_0804EA2C+1, 0xFFFFFFFF
    .word 0x00000000, F_08037D38+1, 0x00000000, 0x00000000, 0x000018FE, F_0804EB18+1, 0xFFFFFFFF
    .word 0x00000000, EffectTargetingDispatch+1, 0x00000000, 0x00000000, 0x000018FF, F_08039FF4+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001906, F_0804EB18 + 0x125, 0xFFFFFFFF
    .word F_0802CCD4 + 0x75, F_08037D38 + 0x91, F_0802D840+1, 0x00000000, 0x00001907, F_0804ECF0+1, 0xFFFFFFFF
    .word F_0802CDB4+1, F_08037E34+1, F_0802F200+1, 0x00000000, 0x00001908, F_0804ECF0 + 0x189, 0xFFFFFFFF
    .word 0x00000000, F_08037FE0+1, 0x00000000, 0x00000000, 0x00001909, F_0804ECF0 + 0x3FD, 0xFFFFFFFF
    .word F_0802CE3C+1, 0x00000000, 0x00000000, F_08058640+1, 0x00001913, F_0804ECF0 + 0x4A5, 0xFFFFFFFF
    .word F_0802CED0+1, F_08031FD0+1, 0x00000000, F_08058710+1, 0x00001914, F_0803A48C+1, 0x00004000
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001916, F_0804F1D0+1, 0xFFFFFFFF
    .word F_080619A8+1, F_080380D4+1, 0x00000000, F_08058710 + 0xB9, 0x00001917, CardEffectHandlerDraw11cards+1, 0xFFFFFFFF
    .word F_080619A8+1, F_08061A10+1, 0x00000000, F_08051F10+1, 0x00001918, F_0804F24C+1, 0x00000040
    .word 0x00000000, F_08032578+1, 0x00000000, 0x00000000, 0x00001919, F_0804F24C + 0x215, 0x00004000
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000191A, F_0804EA2C+1, 0x00004000
    .word 0x00000000, F_08031824+1, 0x00000000, 0x00000000, 0x0000191D, F_08043234 + 0x1F1, 0x00000004
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x0000191E, F_0803DCE0+1, 0xFFFFFFFF
    .word 0x00000000, F_08038144+1, F_0802EFAC+1, F_08051758+1, 0x0000191F, F_0804E824 + 0x185, 0xFFFFFFFF
    .word 0x00000000, F_08038220+1, 0x00000000, F_08058410+1, 0x00001920, EffectDispatchCondition+1, 0xFFFFFFFF
    .word 0x00000000, EffectConditionDispatch+1, 0x00000000, 0x00000000, 0x00001921, EffectDispatchCondition+1, 0xFFFFFFFF
    .word 0x00000000, EffectConditionDispatch+1, 0x00000000, 0x00000000, 0x00001922, F_0804F714+1, 0xFFFFFFFF
    .word F_0802CF44+1, F_08035290+1, F_0802D6EC+1, 0x00000000, 0x00001923, F_0804889C+1, 0xFFFFFFFF
    .word F_0802B564+1, F_08038220 + 0xAD, 0x00000000, 0x00000000, 0x00001924, F_0804F60C+1, 0xFFFFFFFF
    .word 0x00000000, F_08038358+1, 0x00000000, 0x00000000, 0x00001926, F_0804F80C+1, 0xFFFFFFFF
    .word 0x00000000, F_08038358 + 0x9D, 0x00000000, 0x00000000, 0x00001927, F_08040E30+1, 0xFFFFFFFF
    .word 0x00000000, F_08038424+1, F_0802F200 + 0x2BD, F_080588C0+1, 0x00001928, F_0803F4A0+1, 0xFFFFFFFF
    .word 0x00000000, F_080384E0+1, F_0802F200 + 0x2BD, 0x00000000, 0x00001929, F_08038F70+1, 0xFFFFFFFF
    .word 0x00000000, F_08038568+1, F_0802F200 + 0x2BD, 0x00000000, 0x0000192A, F_0804D3FC+1, 0xFFFFFFFF
    .word F_0802C920+1, F_08038568 + 0x59, F_0802F200 + 0x2BD, F_08058280+1, 0x0000192B, F_0804F8D4+1, 0xFFFFFFFF
    .word F_0802CFE4+1, F_08038618+1, 0x00000000, F_080589F8+1, 0x0000192C, F_0803A48C+1, 0xFFFFFFFF
    .word 0x00000000, F_08038358 + 0x9D, 0x00000000, 0x00000000, 0x0000192D, F_0803E400+1, 0xFFFFFFFF
    .word F_0802A7CC+1, F_08032CE4+1, F_0802DA7C+1, F_080533F8+1, 0x0000192E, F_0804F9B8+1, 0x00000200
    .word F_0802AC78+1, F_080341C4+1, 0x00000000, 0x00000000, 0x0000192F, F_0804FA94+1, 0xFFFFFFFF
    .word 0x00000000, F_0803865C+1, 0x00000000, 0x00000000, 0x00001939, F_0803FD30+1, 0xFFFFFFFF
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00001943, F_08049D78+1, 0xFFFFFFFF
    .word 0, 0, 0, 0   @ end of table
    .include "union_partners.S"       @ generated by tools/format_card_tables.py (card.json "union_partners")
D_097DFED8:
    .word F_08061F14+1, StateMachineDuelPhases+1, F_080626DC+1, F_08062E78+1, F_08063358+1, F_08063548+1, F_0806359C+1
    .word F_08063AE0+1, F_08063B18+1, 0x00000000
D_097DFF00:
    .word F_08066B24+1, F_080674DC+1, F_08067E60+1, F_08069334+1, F_0806948C+1, F_08069E3E + 0x13, 0x00000000
    .include "contact_fusions.S"      @ generated by tools/format_card_tables.py (card.json "contact_fusion")
    .include "ai_groups_pre.S"        @ auto-generated by tools/format_ai_groups.py from src/data/ai_groups/
    .include "ai_special_bank.S"      @ generated by tools/format_card_tables.py (card.json "ai")
    .include "decks_story2.S"         @ auto-generated by tools/format_decks.py from src/data/decks/story/
    .include "ai_groups_post.S"       @ auto-generated by tools/format_ai_groups.py from src/data/ai_groups/
    .word 0x184F162A   @ unknown
tribute_prompts:   @ _F_08077544
    .word str_you_must_offer_1_monster_to_summon_this, str_you_must_offer_2_monsters_to_summon_this
    .word str_select_1st_monster_to_offer_as_a_tribute, str_select_2nd_monster_to_offer_as_a_tribute
    .word str_select_monster_to_offer_as_a_tribute
    .include "decks.S"                @ auto-generated by tools/format_decks.py from src/data/decks/
    .include "field_stamps.S"   @ 0x17EC6F0; generated by tools/format_field_stamps.py
D_097ED9D4:
    .word 0x00D900D2, 0x00E500DE, 0x000000EA, 0x00000000
    .word F_080B056C+1, F_08087780+1, F_080B06CC+1, F_080B06F4+1
    .word 0x00000000   @ end of table
table_17ED9F8:   @ 14 bytes read by index (_F_08092210); meaning not traced
    .byte 0, 5, 4, 2, 6, 4, 6, 5, 6, 5, 4, 5, 4, 6
    .balign 4
room_interaction_texts:   @ 12 text pool strings (no direct literal reference)
    .word text_101, text_102, text_103, text_104, text_105, text_106
    .word text_107, text_108, text_109, text_110, text_111, text_112
D_097EDA38:
    .word RoomUiInit+1, RoomScriptExecutor+1, RoomUiUpdate+1, RoomUiUpdate + 0x81
    .word RoomUiUpdate + 0xD1, RoomUiUpdate + 0x19D, RoomUiUpdate + 0x1DD, 0x00000000
D_097EDA58:
    .word RoomUiInit+1, F_0809E780+1, RoomUiUpdate + 0x81, ShowBedtimeThought+1
    .word F_0809E95C+1, F_0809E95C + 0x12D, RenderRoomMenu+1, RenderRoomMenu + 0x1C1
    .word RenderRoomMenu + 0x1E5, RoomMenuInputHandler+1, F_0809F3DC+1, F_0809F48C+1
    .word F_0809F594+1, F_0809F594 + 0xF9, F_0809F960+1, F_0809F960 + 0x12D
    .word ShowBedtimeThought+1, F_0809E468+1, F_0809E468 + 0x39, F_0809E780+1
    .word RoomUiUpdate + 0x81, ShowBedtimeThought+1, ShowMorningThought+1
    .word ShowMorningThought + 0xBD, 0x00000000   @ (a Thumb entry inside a function file), end of table
D_097EDABC:
    .word ShowMorningThought + 0x189, ShowMorningThought + 0x199, ShowMorningThought + 0x1A9, 0x00000000
D_097EDACC:
    .word text_57, text_56, 0x00000000, 0x00000000
    .word text_55, text_57, text_56, 0x00000000
    .word text_55, text_57, text_56, text_61
D_097EDAFC:
    .word RoomHandlerSlot0+1, RoomHandlerSlot1+1, RoomHandlerSlot2+1, RoomHandlerSlot3+1
    .word RoomHandlerSlot4+1, RoomHandlerSlot5+1, RoomHandlerSlot5 + 0x1ED, RoomHandlerSlot5 + 0x2CD
    .word RoomHandlerSlot8+1, F_080A7558+1, F_080A7588+1, F_080A760C+1
    .word F_080A7828+1, F_080A7A0C+1, F_080A7AE8+1, F_080A7B28+1
    .word F_080A7B5C+1, 0x00000000
D_097EDB44:
    .word 0x00000000, 0x003768B0
D_097EDB4C:
    .word F_080A88AC+1, F_080A88FC+1, F_080A9458+1, F_080A947C+1
    .word F_080A94DC+1
    .word 0   @ end of table
    .include "types_ptr_table_ui.S"     @ generated by tools/format_types.py (120 entries @ 0x17EDB64)
table_17EDD44:   @ 2 u16 (_F_080A95EC); meaning not traced
    .hword 0x836E, 0x82CD
table_17EDD48:   @ 6 u16 (_F_080A962C); meaning not traced
    .hword 0x835E, 0x8354, 0x834A, 0x82BD, 0x82B3, 0x82A9
table_17EDD54:   @ 14 u16 (_F_080AE0C0, a BGR555 color pulse); meaning not traced
    .hword 0x00F1, 0x01B4, 0x0678, 0x073C, 0x0BFF, 0x23FF, 0x3BFF, 0x53FF
    .hword 0x3BFF, 0x23FF, 0x0BFF, 0x073C, 0x0678, 0x01B4
table_17EDD70:   @ 13 u16 (_F_080AE5A8); meaning not traced
    .hword 0x0020, 0x0048, 0x0058, 0x0048, 0x0030, 0x0028, 0x0038, 0x0030
    .hword 0x0030, 0x0030, 0x0048, 0x0048, 0x0050
table_17EDD8A:   @ 21 u16 (_F_080AE5A8); meaning not traced
    .hword 0x0058, 0x0028, 0x0030, 0x0030, 0x0028, 0x0050, 0x0030, 0x0050
    .hword 0x0048, 0x0028, 0x0030, 0x0048, 0x0048, 0x0028, 0x0040, 0x0028
    .hword 0x0050, 0x0040, 0x0058, 0x0060, 0x0038
D_097EDDB4:
    .word 0x00480020, 0x00500040
D_097EDDBC:
    .word 0x00300038, 0x00380038, 0x00280040, 0x00280040
    .word 0x00280030, 0x00480048, 0x00480040
D_097EDDD8:
    .word F_080B056C+1, CardSelectionScreenMainLoop+1, F_080B06CC+1, F_080B06F4+1
    .word 0x00000000
D_097EDDEC:
    .word F_080B056C+1, CardSelectionScreenMainLoop+1, F_080B06CC+1, F_080B06F4+1
    .word 0x00000000
D_097EDE00:
    .word F_080B056C+1, CardSelectionScreenMainLoop+1, F_080B06CC+1, F_080B06F4+1
unknown_17EDE10:   @ _F_080B0D7C reads from +4
    .word 0x00000000, 0x00000004, 0x00400000, 0x00400901, 0x0040A020, 0x0040A921, 0x00000004, 0x00001100
    .word 0x40001801, 0x80009120, 0x00409821, 0x00000004, 0x00002200, 0x40002701, 0x80008220, 0x00408721
    .include "related_cards.S"        @ 0x17EDE50; generated by tools/format_card_tables.py (card.json "related_cards", "ritual_spell")
D_097EF8AC:
    .word F_080B708C+1, F_080B70B0+1, F_080B70E4+1, F_080B70E4 + 0x39
    .word F_080B70E4 + 0x71, F_080B7188+1, F_080B71BC+1, F_080B71F0 + 0x39
    .word F_080B71F0+1, F_080B7264+1, F_080B71F0 + 0x71, F_080B729C+1
table_17EF8DC:   @ 3 groups of 5 four-byte entries, indexed by _F_080B7790; meaning not traced
    .byte 0x04, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x03, 0x00, 0x40, 0x20, 0x10, 0x00, 0x80, 0x21, 0x13, 0x40, 0x00
    .byte 0x04, 0x00, 0x00, 0x00, 0x00, 0x11, 0x00, 0x00, 0x01, 0x12, 0x00, 0x40, 0x40, 0x81, 0x00, 0x00, 0x41, 0x82, 0x00, 0x40
    .byte 0x04, 0x00, 0x00, 0x00, 0x00, 0x22, 0x00, 0x00, 0x02, 0x29, 0x00, 0x00, 0x40, 0x72, 0x00, 0x00, 0x42, 0x79, 0x00, 0x00
deck_screen_records:   @ 72 bytes each: u8 flags, Shift-JIS name (67 bytes, zero-padded), handler (_F_080B7F48, _F_080B7DEC)
    .byte 0x08
    .sjis "チュートリアル"
    .space 52
    .word F_080BB5C8+1
    .byte 0x00
    .sjis "デッキ編集画面"
    .space 52
    .word F_080B0864+1
    .byte 0x00
    .sjis "デッキ入れ替え"
    .space 52
    .word F_080B08FC+1
    .byte 0x00
    .sjis "カード選択画面"
    .space 52
    .word F_080B08B0+1
D_097EFA38:
    .word F_080B7DEC+1, F_080B7F24+1, F_080B7FE8+1, F_080B80F8+1
    .word F_080B811C+1, 0x00000000, F_080B8150+1
    .include "deck_edit_boxes.S"   @ 0x17EFA54; generated by tools/format_deck_edit_boxes.py
    .include "help_texts_table.S"   @ 0x17EFB0C; generated by tools/format_help_texts.py
    .include "tutorial.S"   @ 0x17EFDBC; generated by tools/format_tutorial.py
    @ the shop pack directory stores pointers as {offset from shop_pack_base,
    @ 0x097F}: the base must stay at file 0x17F0000 (inside the tutorial data)
    .set shop_pack_base, tutorial_hand_positions + (0x17F0000 - 0x17EFDBC)
D_097F0BB4:
    .word F_080B056C+1, F_080BB4F4+1, F_080B06CC+1, F_080B06F4+1
    .word 0   @ end of table
    .include "roster_en_tables.S"     @ auto-generated by tools/format_characters.py from src/data/characters.json
    .word 0   @ end of table
    .include "location_title_ptrs.S"
rank_titles:   @ getRankTitle; entry 0 = the first system string
    .word system_strings
    .word rank_title_king_of_games
    .word rank_title_prince_of_games
    .word rank_title_celebrity_duelist
    .word rank_title_elite_duelist
    .word rank_title_honored_duelist
    .word rank_title_shrewd_duelist
    .word rank_title_superior_duelist
    .word rank_title_calm_duelist
    .word rank_title_fiery_duelist
    .word rank_title_average_duelist
    .word rank_title_novice_duelist
    .word rank_title_apprentice_duelist
    .word rank_title_dropout_boy
    .include "location_short_title_ptrs.S"
D_097F0D94:
    .word table_17D738C + 0xC
D_097F0D98:
    .word F_080BBDD8+1, FormatTextProcessor+1, F_080BCB84+1, F_080BCCB4+1
    .word F_080BCE78+1, F_080BCF3C+1, F_080BD0E4+1, F_080BD19C+1
    .word F_080BD20C+1, F_080BD358+1
    .word 0x00000000   @ end of table
thresholds_17F0DC4:   @ _F_080BD89C compares a value against entry n (meaning not traced)
    .hword 112, 450, 1800, 16200
    .include "pack_data.S"            @ auto-generated by tools/format_shop.py from src/data/shop.json
    .include "shop_string_offsets.S"   @ 0x17F2B44; generated by tools/format_shop.py
D_097F2D84:   @ u16 per index, read by _F_080BE55C (meaning unknown)
    .hword 1, 0, 0, 0, 0, 0, 2, 0
    .include "banlist.S"   @ 0x17F2D94; generated by tools/format_card_tables.py (card.json "banlist")
D_097F2F8C:   @ u16 per index, read by _F_080C0B00 (meaning unknown)
    .hword 64, 96, 40, 0
    .include "pda_mails.S"   @ 0x17F2F94; generated by tools/format_pda_mails.py
    .include "roster_en_duel_reply_ptrs.S"   @ 0x17F31EC; generated by tools/format_characters.py
table_17F322C:   @ _F_080C29F4, _F_080C2D40, _F_080C2E00, _F_080C3140; meaning not traced
    .word 0x00000001, 0x00000002, 0x00000003, 0x00000004, 0x00000005, 0x00000007, 0x00000006
table_17F3248:   @ _F_080C2BD0; meaning not traced
    .word 0x2D001E16, 0x2D2C3C16, 0x00160F2C, 0x1E160F00, 0x3C162D00, 0x0F2C2D2C, 0x070B0016, 0x2D001E16
    .word 0x2D2C3C16, 0x00160F2C, 0x1E160016, 0x3C162D00, 0x0F2C2D2C, 0x07210721, 0x2D001E16, 0x2D2C3C16
    .word 0x0F2C0F2C, 0x1E160F2C, 0x3C162D00, 0x1E2C2D2C, 0x1E2C1E2C, 0x2D001E16, 0x2D2C3C16, 0x2D2C2D2C
    .word 0x1E162D2C, 0x3C162D00, 0x34213421, 0x34213421, 0x2D001E16, 0x3C163C16, 0x3C163C16, 0x1E163C16
    .word 0x340B2D00, 0x340B340B, 0x340B340B, 0x2D001E16, 0x2D002D00, 0x2D002D00, 0x1E162D00, 0x260B260B
    .word 0x260B260B, 0x260B260B, 0x1E161E16, 0x1E161E16, 0x1E161E16, 0x2D161E16, 0x2D162D16, 0x2D162D16
    .word 0x2D162D16, 0x3C163C16, 0x3C163C16, 0x3C163C16, 0x4B163C16, 0x4B164B16, 0x4B164B16, 0x4B164B16
    .word 0x5A165A16, 0x5A165A16, 0x5A165A16, 0x69165A16, 0x69166916, 0x69166916, 0x69166916, 0x78167816
    .word 0x78167816, 0x78167816, 0x82167816, 0x82168216, 0x82168216, 0x82168216
    .include "roster_en_bio_ptrs.S"   @ 0x17F3360; generated by tools/format_characters.py
D_097F337C:
    .word ui_am, ui_pm, ui_night
D_097F3388:
    .word 0x00050006, 0x00070004, 0x00070000, 0x00020001
    .word 0x00000003
D_097F339C:
    .word str_animation_speed, str_confirm_activation, str_simple_battle, str_duel_direction
    .word str_card_name
D_097F33B0:
    .word F_080C43D0+1, F_080C43F4+1, F_080C4444+1, F_080C4454+1
    .word F_080C4494+1
    .word 0x00000000
table_17F33C8:   @ _F_080C4E78; meaning not traced
    .word 0x000D000A, 0x000D000A, 0x000A000B, 0x000C000C
table_17F33D8:   @ _F_080C4E78; meaning not traced
    .word 0x00040003, 0x00020005, 0x00000006, 0x00010007
table_17F33E8:   @ _F_080C4E78; meaning not traced
    .word 0x1C000000, 0x002C0E16, 0x0E421C2C, 0x1C580058, 0x0E000000, 0x002C0E16, 0x0E421C2C, 0x0E580058
    .word 0x00000000, 0x002C0E16, 0x0E421C2C, 0x00580058, 0x070B070B, 0x002C0E16, 0x0E421C2C, 0x074D074D
    .word 0x0E160E16, 0x002C0E16, 0x0E421C2C, 0x0E420E42, 0x15211521, 0x002C1521, 0x15371C2C, 0x15371537
    .word 0x1C2C1C2C, 0x002C1C2C, 0x1C2C1C2C, 0x1C2C1C2C, 0x152C152C, 0x002C152C, 0x152C152C, 0x152C152C
    .word 0x002C002C, 0x002C002C, 0x002C002C, 0x002C002C, 0x0A2C0A2C, 0x0A2C0A2C, 0x0A2C0A2C, 0x0A2C0A2C
    .word 0x142C142C, 0x142C142C, 0x142C142C, 0x142C142C, 0x1E2C1E2C, 0x1E2C1E2C, 0x1E2C1E2C, 0x1E2C1E2C
    .word 0x282C282C, 0x282C282C, 0x282C282C, 0x282C282C, 0x322C322C, 0x322C322C, 0x322C322C, 0x322C322C
    .word 0x3C2C3C2C, 0x3C2C3C2C, 0x3C2C3C2C, 0x3C2C3C2C
D_097F34D8:
    .word 0x16001180, 0x23201A80, 0x2F842742, 0x3FE837C6
D_097F34E8:
    .word F_080C5108+1, F_080C51C4+1, F_080C51C4 + 0x25, F_080C51C4 + 0x49
    .word 0x00000000
D_097F34FC:
    .word F_080C5478+1, F_080C5518+1, F_080C564C+1, F_080C56EC+1
    .word F_080C57E4+1, F_080C59F8+1, F_080C5C98+1, F_080C5DB0+1
    .word 0x00000000
D_097F3520:
    .word 0x00010002, 0x00000000
D_097F3528:
    .word F_080C7FD4+1, F_080C8014+1, F_080C8014 + 0x10D, F_080C84A0+1
    .word F_080C84A0 + 0x20D, 0x00000000
D_097F3540:
    .word F_080C8B08+1, TimedDuelSelectionSm+1, F_080C93C8+1, F_080C93C8 + 0x29
    .word 0x00000000
D_097F3554:
    .word F_080CC360+1, F_080CC45C+1, F_080CCC80+1, F_080CCCEC+1
    .word F_080CCD7C+1, F_080CCE44+1, 0x00000000
D_097F3570:
    .word F_080D177C+1, F_080D177C + 0x71, F_080D1958+1, F_080D177C + 0x9D
    .word F_080D177C+1, F_080D177C + 0x171, F_080D1958+1
    .word F_080D1958 + 0x25, 0x00000000
table_17F3594:   @ _F_080D5B0C, _F_080D5B88; meaning not traced
    .word 0x0FB70000, 0x00001388, 0x0FB80000, 0x00001388, 0x0FB90000, 0x00001388, 0x0FBA0000, 0x00001388
    .word 0x0FBB0000, 0x00004E20, 0x0FD60000, 0x00000BB8, 0x10F60000, 0x00004E20, 0x10F70000, 0x00007530
    .word 0x11020000, 0x00001388, 0x11810000, 0x00001B58, 0x11E40000, 0x00002710, 0x11F50000, 0x00001388
    .word 0x12460000, 0x00007530, 0x12960000, 0x00002710, 0x129A0000, 0x00001388, 0x12CC0000, 0x00001388
    .word 0x12D50000, 0x00001388, 0x12EA0000, 0x00004E20, 0x12EC0000, 0x00001388, 0x12FC0000, 0x00002710
    .word 0x13020000, 0x00001388, 0x13170000, 0x00002710, 0x131B0000, 0x00001388, 0x131F0000, 0x000007D0
    .word 0x13220000, 0x00001388, 0x13240000, 0x00002710, 0x13250000, 0x00004E20, 0x132B0000, 0x00002710
    .word 0x132D0000, 0x00002710, 0x132F0000, 0x00004E20, 0x13310000, 0x00001388, 0x135C0000, 0x00000BB8
    .word 0x13600000, 0x00002710, 0x13630000, 0x00000BB8, 0x13660000, 0x00001388, 0x137D0000, 0x00001388
    .word 0x138D0000, 0x00002710, 0x13A70000, 0x00002710, 0x13FA0000, 0x00002710, 0x14040000, 0x00002710
    .word 0x140E0000, 0x00001388, 0x145C0000, 0x00002710, 0x145D0000, 0x00002710, 0x14610000, 0x00002710
    .word 0x14C60000, 0x00001388, 0x14CB0000, 0x00001388, 0x14D00000, 0x00000BB8, 0x14E60000, 0x00000BB8
    .word 0x14F00000, 0x00002710, 0x14FB0000, 0x00004E20, 0x14FF0000, 0x00004E20, 0x15480000, 0x00001388
    .word 0x157D0001, 0x00000000, 0x157E0001, 0x00000000, 0x15DA0000, 0x00002710, 0x16170000, 0x00001388
    .word 0x16190000, 0x00002710, 0x161C0000, 0x00001388, 0x16570000, 0x00001388, 0x16CB0000, 0x00004E20
    .word 0x16E40000, 0x00007530, 0x16F80000, 0x00004E20, 0x17700000, 0x00001388, 0x178B0000, 0x00001388
    .word 0x18880000, 0x00000BB8, 0x18AA0000, 0x00000BB8, 0x18AB0000, 0x00000BB8, 0x18C80000, 0x00000BB8
    .word 0x18C90000, 0x00000BB8, 0x18FB0000, 0x00000BB8, 0x18FC0000, 0x00002710, 0x18FD0000, 0x00002710
    .word 0x18FE0000, 0x00002710, 0x19060000, 0x00000BB8, 0x19430001, 0x00000000
table_17F37EC:   @ _F_080D583C; meaning not traced
    .word 0x00000000
D_097F37F0:
    .word str_the_card_password_is_incorrect_or_cannot, str_you_cannot_acquire_this_card_from_the_pa
    .word str_you_have_already_used_this_password, str_yes, str_no, str_card_details
password_color_ramp:   @ 8 BGR555 colors (_F_080D62F0)
    .hword 0x06D8, 0x071A, 0x075B, 0x079D, 0x0BDE, 0x0FFF, 0x1FFF, 0x3FFF
D_097F3818:
    .word 0x7FE27FEF, 0x7BC07FEA, 0x6B407FE6, 0x5EE07FE2
    .word 0x4E607BC0, 0x3DE06B40, 0x2D605EE0, 0x1CE04E60
D_097F3838:
    .word 0x00400044, 0x00420042, 0x00420000, 0x00000044
D_097F3848:
    .word 0x00060000, 0x0013000C, 0x001F0019, 0x295F14BF
D_097F3858:
    .word F_080D7DD0+1, F_080D7DF0+1, F_080D7E50+1, F_080D8280+1
    .word F_080D82A4+1, 0x00000000, F_080D83C4+1, 0x00000000
    .word F_080D834C+1
    .balign 16
    .include "credits_tables.S"   @ 0x17F3880; generated by tools/format_credits.py
    .include "scenes/card_rotation_table.S"
D_097F3ABC:
    .word F_080DA8FC+1, F_080DAAF0+1, F_080DAD7C+1, F_080DAF24+1
    .word 0x00000000
D_097F3AD0:
    .word F_080DB0F0+1, F_080DB18C+1, F_080DB344+1, 0x00000000
D_097F3AE0:
    .word F_080DB4EC+1, F_080DB540+1, F_080DB6C0+1, 0x00000000
D_097F3AF0:
    .word F_080DB834+1, F_080DB9A4+1, F_080DB9BC+1, F_080DBB5C+1
    .word F_080DBB6C+1
    .word 0x00000000   @ end of table
table_17F3B08:   @ 7 u16 (_F_080DBC70); meaning not traced
    .hword 0xF002, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
table_17F3B16:   @ 7 u16 (_F_080DC120)
    .hword 0xD002, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
table_17F3B24:   @ 7 u16 (_F_080DC120)
    .hword 0xE002, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
    .hword 0x0000
    .include "calendar_tables.S"   @ 0x17F3B34; generated by tools/format_calendar.py
    .include "same_name_cards.S"   @ 0x17F3BE4; generated by tools/format_same_name_cards.py
    .include "card_stat_text.S"   @ 0x17F3C4C; generated by tools/format_card_stat_text.py
    .include "font_descriptors.S"   @ 0x17F3D14; generated by tools/format_font.py
    .include "starter_decks.S"   @ 0x17F3D44; generated by tools/format_starter_decks.py
    .include "starter_deck_table.S"   @ 0x17F451C; generated by tools/format_starter_decks.py
konami_code:   @ key bits matched against the input history by F_080E1768
    .hword 0x40, 0x40, 0x80, 0x80, 0x20, 0x10, 0x20, 0x10, 0x02, 0x01   @ Up Up Down Down Left Right Left Right B A
    .hword 0, 0, 0, 0
    .include "math_tables.S"   @ 0x17F4578; generated by tools/format_math_tables.py
D_097F4678:
    .word F_080E7104+1, F_080E7124+1, F_080E71D4+1, F_080E74E8+1
    .word 0   @ end of table
    .include "debug_menu_tables.S"   @ 0x17F468C; generated by tools/format_debug_menu.py
D_097FD654:
    .word F_080E76E8+1, F_080E77D8+1, F_080E7A70+1, F_080E81D0+1
    .word F_080E8334+1, 0x00000000
D_097FD66C:
    .word F_080E8C44+1, F_080E8C70+1, F_080E8D10+1, F_080E8DEC+1
    .word F_080E8E2C+1, F_080E8FD4+1, F_080E920C+1, F_080E9230+1
    .word F_080E92D4+1, F_080E9370+1, F_080E938C+1, F_080E93D8+1
    .word F_080E9438+1, F_080E945C+1, F_080E94AC+1
    .hword 0, 0   @ end of table
lesson_chapter_start:   @ first topic of each of the 11 lesson chapters, then the topic count (_F_080E96FC, _F_080E971C)
    .hword 0, 6, 13, 19, 28, 32, 38, 50, 54, 61, 64, 68
lesson_topic_values:   @ one per topic, read through F_080F24A4 (_F_080E97B4, _F_080EA084); meaning not traced
    .hword 0, 1, 2, 3, 4, 5, 0, 1, 2, 3, 4, 5, 6, 6, 7, 8, 9
    .hword 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26
    .hword 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43
    .hword 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60
D_097FD74C:
    .word F_080E96D4+1, F_080EA36C+1, F_080EA41C+1, F_080EA444+1
lesson_titles:   @ 0, the 11 chapter titles, then the 68 topic titles (strings in system_string.S)
    .word 0
    .word str_1_card_types
    .word str_2_how_to_construct_a_deck
    .word str_3_field_description
    .word str_4_flow_of_a_duel
    .word str_5_monster_summon
    .word str_6_battle_phase
    .word str_7_how_to_use_spells_traps
    .word str_8_chains
    .word str_9_special_summon
    .word str_10_specific_card_faq
    .word str_11_combos
    .word str_normal_monster
    .word str_effect_monster
    .word str_ritual_monster
    .word str_fusion_monster
    .word str_spell
    .word str_trap
    .word str_decks
    .word str_deck_edit_screen
    .word str_card_details_2
    .word str_examine_target_card
    .word str_put_card_in_deck
    .word str_save_different_deck
    .word str_other_functions
    .word str_duel_field
    .word str_deck_fusion_deck_location
    .word str_hand
    .word str_monster_location
    .word str_spell_trap_location
    .word str_graveyard_remove_from_play
    .word str_flow_of_a_duel
    .word str_draw_phase
    .word str_standby_phase
    .word str_main_phase
    .word str_battle_phase
    .word str_main_phase_2
    .word str_end_phase
    .word str_victory_conditions
    .word str_special_victory_methods
    .word str_summon_from_hand
    .word str_set_from_hand
    .word str_tribute_summon_from_hand
    .word str_flip_summon
    .word str_start_battle_phase
    .word str_select_attacking_monster
    .word str_target_of_attack
    .word str_damage_step
    .word str_activate_flip_effect
    .word str_end_battle
    .word str_activate_spell_from_hand
    .word str_normal_spell
    .word str_equip_spell
    .word str_continuous_spell
    .word str_quick_play_spell
    .word str_ritual_spell
    .word str_field_spell
    .word str_set_trap
    .word str_activate_trap
    .word str_counter_trap
    .word str_continuous_trap
    .word str_set_activation_timings
    .word str_chains
    .word str_spell_speed
    .word str_difference_between_activation_and_applic
    .word str_set_activation_order
    .word str_special_summon
    .word str_fusion_summon_using_c4837
    .word str_ritual_summon_using_ritual_spell
    .word str_special_summon_from_graveyard_using_c484
    .word str_special_summon_c5251_by_removing_from_gr
    .word str_fusion_summon_using_c5276
    .word str_special_summon_c5556
    .word str_c4343_and_c4909
    .word str_c4966_and_c4909
    .word str_c4946
    .word str_c4856_c4989
    .word str_c4426_c4386_c4663
    .word str_c5657_c4095
    .word str_c6398_c6397_c5005
D_097FD89C:
    .word F_080ED460+1, F_080ED570+1, F_080ED5F4+1, F_080ED61C+1
    .word F_080ED890+1, F_080EE254+1, F_080EE534+1, F_080EE978+1
    .word F_080EEA64+1, F_080EEB54+1, F_080EE7D4+1, F_080EEC40+1
    .balign 16
    .incbin "rom_filler.bin"          @ generated by tools/gen_filler.py (MSVC rand() padding)
