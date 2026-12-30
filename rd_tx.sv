class rd_tx;
	rand bit rd_en;
	rand bit [`WIDTH-1:0] rdata;
		 bit empty;
		 bit underflow;
		 function void print(input string str);
		 	$display("%0t:-------------%s---------------",$time,str);
			$display("re_en=%0b",rd_en);
			$display("rdata=%0b",rdata);
			$display("empty=%0b",empty);
			$display("underflow=%0b",underflow);
		endfunction
endclass
