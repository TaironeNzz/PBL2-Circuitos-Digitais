module cores(
    input  wire C1,C2,C3,C4,
    output wire [11:0] cor_fundo,
	 output wire [11:0] cor_quadrado
);
	wire notC4;
	not notc4(notC4,C4);
	
	//cor do fundo
	and andout1(cor_fundo[0],notC4,1'b1);
	and andout2(cor_fundo[1],notC4,1'b1);
	and andout3(cor_fundo[2],notC4,1'b1);
	and andout4(cor_fundo[3],notC4,1'b1);
	and andout5(cor_fundo[4],C4,1'b1);
	and andout6(cor_fundo[5],C4,1'b1);
	and andout7(cor_fundo[6],C4,1'b1);
	and andout8(cor_fundo[7],C4,1'b1);
	and andout9(cor_fundo[8],notC4,1'b1);
	and andout10(cor_fundo[9],notC4,1'b1);
	and andout11(cor_fundo[10],notC4,1'b1);
	and andout12(cor_fundo[11],notC4,1'b1);
	
	//cor do quadrado
	and andout13(cor_quadrado[0],C1,1'b1);
	and andout14(cor_quadrado[1],C1,1'b1);
	and andout15(cor_quadrado[2],C1,1'b1);
	and andout16(cor_quadrado[3],C1,1'b1);
	and andout17(cor_quadrado[4],C2,1'b1);
	and andout18(cor_quadrado[5],C2,1'b1);
	and andout19(cor_quadrado[6],C2,1'b1);
	and andout20(cor_quadrado[7],C2,1'b1);
	and andout21(cor_quadrado[8],C3,1'b1);
	and andout22(cor_quadrado[9],C3,1'b1);
	and andout23(cor_quadrado[10],C3,1'b1);
	and andout24(cor_quadrado[11],C3,1'b1);

endmodule
