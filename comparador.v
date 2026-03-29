module comparador(
	input wire [9:0] a,
	input wire [9:0] b,
	output result
	);
	
	wire s1,s2,s3,s4,s5,s6,s7,s8,s9,s10,resul;
	xnor xnor1(s1,a[0],b[0]);
	xnor xnor2(s2,a[1],b[1]);
	xnor xnor3(s3,a[2],b[2]);
	xnor xnor4(s4,a[3],b[3]);
	xnor xnor5(s5,a[4],b[4]);
	xnor xnor6(s6,a[5],b[5]);
	xnor xnor7(s7,a[6],b[6]);
	xnor xnor8(s8,a[7],b[7]);
	xnor xnor9(s9,a[8],b[8]);
	xnor xnor10(s10,a[9],b[9]);
	
	//resultado da comparação
	and andout(result,s1,s2,s3,s4,s5,s6,s7,s8,s9,s10);
endmodule