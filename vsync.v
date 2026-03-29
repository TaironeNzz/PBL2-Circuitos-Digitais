module vsync (
    input fim_linha,
    output vsync,
	 output [9:0] contador
);
    reg [9:0] contadory;
    wire fim_quadro;
	 wire [9:0]soma;
	 
	 buf buf1(contador[0],contadory[0]);
	 buf buf2(contador[1],contadory[1]);
	 buf buf3(contador[2],contadory[2]);
	 buf buf4(contador[3],contadory[3]);
	 buf buf5(contador[4],contadory[4]);
	 buf buf6(contador[5],contadory[5]);
	 buf buf7(contador[6],contadory[6]);
	 buf buf8(contador[7],contadory[7]);
	 buf buf9(contador[8],contadory[8]);
	 buf buf10(contador[9],contadory[9]);

    // Detecta o fim do quadro
    comparador compy (
        .a(contadory),.b(10'd524),
        .result(fim_quadro)
    );
	 
	 //modulo de soma
	 somador10bits sum2(.a(contadory),.b(10'd1),.resultado(soma));
	 
	 //flipflop para armazenar o valor
	 always @(negedge fim_linha) begin
		if (fim_quadro) begin
			contadory <= 10'd0;
		end else begin
			contadory <= soma;
		end
	 end

	 //verificação para caso o contador entre no intervalo 0 à 1
	 intervalo_maior y(.contador(contadory),.comparacao(10'd1),.answer(vsync));

endmodule
