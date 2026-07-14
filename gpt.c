#include "gpt.h"
#include "uart_imx8.h"

#define GPT1_BASE 0x302D0000UL

#define GPT_SR 0x08
#define GPT_IR 0x0C
#define GPT_OCR1 0x10

#define GPT_REG(offset) (*(volatile unsigned int *) (GPT1_BASE + (offset)))

#define GPT_CR   (*(volatile unsigned int *) (GPT1_BASE + 0x00))
#define GPT_PR   (*(volatile unsigned int *) (GPT1_BASE + 0x04))
#define GPT_CNT  (*(volatile unsigned int *) (GPT1_BASE + 0x24))

volatile unsigned int gpt_seconds = 0;
volatile unsigned int gpt_start_cnt = 0;

void gpt_init(void) {
    /* Disable */
    GPT_CR = 0;

    /* uart_write("GPT_CR after disable: ");
    uart_print_hex(GPT_CR);
    uart_write("\n"); */

    /* No prescaler */
    GPT_PR = 0;

    /* uart_write("GPT_PR: ");
    uart_print_hex(GPT_PR);
    uart_write("\n"); */

    /*
     * EN = 1
     */
    GPT_CR = 0x141;

    /* uart_write("GPT_CR after enable: ");
    uart_print_hex(GPT_CR);
    uart_write("\n"); */
}

void gpt_set_compare(void) {
    GPT_REG(GPT_OCR1) = 16000000;

    /* uart_write("GPT_OCR1=");
    uart_print_hex(GPT_REG(GPT_OCR1));
    uart_write("\n"); */
}

void gpt_enable_irq(void) {
    GPT_REG(GPT_IR) |= (1 << 0);

    uart_write("GPT_IR=");
    uart_print_hex(GPT_REG(GPT_IR));
    uart_write("\n");
}

unsigned int gpt_read_cnt(void) {
    return GPT_CNT;
}
