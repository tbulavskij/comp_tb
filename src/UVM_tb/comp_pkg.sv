package comp_pkg;

  `include "uvm_macros.svh"
  import uvm_pkg::*;

  `include "item.sv"
  `include "seq.sv"
  `include "driver.sv"
  `include "monitor.sv"
  `include "rst_agent/item_rst.sv"
  `include "rst_agent/driver_rst.sv"
  `include "rst_agent/monitor_rst.sv"
  `include "rst_agent/agent_rst.sv"
  `include "rst_agent/seq_rst.sv"
  `include "scoreboard.sv"
  `include "agent.sv"
  `include "coverage_collector.sv"
  `include "env.sv"
  `include "test.sv"

endpackage : comp_pkg