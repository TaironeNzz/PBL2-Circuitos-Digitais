module somador(
	input a,
	input b,
	input cin,
	output resultado,
	output cout
);

	xor xor_out(resultado,a,b,cin);
	
	wire ss,ss1,ss2;
	and andout(ss,a,b);
	and and_out1(ss1,b,cin);
	and and_out2(ss2,a,cin);
	
	or orout(cout,ss,ss1,ss2);
endmodule