module adder_nbits #(parameter n=16)(a,b,cin,s,cout,M0,M1);
input [n-1:0]a,b;
input cin,M0,M1;
output [n-1:0]s;
output cout; 
wire [n:0]c;
genvar i;
assign c[0]=cin;
generate
for(i=0;i<n;i=i+1)begin : gen_adder
	fa_tonos_behavorial U1(.x1(a[i]),.y1(b[i]),.x2(M0),.y2(M1),.cin(c[i]),.sout(s[i]),.cout(c[i+1]));
	end
endgenerate
assign cout=c[n];
endmodule
