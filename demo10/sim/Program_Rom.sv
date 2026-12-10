module Program_Rom(
   output logic [31:0] Rom_data,
   input [31:0] Rom_addr
);

   always_comb begin
      case (Rom_addr)
         32'h00000000 : Rom_data = 32'h00400093; // addi x1 x0 4
         32'h00000004 : Rom_data = 32'h00300113; // addi x2 x0 3
         32'h00000008 : Rom_data = 32'h00500193; // addi x3 x0 5
         32'h0000000C : Rom_data = 32'h02108533; // mul x10 x1 x1
         32'h00000010 : Rom_data = 32'h00000013; // addi x0 x0 0
         32'h00000014 : Rom_data = 32'h021505B3; // mul x11 x10 x1
         32'h00000018 : Rom_data = 32'h00000013; // addi x0 x0 0
         32'h0000001C : Rom_data = 32'h02B10633; // mul x12 x2 x11
         32'h00000020 : Rom_data = 32'h00000013; // addi x0 x0 0
         32'h00000024 : Rom_data = 32'h02A186B3; // mul x13 x3 x10
         32'h00000028 : Rom_data = 32'h00000013; // addi x0 x0 0
         32'h0000002C : Rom_data = 32'h40D006B3; // sub x13 x0 x13
         32'h00000030 : Rom_data = 32'h00000013; // addi x0 x0 0
         32'h00000034 : Rom_data = 32'h02208733; // mul x14 x1 x2
         32'h00000038 : Rom_data = 32'h00000013; // addi x0 x0 0
         32'h0000003C : Rom_data = 32'h02170733; // mul x14 x14 x1
         32'h00000040 : Rom_data = 32'h00000013; // addi x0 x0 0
         32'h00000044 : Rom_data = 32'h00D707B3; // add x15 x14 x13
         32'h00000048 : Rom_data = 32'h00000013; // addi x0 x0 0
         32'h0000004C : Rom_data = 32'h00C787B3; // add x15 x15 x12
         32'h00000050 : Rom_data = 32'h00000013; // addi x0 x0 0
         32'h00000054 : Rom_data = 32'hFF978793; // addi x15 x15 -7
         32'h00000058 : Rom_data = 32'h00000013; // addi x0 x0 0
         32'h0000005C : Rom_data = 32'h0227C7B3; // div x15 x15 x2
         32'h00000060 : Rom_data = 32'h00000013; // addi x0 x0 0
         32'h00000064 : Rom_data = 32'h0237E833; // rem x16 x15 x3
         default : Rom_data = 32'h00000013;      // NOP
      endcase
   end

endmodule