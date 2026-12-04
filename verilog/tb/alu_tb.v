`timescale 1ns / 1ps

module alu_tb;

    reg [3:0] A;
    reg [3:0] B;
    reg M;
    reg [1:0] S;

    wire [7:0] Y;
    wire [4:0] IO_BUS;

    alu DUT (
        .A(A),
        .B(B),
        .M(M),
        .S(S),
        .Y(Y),
        .IO_BUS(IO_BUS)
    );

    initial begin

        $dumpfile("alu_tb.vcd");
        $dumpvars(0, alu_tb);

        $monitor("Tiempo=%0t A=%d B=%d M=%b S=%b Y=%d IO_BUS=%b",
                  $time, A, B, M, S, Y, IO_BUS);

        // OPERACIONES ARITMETICAS
        M = 0;

        // Suma: 5 + 3
        A = 5; B = 3; S = 2'b00;
        #10;

        // Suma con acarreo: 15 + 1
        A = 15; B = 1; S = 2'b00;
        #10;

        // Resta: 9 - 4
        A = 9; B = 4; S = 2'b01;
        #10;

        // Resta con prestamo: 3 - 5
        A = 3; B = 5; S = 2'b01;
        #10;

        // Multiplicacion: 6 * 7
        A = 6; B = 7; S = 2'b10;
        #10;

        // Multiplicacion maxima: 15 * 15
        A = 15; B = 15; S = 2'b10;
        #10;

        // Division: 3 / 2
        A = 3; B = 2; S = 2'b11;
        #10;

        // Division entre cero
        A = 3; B = 0; S = 2'b11;
        #10;

        // OPERACIONES LOGICAS
        M = 1;
        A = 4'b1010;
        B = 4'b1100;

        // AND
        S = 2'b00;
        #10;

        // OR
        S = 2'b01;
        #10;

        // NAND
        S = 2'b10;
        #10;

        // NOR
        S = 2'b11;
        #10;

        $finish;

    end

endmodule
