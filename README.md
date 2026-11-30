# MIPS32 Processor
A customised MIPS32 processor with simple ISA set. Tested for Decimal to Binary conversion using shift and divide algorithm on FPGA.

## Files
- `dec2bin.v` : Main processor file with the shift and divide algorithm instructions hardwired in the memory.
- `dec2bin_tf.v` : Testbench file.
- `lcd_main.v` : LCD file for displaying output.
- `main.v` : Top module instantiating processor module and lcd module.
- `InsFile.v` : Assembly Instructions File.

## Algorithm
The shift and divide algorithm works by repeatedly dividing the number by 2 and shifting the remainder left side. The instructions were written in custom assembly instructions and converted to the machine instructions using a [MIPS32-Assembly conversion] (https://github.com/sagar-s-v/MIPS32-Assembler.git) programme.
