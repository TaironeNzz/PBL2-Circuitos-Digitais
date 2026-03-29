module intervalo_menor(
	input [9:0] contador,
	input [9:0] comparacao,
	output wire answer2
);

	//comparando se é igual
	wire s1,s2,s3,s4,s5,s6,s7,s8,s9,s10;
	xnor xnor1(s1,contador[0],comparacao[0]);
	xnor xnor2(s2,contador[1],comparacao[1]);
	xnor xnor3(s3,contador[2],comparacao[2]);
	xnor xnor4(s4,contador[3],comparacao[3]);
	xnor xnor5(s5,contador[4],comparacao[4]);
	xnor xnor6(s6,contador[5],comparacao[5]);
	xnor xnor7(s7,contador[6],comparacao[6]);
	xnor xnor8(s8,contador[7],comparacao[7]);
	xnor xnor9(s9,contador[8],comparacao[8]);
	xnor xnor10(s10,contador[9],comparacao[9]);

	
	//negando pra usar logo abaixo
	wire n1,n2,n3,n4,n5,n6,n7,n8,n9,n10;
	not not1(n1,contador[0]);
	not not2(n2,contador[1]);
	not not3(n3,contador[2]);
	not not4(n4,contador[3]);
	not not5(n5,contador[4]);
	not not6(n6,contador[5]);
	not not7(n7,contador[6]);
	not not8(n8,contador[7]);
	not not9(n9,contador[8]);
	not not10(n10,contador[9]);

	//comparação <
	wire a1,a2,a3,a4,a5,a6,a7,a8,a9,a10;
	and and_out1(a1,comparacao[9],n10);
	and and_out2(a2,comparacao[8],n9,s10);
	and and_out3(a3,comparacao[7],n8,s10,s9);
	and and_out4(a4,comparacao[6],n7,s10,s9,s8);
	and and_out5(a5,comparacao[5],n6,s10,s9,s8,s7);
	and and_out6(a6,comparacao[4],n5,s10,s9,s8,s7,s6);
	and and_out7(a7,comparacao[3],n4,s10,s9,s8,s7,s6,s5);
	and and_out8(a8,comparacao[2],n3,s10,s9,s8,s7,s6,s5,s4);
	and and_out9(a9,comparacao[1],n2,s10,s9,s8,s7,s6,s5,s4,s3);
	and and_out10(a10,comparacao[0],n1,s10,s9,s8,s7,s6,s5,s4,s3,s2);
	
	//resultado da comparação
	wire menor;
	or or_out1(menor,a1,a2,a3,a4,a5,a6,a7,a8,a9,a10);
	
	//enviando o resultado
	buf buf1(answer2,menor);
endmodule