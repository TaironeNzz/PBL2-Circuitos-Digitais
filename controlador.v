module controlador(
	input wire [9:0] contadorx,
	input wire [9:0] contadory,
	input wire [11:0] cor_fundo,
	input wire [11:0] cor_quadrado,
	input wire range,
	output wire [11:0] RGB
	);
	wire [11:0] cor,intermediario1,intermediario2;
	//verificação do intervalo de video ativo x
	wire video_on,intervalox,intervaloy,maiorx,menorx,maiory,menory;
	intervalo_maior x(.contador(contadorx),.comparacao(10'd143),.answer(maiorx));
	intervalo_menor x1(.contador(contadorx),.comparacao(10'd783),.answer2(menorx));
	and andout1(intervalox,maiorx,menorx);
	
	//verificação do intervalo de video ativo y
	intervalo_maior y(.contador(contadory),.comparacao(10'd34),.answer(maiory));
	intervalo_menor y1(.contador(contadory),.comparacao(10'd514),.answer2(menory));
	and andout2(intervaloy,maiory,menory);
	
	//resultado do intervalo ativo
	and andout3(video_on,intervalox,intervaloy);
	
	//mux para definir "pintar' o quadrado e o fundo
	wire norange;
	not nott2(norange,range);
	
	and andout11(intermediario1[0],range,cor_quadrado[0]);
	and andout12(intermediario1[1],range,cor_quadrado[1]);
	and andout13(intermediario1[2],range,cor_quadrado[2]);
	and andout14(intermediario1[3],range,cor_quadrado[3]);
	and andout15(intermediario1[4],range,cor_quadrado[4]);
	and andout16(intermediario1[5],range,cor_quadrado[5]);
	and andout17(intermediario1[6],range,cor_quadrado[6]);
	and andout18(intermediario1[7],range,cor_quadrado[7]);
	and andout19(intermediario1[8],range,cor_quadrado[8]);
	and andout20(intermediario1[9],range,cor_quadrado[9]);
	and andout21(intermediario1[10],range,cor_quadrado[10]);
	and andout22(intermediario1[11],range,cor_quadrado[11]);
	
	and andout23(intermediario2[0],norange,cor_fundo[0]);
	and andout24(intermediario2[1],norange,cor_fundo[1]);
	and andout25(intermediario2[2],norange,cor_fundo[2]);
	and andout26(intermediario2[3],norange,cor_fundo[3]);
	and andout27(intermediario2[4],norange,cor_fundo[4]);
	and andout28(intermediario2[5],norange,cor_fundo[5]);
	and andout29(intermediario2[6],norange,cor_fundo[6]);
	and andout30(intermediario2[7],norange,cor_fundo[7]);
	and andout31(intermediario2[8],norange,cor_fundo[8]);
	and andout32(intermediario2[9],norange,cor_fundo[9]);
	and andout33(intermediario2[10],norange,cor_fundo[10]);
	and andout34(intermediario2[11],norange,cor_fundo[11]);
	
	or orout1(cor[0],intermediario1[0],intermediario2[0]);
	or orout2(cor[1],intermediario1[1],intermediario2[1]);
	or orout3(cor[2],intermediario1[2],intermediario2[2]);
	or orout4(cor[3],intermediario1[3],intermediario2[3]);
	or orout5(cor[4],intermediario1[4],intermediario2[4]);
	or orout6(cor[5],intermediario1[5],intermediario2[5]);
	or orout7(cor[6],intermediario1[6],intermediario2[6]);
	or orout8(cor[7],intermediario1[7],intermediario2[7]);
	or orout9(cor[8],intermediario1[8],intermediario2[8]);
	or orout10(cor[9],intermediario1[9],intermediario2[9]);
	or orout11(cor[10],intermediario1[10],intermediario2[10]);
	or orout12(cor[11],intermediario1[11],intermediario2[11]);
	
	//saída para o RGB
	 and (RGB[0], cor[0], video_on);
    and (RGB[1], cor[1], video_on);
    and (RGB[2], cor[2], video_on);
    and (RGB[3], cor[3], video_on);

    and (RGB[4], cor[4], video_on);
    and (RGB[5], cor[5], video_on);
    and (RGB[6], cor[6], video_on);
    and (RGB[7], cor[7], video_on);

    and (RGB[8], cor[8], video_on);
    and (RGB[9], cor[9], video_on);
    and (RGB[10],cor[10], video_on);
    and (RGB[11],cor[11], video_on);
	
endmodule