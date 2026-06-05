class monitor extends uvm_monitor;
  `uvm_component_utils(monitor)
  function new(string name="monitor", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  uvm_analysis_port  #(item) mon_analysis_port_in;
  uvm_analysis_port  #(item) mon_analysis_port_out;

  virtual comp_if vif;

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual comp_if)::get(this, "", "comp_vif", vif))
      `uvm_fatal("MON", "Could not get vif")
      mon_analysis_port_in = new("mon_analysis_port_in", this);
      mon_analysis_port_out = new("mon_analysis_port_out", this);
  endfunction


  virtual task run_phase(uvm_phase phase);
    super.run_phase(phase);
    fork
      forever begin
        @(posedge vif.clk)
        if (vif.valid_i && vif.rstn) begin
          item m_item = item::type_id::create("m_item");
          m_item.inp1_i = vif.inp1_i;
          m_item.inp2_i = vif.inp2_i;
          mon_analysis_port_in.write(m_item); 
        end
      end
      forever begin
        @(posedge vif.clk)
        if (vif.valid_o) begin
          item m_item = item::type_id::create("m_item");
          m_item.outp_o = vif.outp_o;
          mon_analysis_port_out.write(m_item);
        end
      end
    join
  endtask

endclass