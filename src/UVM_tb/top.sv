import comp_pkg::*;
import uvm_pkg::*;

module tb_top;

  bit clk = 0;
  
  always #10 clk = ~clk;

  comp_if _if();

  assign _if.clk = clk;

  data_comparator u0 (
                      .clk     (_if.clk),
                      .rstn    (_if.rstn),
                      .inp1_i  (_if.inp1_i),  
                      .inp2_i  (_if.inp2_i),
                      .valid_i (_if.valid_i),
                      .outp_o  (_if.outp_o),
                      .valid_o (_if.valid_o)
                    );

  initial begin
    uvm_config_db #(virtual comp_if)::set(null, "uvm_test_top*", "comp_vif", _if);
    run_test();
  end
endmodule