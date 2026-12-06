module main_tb;
reg [15:0] A;
reg [15:0] B;

wire carry;
wire [15:0] o;

sqrt dut(.A(A), .B(B), .o(o),.carry(carry));

initial begin
    A = 16'b1010111000101011;B = 16'b0101001010110101;#10;
    A = 16'b1010111000101111;B = 16'b0101001010100001;#10;

    #50 $finish;
end

initial begin
    $monitor($time, " A=%b   B=%b || SUM=%b Carry=%b ", A, B, o ,carry);
end

endmodule