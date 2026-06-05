class driver extends uvm_driver #(item);
  `uvm_component_utils(driver)

  function new(string name = "driver", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  virtual comp_if vif;

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual comp_if)::get(this, "", "comp_vif", vif)) begin
      `uvm_fatal("DRV", "Could not get vif")
    end
  endfunction

  virtual task run_phase(uvm_phase phase);
    super.run_phase(phase);
    forever begin
      item m_item;
      seq_item_port.get_next_item(m_item);
      drive_item(m_item);
      seq_item_port.item_done();
    end
  endtask

  virtual task drive_item(item m_item);
    @(posedge vif.clk)
    if (!vif.rstn) begin
      vif.valid_i <= 0;
    end
    else begin
      if (vif.valid_i) begin
        vif.valid_i <= 0;
      end
      for (int i = 0; i < m_item.xact_delay;i++) begin
        @(posedge vif.clk);
      end
      //if (vif.rstn) begin
        vif.inp1_i   <= m_item.inp1_i;
        vif.inp2_i   <= m_item.inp2_i;
        vif.valid_i  <= 1 ; 
    //  end
    end
  endtask
endclass