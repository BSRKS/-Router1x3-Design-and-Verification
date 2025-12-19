interface router_if(input bit clock);
	logic resetn,busy,error,valid_out,read_enable,pkt_vld;
	logic [7:0]data_in,data_out;


	clocking src_drv@(posedge clock);

		default input #1 output #1;
		output data_in;
		output pkt_vld;
		output resetn;
		input busy;
		input error;

	endclocking


	clocking src_mon@(posedge clock);

		default input #1 output #1;
		input data_in;
		input pkt_vld;
		input resetn;

		input busy;
		input error;

	endclocking

	clocking dst_drv@(posedge clock);

		default input #1 output #1;
		input valid_out;
		output read_enable;

	endclocking

	clocking dst_mon@(posedge clock);
		default input #1 output #1;
		input data_out;
		input read_enable;
	endclocking


modport SRC_DRV(clocking src_drv);

modport SRC_MON(clocking src_mon);

modport DST_DRV(clocking dst_drv);

modport DST_MON(clocking dst_mon);

endinterface


