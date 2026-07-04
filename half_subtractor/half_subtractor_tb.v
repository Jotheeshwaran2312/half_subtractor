`timescale 1ns/1ps

module half_subtractor_tb;

    reg A;
    reg B;

    wire Difference;
    wire Borrow;

    // Instantiate the DUT
    half_subtractor uut(
        .A(A),
        .B(B),
        .Difference(Difference),
        .Borrow(Borrow)
    );

    initial begin

        $dumpfile("half_subtractor.vcd");
        $dumpvars(0, half_subtractor_tb);

        $monitor("A=%b B=%b Difference=%b Borrow=%b",
                 A, B, Difference, Borrow);

        // Test Cases
        A = 0; B = 0; #10;
        A = 0; B = 1; #10;
        A = 1; B = 0; #10;
        A = 1; B = 1; #10;

        $finish;

    end

endmodule