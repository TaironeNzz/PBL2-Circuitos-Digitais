module modulo_principal(
    input  wire C1,C2,C3,C4,a,b,c,d,e,
	 input  wire clk_in,
	 input  wire reset_o,
	 output wire vsync,
	 output wire hsync,
	 output [11:0]RGB
);
	 wire reset;
	 not ooo(reset, reset_o);
	 // instanciando o modulo divisor de clock
	 wire clk_out;
	 clock_divisor clk_div(
	 .clk_in(clk_in),.reset(reset),.clk_out(clk_out));
	 
	 // Instanciando o módulo cores
	 wire [11:0] fundo_cores;
	 wire [11:0] quadrado_cores;
    cores coress (.C1(C1),.C2(C2),.C3(C3),.C4(C4),.cor_fundo(fundo_cores),.cor_quadrado(quadrado_cores));
	 
	 wire fimlinha;
	 wire [9:0] contadorx;
	 wire [9:0] contadory;
	 //instanciando o modulo hsync
	 hsync sincronizador(.clk(clk_out),.reset(reset),.hsync(hsync),
	 .fimlinha(fimlinha),.contador(contadorx));
	 
	 wire clk_v;
	 and (clk_v, clk_out, fimlinha);
	 //instaciando o modulo vsync
	 vsync sincronizador2(.fim_linha(clk_v),
	 .vsync(vsync),.contador(contadory));
	 
	 //instanciando o modulo que controla
	 controlador control(.contadorx(contadorx),.contadory(contadory),.cor_fundo(fundo_cores),
	 .cor_quadrado(quadrado_cores),.range(range),.RGB(RGB));
	 //instaciando o modulo para as posições
	 wire range;
	 posicoes rang(
		.a(a),.b(b),.c(c),.d(d),.e(e),.contadorx(contadorx),.contadory(contadory),.range(range));
	 
endmodule
