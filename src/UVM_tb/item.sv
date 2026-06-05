class item extends uvm_sequence_item;
  `uvm_object_utils(item)

  logic            clk;
  logic            rstn;
  rand logic [9:0] inp1_i;
  rand logic [9:0] inp2_i;
  logic            valid_i;
  logic            outp_o;
  logic            valid_o;

  bit rst_val;

  rand int xact_delay;
  int xact_num;

  function new(string name = "item");
    super.new();
  endfunction

  constraint item_c{
    xact_delay dist {1:=20, [1:5]:/80};

    (inp1_i == inp2_i) dist {1 := 1, 0 := 1};

   //(command inside { SCR1_comp_CMD_MULHU});
  }

  virtual function string convert2string();
    return $sformatf("in1 = %0d, in2 = %0d, out = %0d", inp1_i, inp2_i, outp_o);
  endfunction

endclass