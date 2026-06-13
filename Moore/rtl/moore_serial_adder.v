module half_adder(a,b,sum,carry);
input a,b;
output sum,carry;
xor g0(sum,a,b);
and g1(carry,a,b);
endmodule
//////////////////////////////////////////

module full_adder(a,b,cin,sum,carry);
input a,b,cin;
output sum,carry;

wire s0,s1,s2;

half_adder ha0(.a(a), .b(b), .sum(s0), .carry(s1));
half_adder ha1(.a(s0), .b(cin), .sum(sum), .carry(s2));
or g0(carry,s1,s2);

endmodule
///////////////////////////////////////////

module d_ff(din,clk,reset,q);
input din,clk,reset;
output reg q;
always @(posedge clk or posedge reset) begin
    if(reset) q <= 1'b0;
    else q <= din;
end
endmodule
///////////////////////////////////////////

module mux_2x1(i,s,y);
input [1:0] i;
input s;
output y;
assign y = i[s];
endmodule
//////////////////////////////////////////////

module shift_reg_4bit(ls,clk,reset,pin,sout);
input [3:0] pin;
input clk,reset,ls;// 0-load and  1-shift
output sout;
wire [3:0] w;
wire [3:0] h;

assign sout = h[3];

mux_2x1 m0(.i({1'b0,pin[3]}),.s(ls), .y(w[0]));
mux_2x1 m1(.i({h[0],pin[2]}),.s(ls), .y(w[1]));
mux_2x1 m2(.i({h[1],pin[1]}),.s(ls), .y(w[2]));
mux_2x1 m3(.i({h[2],pin[0]}),.s(ls), .y(w[3]));

d_ff ff0(.din(w[0]), .clk(clk), .reset(reset), .q(h[0]));
d_ff ff1(.din(w[1]), .clk(clk), .reset(reset), .q(h[1]));
d_ff ff2(.din(w[2]), .clk(clk), .reset(reset), .q(h[2]));
d_ff ff3(.din(w[3]), .clk(clk), .reset(reset), .q(h[3]));


endmodule

module moore_serial_adder(a,b,clk,reset,ls,sum,cout);
input [3:0] a,b;
input clk,reset,ls;
output [3:0] sum;
output cout;
wire l0,l1,s0,y;
wire carry_reg, carry_next, cout_reg;
wire [3:0] x;

shift_reg_4bit sr0(.ls(ls), .pin(a), .clk(clk), .reset(reset), .sout(l0));
shift_reg_4bit sr1(.ls(ls), .pin(b), .clk(clk), .reset(reset), .sout(l1));

full_adder fa(.a(l0), .b(l1), .cin(carry_reg), .sum(s0), .carry(carry_next));

d_ff f(.clk(clk), .reset(reset), .din(s0), .q(y));
d_ff fff(.clk(clk), .reset(reset), .din(carry_next), .q(carry_reg));
d_ff carry_delay(
    .clk(clk),
    .reset(reset),
    .din(carry_reg),
    .q(cout_reg)
);

d_ff k0(.din(y), .clk(clk), .reset(reset), .q(x[0]));
d_ff k1(.din(x[0]), .clk(clk), .reset(reset), .q(x[1]));
d_ff k2(.din(x[1]), .clk(clk), .reset(reset), .q(x[2]));
d_ff k3(.din(x[2]), .clk(clk), .reset(reset), .q(x[3]));

assign sum = {x[0],x[1],x[2],x[3]};
assign cout = cout_reg;



endmodule