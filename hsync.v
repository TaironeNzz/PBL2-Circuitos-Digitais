module hsync (
    input clk,
	 input reset,
    output hsync,
	 output fimlinha,
	 output [9:0] contador
);
    reg [9:0] contadorx;
	 wire [9:0]soma;
    wire fim_linha;

	 buf buf1(contador[0],contadorx[0]);
	 buf buf2(contador[1],contadorx[1]);
	 buf buf3(contador[2],contadorx[2]);
	 buf buf4(contador[3],contadorx[3]);
	 buf buf5(contador[4],contadorx[4]);
	 buf buf6(contador[5],contadorx[5]);
	 buf buf7(contador[6],contadorx[6]);
	 buf buf8(contador[7],contadorx[7]);
	 buf buf9(contador[8],contadorx[8]);
	 buf buf10(contador[9],contadorx[9]);

    //Detecta o fim da linha
    comparador compx (
        .a(contadorx),.b(10'd799),
        .result(fim_linha)
    );
	 and andn(fimlinha,fim_linha,1'b1);
	 //modulo de soma
	 somador10bits sum1(.a(contadorx),.b(10'd1),.resultado(soma));
	 
	 //mux para verificar se chegou no limite, caso sim, zera o contador
	 wire [9:0] mux_out;
	 wire nfim_linha;
	 not nott(nfim_linha,fimlinha);
	 
	 and andout1(mux_out[0],nfim_linha,soma[0]);
	 and andout2(mux_out[1],nfim_linha,soma[1]);
	 and andout3(mux_out[2],nfim_linha,soma[2]);
	 and andout4(mux_out[3],nfim_linha,soma[3]);
	 and andout5(mux_out[4],nfim_linha,soma[4]);
	 and andout6(mux_out[5],nfim_linha,soma[5]);
	 and andout7(mux_out[6],nfim_linha,soma[6]);
	 and andout8(mux_out[7],nfim_linha,soma[7]);
	 and andout9(mux_out[8],nfim_linha,soma[8]);
	 and andout10(mux_out[9],nfim_linha,soma[9]);
	 
	 //flipflop para armazenar o valor
	 always @(negedge clk) begin
		if (reset) begin
			contadorx <= 10'd0;
		end else begin
			contadorx <= mux_out;
		end
	 end
	 
	 //verificação para caso o contador entre no intervalo 0 à 95
	 intervalo_maior x(.contador(contadorx),.comparacao(10'd95),.answer(hsync));
	 
endmodule
