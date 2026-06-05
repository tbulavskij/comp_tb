class scoreboard extends uvm_scoreboard;
  `uvm_component_utils(scoreboard)
  function new(string name="scoreboard", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  `uvm_analysis_imp_decl(_port_main_in) 
  `uvm_analysis_imp_decl(_port_main_out) 
  `uvm_analysis_imp_decl(_port_rst)  

  uvm_analysis_imp_port_main_in #(item, scoreboard) m_analysis_imp_main_in;
  uvm_analysis_imp_port_main_out #(item, scoreboard) m_analysis_imp_main_out;
  uvm_analysis_imp_port_rst #(item_rst, scoreboard) m_analysis_imp_rst;

  item item_queue[$];

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    m_analysis_imp_main_in = new("m_analysis_imp_main_in", this);
    m_analysis_imp_main_out = new("m_analysis_imp_main_out", this);
    m_analysis_imp_rst = new("m_analysis_imp_rst", this);
  endfunction

  virtual function void write_port_main_in(item m_item);
    item_queue.push_back(m_item);
  endfunction

  virtual function void write_port_rst(item m_item);
     if ((item_queue.size() > 0) && (m_item.rst_val == 0)) begin
      `uvm_info("SB(rst)",$sformatf("Resetted xact #%d", item_queue[0].xact_num), UVM_LOW)
      item_queue = {};
    end
  endfunction

  virtual function void write_port_main_out(item m_item);
    if (item_queue.size() > 0) begin
      if (item_queue[0].xact_num != m_item.xact_num) begin
        //`uvm_fatal("SB", $sformatf("In/Out Xact dont match In num = %d, Out num = %d", item_queue[0].xact_num, m_item.xact_num))
      end
      else begin
        m_item.inp1_i = item_queue[0].inp1_i;
        m_item.inp2_i = item_queue[0].inp2_i;
        void'(item_queue.pop_front());
      end
    end

    if (m_item.outp_o != (m_item.inp1_i == m_item.inp2_i)) begin
      `uvm_fatal("SB", $sformatf("Result is incorrect\n%s,  expected: %d", m_item.convert2string(), (m_item.inp1_i == m_item.inp2_i)));
    end

    `uvm_info("SB" , $sformatf("Received xact # %d  \n%s", m_item.xact_num, m_item.convert2string()), UVM_LOW)

  endfunction

endclass