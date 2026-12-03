module Program_Rom(
   output logic [31:0] Rom_data,
   input [31:0] Rom_addr
);

   always_comb begin
      case (Rom_addr)
         32'h00000000 : Rom_data = 32'h00100F93; // addi x31 x0 1
         32'h00000004 : Rom_data = 32'h01000F93; // addi x31 x0 16
         32'h00000008 : Rom_data = 32'h10000F93; // addi x31 x0 256
         32'h0000000C : Rom_data = 32'h01000F93; // addi x31 x0 16
         32'h00000010 : Rom_data = 32'h00100F93; // addi x31 x0 1
         32'h00000014 : Rom_data = 32'h01000F93; // addi x31 x0 16
         32'h00000018 : Rom_data = 32'h10000F93; // addi x31 x0 256
         32'h0000001C : Rom_data = 32'h01000F93; // addi x31 x0 16
         32'h00000020 : Rom_data = 32'h00100F93; // addi x31 x0 1
         32'h00000024 : Rom_data = 32'h01000F93; // addi x31 x0 16
         32'h00000028 : Rom_data = 32'h10000F93; // addi x31 x0 256
         32'h0000002C : Rom_data = 32'h01000F93; // addi x31 x0 16
         32'h00000030 : Rom_data = 32'h00100F93; // addi x31 x0 1
         default : Rom_data = 32'h00000013;      // NOP
      endcase
   end

endmodule
