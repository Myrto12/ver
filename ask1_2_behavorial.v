module fa_tonos_behavorial(x1,x2,y1,y2,cin,cout,sout);
input x1,x2,y1,y2,cin;
output reg cout,sout;

always@(*) begin
{sout} = (x1^x2)^(y1^y2)^cin;
{cout} = (((x1^x2)|(y1^y2))&cin)|((x1^x2)&(y1^y2));
end 
endmodule