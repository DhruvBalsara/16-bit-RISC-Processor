// Timescale
`timescale 1ns / 1ps

// Module Definition
module main_test();

    // Variable declaration

    // Regs
    reg clk;
    reg reset;
    reg we;
    reg [15:0] dataI;

    // Wires
    wire [3:0] selA;
    wire [3:0] selB;
    wire [3:0] selD;

    wire [15:0] dataA;
    wire [15:0] dataB;
    wire [15:0] dataD;

    wire [4:0] aluop;
    wire [15:0] imm;
    wire [15:0] dataO;

    wire [1:0] opcode;
    wire [15:0] pcO;

    wire shldBranch;
    wire enfetch;
    wire endec;
    wire enrgrd;
    wire enalu;
    wire enrgwr;
    wire enmem;

    wire regwe;

    // Assignments
    assign opcode = (reset)      ? 2'b11 :
                    (shldBranch) ? 2'b10 :
                    (we)         ? 2'b01 :
                                    2'b00;

    assign dataD = dataO;

    // Instantiations

    reg_file main_reg(
        clk,
        enrgrd,
        regwe,
        selA,
        selB,
        selD,
        dataD,
        dataA,
        dataB
    );

    inst_dec main_inst(
        clk,
        endec,
        dataO,
        aluop,
        selA,
        selB,
        selD,
        imm,
        regwe
    );

    alu main_alu(
        clk,
        enalu,
        aluop,
        dataA,
        dataB,
        imm[7:0],
        dataD,
        shldBranch
    );

    ctrl_unit main_ctrl(
        clk,
        reset,
        enfetch,
        endec,
        enrgrd,
        enalu,
        enrgwr,
        enmem
    );

    pc_unit pc_main(
        clk,
        opcode,
        dataD,
        pcO
    );

    fake_ram main_ram(
        clk,
        we,
        pcO,
        dataI,
        dataO
    );

    initial begin

        clk   = 0;
        reset = 1;
        we    = 0;
        dataI = 0;

        #20;
        reset = 0;

    end

    // Clock generation
    always begin
        #5;
        clk = ~clk;
    end

endmodule