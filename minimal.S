.syntax unified
.thumb

.section .vectors, "a"
.global __vectors
__vectors:
    .word 0x20082000 @ top of ram
    .word reset_handler
    .word nmi_handler
    .word hardfault_handler
    .word dummy_handler
    .word dummy_handler
    .word dummy_handler
    .word dummy_handler
    .word dummy_handler
    .word dummy_handler
    .word dummy_handler
    .word dummy_handler
    .word dummy_handler
    .word dummy_handler
    .word dummy_handler
    .word dummy_handler
    .rept 52
    .word dummy_handler
    .endr

.section .image_def, "a"
image_def:
    .word 0xFFFFDED3
    .word 0x10210142 @ ARM, RP2350, Secure, Exe
    .word 0x000001FF @ last item
    .word (end_block - image_def)
    .word 0xAB123579 @ magic

.section .text, "ax"
.thumb_func
.global reset_handler
reset_handler:
    mov r0, #0
loop:
    add r0, r0, #1
    sub r1, r0, #1
    b loop

.thumb_func
hardfault_handler:
.thumb_func
nmi_handler:
    b nmi_handler

.thumb_func
dummy_handler:
    b dummy_handler

.section .end_block, "a"
end_block:
.word 0xFFFFDED3
.word 0x000001FE
.word 0x000001FF
.word (image_def - end_block) 
.word 0xAB123579

