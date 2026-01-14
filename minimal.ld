 /* RP2350 Minimal Linker Script */

MEMORY
{
    FLASH(rx) : ORIGIN = 0x10000000, LENGTH = 4M
    RAM(rwx)  : ORIGIN = 0x20000000, LENGTH = 512K
}

ENTRY(reset_handler)

SECTIONS
{
    .vectors : {
        *(.vectors)
    } > FLASH

    .image_def : ALIGN(4) {
        *(.image_def)
    } > FLASH

    .text : ALIGN(4) {
        *(.text)
    } > FLASH

    .end_block : ALIGN(4) {
        *(.end_block)
    } > FLASH
}