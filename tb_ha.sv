`timescale 1ns/1ps

module tb_ha;

    ha_if ifc(); //instantiate the interface

    halfadder dut (
        .a_in (ifc.a_in),
        .b_in (ifc.b_in),
        .s_out (ifc.s_out),
        .c_out (ifc.c_out)
    ); 
    
     task automatic drive(ha_if vif, input bit A, B); 
        vif.a_in = A; 
        vif.b_in = B; 
        #1; 
     endtask

     task automatic monitor(ha_if vif, string tag ="");
         $display("[%0t] %s: a_in=%0b b_in=%0b -> s_out=%0b c_out=%0b",
                 $time, tag, vif.a_in, vif.b_in, vif.s_out, vif.c_out);

     endtask

     task automatic check(ha_if vif); 
         bit expected_sum = (vif.a_in ^ vif.b_in);
         bit expected_carryout = (vif.a_in & vif.b_in);

         assert (vif.s_out === expected_sum)
             else $fatal(1, "SUM Mismatch: a_in=%0b b_in=%0b | expected=%0b recieved=%0b", 
                     vif.a_in, vif.b_in, expected_sum, vif.s_out);

         assert (vif.c_out === expected_carryout)
             else $fatal(1, "CARRY Mismatch: a_in=%0b b_in=%0b | expected=%0b recieved=%0b", 
                     vif.a_in, vif.b_in, expected_carryout, vif.c_out);
     endtask 

     initial begin
         drive(ifc, 0,0); check(ifc); monitor(ifc, "case0");
         drive(ifc, 0,1); check(ifc); monitor(ifc, "case1");
         drive(ifc, 1,0); check(ifc); monitor(ifc, "case2");
         drive(ifc, 1,1); check(ifc); monitor(ifc, "case3");
         $finish;
     end
    
endmodule
