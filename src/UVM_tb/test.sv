class test extends uvm_test;
  `uvm_component_utils(test)
  function new(string name = "test", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  env  	  e0;
  sequ     seq;
  seq_rst seq_rst1;

  virtual	comp_if  vif;

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    e0 = env::type_id::create("e0", this);

    if (!uvm_config_db#(virtual comp_if)::get(this, "", "comp_vif", vif))
      `uvm_fatal("TEST", "Did not get vif")
    uvm_config_db#(virtual comp_if)::set(this, "e0.a0.*", "comp_vif", vif);

    seq = sequ::type_id::create("seq");
    seq.randomize();

    seq_rst1 = seq_rst::type_id::create("seq_rst");
    seq_rst1.randomize();
    
  endfunction

  virtual task run_phase(uvm_phase phase);
     phase.raise_objection(this);
    fork 
      seq.start(e0.a0.s0);
      seq_rst1.start(e0.a_rst.s_rst);
    join_any
    phase.drop_objection(this);
  endtask
endclass