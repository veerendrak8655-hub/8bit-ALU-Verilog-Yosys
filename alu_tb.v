`timescale 1ns/1ps

module alu_tb;

    reg [7:0] A;
    reg [7:0] B;
    reg [2:0] ALU_Sel;

    wire [7:0] Result;
    wire Carry;

    alu uut (
        .A(A),
        .B(B),
        .ALU_Sel(ALU_Sel),
        .Result(Result),
        .Carry(Carry)
    );

    initial begin

        $dumpfile("alu.vcd");
        $dumpvars(0, alu_tb);

        A = 8'd15;
        B = 8'd3;

        ALU_Sel = 3'b000;
        #10;
        $display("ADD: A=%d B=%d Result=%d Carry=%d",
                 A, B, Result, Carry);

        ALU_Sel = 3'b001;
        #10;
        $display("SUB: A=%d B=%d Result=%d",
                 A, B, Result);

        ALU_Sel = 3'b010;
        #10;
        $display("AND: A=%d B=%d Result=%d",
                 A, B, Result);

        ALU_Sel = 3'b011;
        #10;
        $display("OR : A=%d B=%d Result=%d",
                 A, B, Result);

        ALU_Sel = 3'b100;
        #10;
        $display("XOR: A=%d B=%d Result=%d",
                 A, B, Result);

        ALU_Sel = 3'b101;
        #10;
        $display("NOT: A=%d Result=%d",
                 A, Result);

        ALU_Sel = 3'b110;
        #10;
        $display("SHL: A=%d Result=%d",
                 A, Result);

        ALU_Sel = 3'b111;
        #10;
        $display("SHR: A=%d Result=%d",
                 A, Result);

        $finish;

    end

endmodule
