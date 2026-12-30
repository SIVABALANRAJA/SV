module tb;
	reg wr_clk,rd_clk,res;
	fifo_env env;
	fifo_intrf pif(wr_clk,rd_clk,res);
	asyn_fifo dut(.wr_clk(pif.wr_clk),
				  .rd_clk(pif.rd_clk),
				  .res(pif.res),
				  .wr_en(pif.wr_en),
				  .wdata(pif.wdata),
				  .rd_en(pif.rd_en),
				  .rdata(pif.rdata),
				  .full(pif.full),
				  .empty(pif.empty),
				  .overflow(pif.overflow),
				  .underflow(pif.underflow));
	always #5 wr_clk=~wr_clk;
	always #7 rd_clk=~rd_clk;
	initial begin
		wr_clk=0;
		rd_clk=0;
		res=1;
		repeat(2) @(posedge wr_clk)
		res=0;
		env=new();
		env.run();
	end
	initial begin
		#800;
		$finish;
	end
endmodule
