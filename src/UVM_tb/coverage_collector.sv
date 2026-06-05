 class coverage_collector extends uvm_component;
  `uvm_component_utils(coverage_collector);

   `uvm_analysis_imp_decl(_port_main_in)
   `uvm_analysis_imp_decl(_port_main_out)  
   `uvm_analysis_imp_decl(_port_rst) 

   uvm_analysis_imp_port_main_in  #(item, coverage_collector) m_analysis_imp_main_in;
   uvm_analysis_imp_port_main_out #(item, coverage_collector) m_analysis_imp_main_out;
   uvm_analysis_imp_port_rst #(item_rst, coverage_collector) m_analysis_imp_rst;

  covergroup cg with function sample(item m_item); 
    cp_op1: coverpoint m_item.inp1_i {
      bins lo  = {'0};
      bins mid = {['0 + 1:'1 - 1]};
      bins hi  = {'1};
    }
    cp_op2: coverpoint m_item.inp2_i {
      bins lo  = {'0};
      bins mid = {['0 + 1:'1 - 1]};
      bins hi  = {'1};
    }
    cp_out:coverpoint m_item.outp_o {
      bins lo  = {0};
      bins hi  = {1};
    }

    cp_in_cross: cross cp_op1, cp_op2;
   
  endgroup

  function new(string name="coverage_collector", uvm_component parent=null);
    super.new(name, parent);
    cg = new();
    m_analysis_imp_main_in = new("m_analysis_imp_main_in", this);
    m_analysis_imp_main_out = new("m_analysis_imp_main_out", this);
    m_analysis_imp_rst = new("m_analysis_imp_rst", this);
  endfunction

  virtual function void write_port_main_in(item m_item);
    cg.sample(m_item);
  endfunction

  virtual function void write_port_main_out(item m_item);
    cg.sample(m_item);
  endfunction

   virtual function void write_port_rst(item m_item);
    //cg.sample(m_item);
  endfunction


virtual function void report_phase(uvm_phase phase);
  `uvm_info("CoverageReport", $sformatf({"\n\n", 
    "   Functional Coverage         = %.2f\n",
    "   1. Inp_cross coverage       = %.2f\n"}, 
    cg.get_coverage(),
    cg.cp_in_cross.get_coverage()), UVM_LOW)
  endfunction

endclass