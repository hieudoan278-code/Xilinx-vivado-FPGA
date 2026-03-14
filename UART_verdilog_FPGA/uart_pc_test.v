module uart_pc_test(
	input wire clk, reset,
	input wire rx,
	input wire btn,
	output wire[7:0] led,
	output wire tx,
	output wire tx_full, rx_empty
	);
	
	wire btn_tick;
	wire[7:0] rec_data, rec_data1;
	wire rd_en;
	
	assign rd_en = btn_tick & ~rx_empty;
//	assign rd_en = ~rx_empty;
	uart_core uart_unit(
		.clk(clk),
		.reset(reset),
		.rd_uart(rd_en),
		.wr_uart(rd_en),
		.rx(rx),
		.w_data(rec_data1),
		.tx_full(tx_full),
		.rx_empty(rx_empty),
		.r_data(rec_data),
		.tx(tx)
	);
	
	debounce btn_db_unit(
		.clk(clk),
		.reset(reset),
		.sw(btn),
		.db_level(),
		.db_tick(btn_tick) //pulse when pressing
	);
	
	assign rec_data1 = rec_data;
	assign led = rec_data;

endmodule