module Program_Rom(
   output logic [31:0] Rom_data,
   input [31:0] Rom_addr
);

   always_comb begin
      case (Rom_addr)
         32'h00000000 : Rom_data = 32'h20100F93; // addi x31, x0, 513
         32'h00000004 : Rom_data = 32'h10200F93; // addi x31, x0, 258
         32'h00000008 : Rom_data = 32'h08400F93; // addi x31, x0, 132
         32'h0000000C : Rom_data = 32'h04800F93; // addi x31, x0, 72
         32'h00000010 : Rom_data = 32'h03000F93; // addi x31, x0, 48
         32'h00000014 : Rom_data = 32'h04800F93; // addi x31, x0, 72
         32'h00000018 : Rom_data = 32'h08400F93; // addi x31, x0, 132
         32'h0000001C : Rom_data = 32'h10200F93; // addi x31, x0, 258
         32'h00000020 : Rom_data = 32'hFE0000E3; // beq  x0, x0, -32
         default      : Rom_data = 32'h00000013; // NOP
      endcase
   end

endmodule
