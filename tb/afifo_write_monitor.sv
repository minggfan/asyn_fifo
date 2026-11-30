
class afifo_write_monitor extends uvm_monitor;
`uvm_component_utils(afifo_write_monitor)
 
uvm_analysis_port#(transaction) send;
transaction tr;
virtual asyn_fifo_interface afifo_vif;
 
    function new(input string inst = "afifo_write_monitor", uvm_component parent = null);
    super.new(inst,parent);
    endfunction
    
    virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    tr = transaction::type_id::create("tr");
    send = new("send", this);
    if(!uvm_config_db#(virtual asyn_fifo_interface)::get(this,"","afifo_vif",afifo_vif))//uvm_test_top.env.agent.drv.aif
      `uvm_error("drv","Unable to access Interface");
    endfunction
    
    
    virtual task run_phase(uvm_phase phase);
    forever begin
    #20;
    tr.a = afifo_vif.a;
    tr.b = afifo_vif.b;
    tr.y = afifo_vif.y;
    `uvm_info("MON", $sformatf("a : %0d  b : %0d  y : %0d", tr.a, tr.b, tr.y), UVM_NONE);
    send.write(tr);
    end
   endtask 
 
endclass