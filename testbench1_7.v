module testbench1_7;
reg [15:0]a,b;
reg cin,M0,M1;
wire [15:0]s;
wire cout;
integer i;
adder_nbits test (.a(a),.b(b),.cin(cin),.M0(M0),.M1(M1),.s(s),.cout(cout));
initial begin
	a=16'b1110111110100101;
	#10;
	b=16'b1010101100101101;
	#10;
	$display("        A       |        B       |M0M1|       S       |cout");
	$monitor("%b %b %b %b %b %b",a,b,M0,M1,s,cout);
	for(i=0;i<4;i=i+1) begin
		{M0,M1}=i;
		#10;

	end
end
endmodule
