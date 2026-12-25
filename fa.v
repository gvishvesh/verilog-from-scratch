// Half Adder RTL and self-checking testbench
// Save as fa.v and compile in ModelSim with: vlog fa.v
// Simulate with: vsim -c work.tb_fa -do "run -all; quit"

`timescale 1ns/1ps

module fa (
    input  wire a,
    input  wire b,
    output wire sum,
    output wire carry
);
    assign sum   = a ^ b;
    assign carry = a & b;
endmodule

module tb_fa;
    reg a, b;
    wire sum, carry;
    integer i;

    fa dut (
        .a(a),
        .b(b),
        .sum(sum),
        .carry(carry)
    );

    initial begin
        $display(" a b | sum carry");
        for (i = 0; i < 4; i = i + 1) begin
            {a, b} = i[1:0];
            #10;
            $display(" %0b %0b |  %0b    %0b", a, b, sum, carry);
            if ((sum !== (a ^ b)) || (carry !== (a & b))) begin
                $display("FAIL: unexpected output");
                $finish;
            end
        end
        $display("PASS: all half-adder cases checked");
        $finish;
    end
endmodule
