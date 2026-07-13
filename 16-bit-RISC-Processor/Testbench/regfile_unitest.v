// Timescale
`timescale 1ns / 1ps

// Module Definition
module regfile_unitest();

    // Variable declaration

    // Regs
    reg I_clk;
    reg [15:0] I_dataD;
    reg I_en;
    reg [3:0] I_selA;
    reg [3:0] I_selB;
    reg [3:0] I_selD;
    reg I_we;

    // Wires
    wire [15:0] O_dataA;
    wire [15:0] O_dataB;

    // DUT
    reg_file reg_test(
        I_clk,
        I_en,
        I_we,
        I_selA,
        I_selB,
        I_selD,
        I_dataD,
        O_dataA,
        O_dataB
    );

    /* Testing Process for reference

     * 1) Read r0 and r1, write 0xFFFF to r0
     * 2) Ensure 0xFFFF appears on data out line, write 0x2222 to r2
     * 3) Write 0x3333 to r2, testing multiple writes to same location
     * 4) Set up as tho writing 0xFEED to r0 but don't enable the I_we
     * 5) Write 0x4444 to r4, ensure 0xFEED was not written to r0
     * 6) After waiting multiple clock cycles, read r4 on both output A and B

     */

    initial begin

        // Reset all Inputs
        I_clk  = 1'b0;
        I_dataD = 16'h0000;
        I_en   = 1'b0;
        I_selA = 4'b0000;
        I_selB = 4'b0000;
        I_selD = 4'b0000;
        I_we   = 1'b0;

        // Start test

        // Time = 7
        #7;
        I_en   = 1'b1;
        I_selA = 4'b0000;
        I_selB = 4'b0001;
        I_selD = 4'b0000;

        I_dataD = 16'hFFFF;
        I_we    = 1'b1;

        // Time = 17
        #10;
        I_we    = 1'b0;
        I_selD  = 4'b0010;
        I_dataD = 16'h2222;

        // Time = 27
        #10;
        I_we = 1'b1;

        // Time = 37
        #10;
        I_dataD = 16'h3333;

        // Time = 47
        #10;
        I_we    = 1'b0;
        I_selD  = 4'b0000;
        I_dataD = 16'hFEED;

        // Time = 57
        #10;
        I_selD  = 4'b0100;
        I_dataD = 16'h4444;

        // Time = 67
        #10;
        I_we = 1'b1;

        // Time = 117
        #50;
        I_selA = 4'b0100;
        I_selB = 4'b0100;

    end

    // Clock generation
    always begin
        #5;
        I_clk = ~I_clk;
    end

endmodule