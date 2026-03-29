module posicoes(
	input a,b,c,d,e,
	input [9:0] contadorx,contadory,
	output range
);
	//limites
	wire [9:0] max,min,limite,limite_max,limite_max2;
	assign min = 10'd160;
	assign max = 10'd320;
	//valores das chaves
	wire [9:0] xmin,ymin;
	//Negações
	wire anot,bnot,cnot,dnot,enot;
	not not1(anot,a);
	not not2(bnot,b);
	not not3(cnot,c);
	not not4(dnot,d);
	not not5(enot,e);
	//Posições para x
	//x9
	wire x1,x2;
	and andouut22(x1,anot,bnot,d,e);
	and andoout23(x2,anot,cnot,d,e);
	or orouuut1(xmin[9],x1,x2);
	//x8
	wire q1,q2,q3,q4,q5,q6,q7,q8,q9;
	and andoout21(q1,a,c);
	or oroooout11(q2,q1,e);
	and andoooout23(q3,q2,dnot);
	and andoout24(q4,anot,d,enot);
	and andoout25(q5,cnot,d,enot);
	or orooout23(q6,q3,q4,q5);
	and andooout26(q7,q6,bnot);
	
	and andooout27(q8,anot,cnot,dnot,e);
	and andooout28(q9,anot,cnot,d,enot);
	or orooout24(xmin[8],q7,q8,q9);
	//x7
	wire r1,r2,r3,r4,r5,r6;
	and andooout29(r1,c,e);
	or orooout25(r2,r1,d,b);
	and andooout30(r3,r2,a);
	
	or orooout26(r4,anot,cnot);
	and andooout31(r5,r4,enot);
	
	and andooout32(r6,b,c);
	or orooout27(xmin[7],r3,r5,r6);
	//x6
	wire p1,p2,p3,p4,p5,p6,p7;
	and andooout33(p1,cnot,enot);
	or orooout28(p2,p1,anot);
	and andooout34(p3,p2,d);
	and andooout35(p4,a,c,dnot,e);
	or orooout29(p5,p3,p4);
	and andooout36(p6,p5,bnot);
	
	and andooout37(p7,anot,cnot,d);
	or orooout30(xmin[6],p6,p7);
	//x5
	wire l1,l2,l3,l4;
	and andooout38(l1,cnot,dnot);
	or orooout31(l2,l1,anot);
	and andooout39(l3,l2,e);
	
	and andooout40(l4,a,c,dnot,enot);
	or orooout32(l5,l3,l4);
	
	and andooout41(l6,l5,bnot);
	
	and andooout42(l7,anot,cnot,e);
	or orooout33(xmin[5],l6,l7);
	//x4
	and andooout43(xmin[4],1'b0,1'b0);
	//x3
	and andooout44(xmin[3],1'b1,1'b1);
	//x2
	and andooout45(xmin[2],1'b1,1'b1);
	//x1
	and andooout46(xmin[1],1'b1,1'b1);
	//x0
	and andooout47(xmin[0],1'b1,1'b1);
	
	//Posições para y
	//y9
	and andout1(ymin[9],1'b0,1'b0);
	//y8
	and anddout2(ymin[8],anot,b,cnot);
	//y7
	wire s1,s2,s3,s4,s5;
	and andout3(s1,anot,bnot);
	and andout4(s2,bnot,dnot);
	or orout1(s3,s1,s2);
	and andout5(s4,s3,c);
	
	and andout6(s5,a,bnot,cnot,d,e);
	or orut2(ymin[7],s4,s5);
	//y6
	wire a1,a2,a3,a4,a5,a6;
	or orout4(a1,anot,dnot);
	and andout7(a2,a1,c);
	
	and andout8(a3,a,cnot,d,e);
	or orout5(a4,a2,a3);
	and andout9(a5,a4,bnot);
	
	and andout10(a6,anot,b,cnot);
	or orout6(ymin[6],a5,a6);
	//y5
	wire b1,b2,b3,b4,b5;
	and andout11(b1,a1,cnot);
	
	and andout12(b2,c,d);
	and andout13(b3,d,enot);
	or orout7(b4,b2,b3);
	and andout14(b5,b4,a);
	
	or orout8(ymin[5],b1,b5,b);
	//y4
	and andout15(ymin[4],1'b0,1'b0);
	//y3
	and andout16(ymin[3],1'b0,1'b0);
	//y2
	and andout17(ymin[2],1'b0,1'b0);
	//y1
	and andout18(ymin[1],1'b1,1'b1);
	//y0
	and andout19(ymin[0],1'b0,1'b0);
	
	//mux para definir o limite
	wire [9:0] mux_out,mux_out2;
	//mux1
	and andout20(mux_out[0],anot,min[0]);
	and andout21(mux_out[1],anot,min[1]);
	and andout22(mux_out[2],anot,min[2]);
	and andout23(mux_out[3],anot,min[3]);
	and andout24(mux_out[4],anot,min[4]);
	and andout25(mux_out[5],anot,min[5]);
	and andout26(mux_out[6],anot,min[6]);
	and andout27(mux_out[7],anot,min[7]);
	and andout28(mux_out[8],anot,min[8]);
	and andout29(mux_out[9],anot,min[9]);
	//mux2
	and andout30(mux_out2[0],a,max[0]);
	and andout31(mux_out2[1],a,max[1]);
	and andout32(mux_out2[2],a,max[2]);
	and andout33(mux_out2[3],a,max[3]);
	and andout34(mux_out2[4],a,max[4]);
	and andout35(mux_out2[5],a,max[5]);
	and andout36(mux_out2[6],a,max[6]);
	and andout37(mux_out2[7],a,max[7]);
	and andout38(mux_out2[8],a,max[8]);
	and andout39(mux_out2[9],a,max[9]);
	//mux final
	or orout100(limite[0],mux_out[0],mux_out2[0]);
	or orout2(limite[1],mux_out[1],mux_out2[1]);
	or orout3(limite[2],mux_out[2],mux_out2[2]);
	or orout40(limite[3],mux_out[3],mux_out2[3]);
	or orout50(limite[4],mux_out[4],mux_out2[4]);
	or orout60(limite[5],mux_out[5],mux_out2[5]);
	or orout70(limite[6],mux_out[6],mux_out2[6]);
	or orout80(limite[7],mux_out[7],mux_out2[7]);
	or orout9(limite[8],mux_out[8],mux_out2[8]);
	or orout10(limite[9],mux_out[9],mux_out2[9]);
	
	//soma para o limite total
	somador10bits sum1(.a(xmin),.b(limite),.resultado(limite_max));
	somador10bits sum2(.a(ymin),.b(limite),.resultado(limite_max2));
	//verificação do intervalo x
	wire intervalox,intervaloy,maiorx,menorx,maiory,menory;
	
	intervalo_maior x(.contador(contadorx),.comparacao(xmin),.answer(maiorx));
	intervalo_menor x12(.contador(contadorx),.comparacao(limite_max),.answer2(menorx));
	and andout1000(intervalox,maiorx,menorx);
	
	//verificação do intervalo y
	intervalo_maior y(.contador(contadory),.comparacao(ymin),.answer(maiory));
	intervalo_menor y1(.contador(contadory),.comparacao(limite_max2),.answer2(menory));
	and andout2(intervaloy,maiory,menory);
	
	//resultado do intervalo
	and andout3000(range,intervalox,intervaloy);
endmodule