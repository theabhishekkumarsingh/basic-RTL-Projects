// Designing 2 BIT Vedic Multiplier
module vedicMultiplier2BIT (a,b,y);
input [1:0]a,b;
output [3:0]y;
wire w1,w2,w3,w4;

assign y[0] = a[0] & b [0];

assign w1 = a[1] & b[0]; 
assign y[1] = w1 ^ w2;

assign w2 = a[0] & b[1];
assign w3 = w1 & w2;
assign y[2] = w3 ^ w4;

assign w4 = a[1] & b[1];
assign y[3] = w3 & w4;
endmodule
module vedicMultiplier2BIT_tb; // TESTBENCH of 2 BIT Vedic Multiplier
reg [1:0]a,b;
wire [3:0]y;

vedicMultiplier2BIT vedic1(a,b,y);
initial begin
    a = 2'b10; b = 2'b10;
    #10 a = 2'b01; b = 2'b01;
end
endmodule
