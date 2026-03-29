module somador10bits(
	input wire [9:0] a,
	input wire [9:0] b,
	output wire [9:0]resultado
);
	wire cout,cout2,cout3,cout4,cout5,cout6,cout7,cout8,cout9,cout10;
	
	somador sum1 (.a(a[0]),.b(b[0]),.cin(1'b0),.resultado(resultado[0]),
	.cout(cout));
	
	somador sum2 (.a(a[1]),.b(b[1]),.cin(cout),.resultado(resultado[1]),
	.cout(cout2));
	
	somador sum3 (.a(a[2]),.b(b[2]),.cin(cout2),.resultado(resultado[2]),
	.cout(cout3));
	
	somador sum4 (.a(a[3]),.b(b[3]),.cin(cout3),.resultado(resultado[3]),
	.cout(cout4));
	
	somador sum5 (.a(a[4]),.b(b[4]),.cin(cout4),.resultado(resultado[4]),
	.cout(cout5));
	
	somador sum6 (.a(a[5]),.b(b[5]),.cin(cout5),.resultado(resultado[5]),
	.cout(cout6));
	
	somador sum7 (.a(a[6]),.b(b[6]),.cin(cout6),.resultado(resultado[6]),
	.cout(cout7));
	
	somador sum8 (.a(a[7]),.b(b[7]),.cin(cout7),.resultado(resultado[7]),
	.cout(cout8));
	
	somador sum9 (.a(a[8]),.b(b[8]),.cin(cout8),.resultado(resultado[8]),
	.cout(cout9));
	
	somador sum10 (.a(a[9]),.b(b[9]),.cin(cout9),.resultado(resultado[9]),
	.cout(cout10));
endmodule