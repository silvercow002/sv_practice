module Program_Rom(
   output logic [31:0] Rom_data,
   input [31:0] Rom_addr
);

   always_comb begin
      case (Rom_addr)
         32'h00000000 : Rom_data = 32'h012345B7; // lui  x11, 0x01234
         32'h00000004 : Rom_data = 32'h89ABD637; // lui  x12, 0x89abd
         32'h00000008 : Rom_data = 32'h700006B7; // lui  x13, 0x70000
         32'h0000000C : Rom_data = 32'h00020737; // lui  x14, 0x00020
         32'h00000010 : Rom_data = 32'h56758593; // addi x11, x11, 0x567
         32'h00000014 : Rom_data = 32'hDEF60613; // addi x12, x12, -529
         32'h00000018 : Rom_data = 32'h00000013; // addi x0, x0, 0
         32'h0000001C : Rom_data = 32'h02C70FB3; // mul x31, x14, x12
         32'h00000020 : Rom_data = 32'h02C738B3; // mulhu x17, x14, x12
         32'h00000024 : Rom_data = 32'h02B70933; // mul x18, x14, x11
         32'h00000028 : Rom_data = 32'h02B739B3; // mulhu x19, x14, x11
         32'h0000002C : Rom_data = 32'h02C68A33; // mul x20, x13, x12
         32'h00000030 : Rom_data = 32'h02C6BAB3; // mulhu x21, x13,  x12
         32'h00000034 : Rom_data = 32'h02B68B33; // mul x22, x13, x11
         32'h00000038 : Rom_data = 32'h02B6BBB3; // mulhu x23, x13, x11
         32'h0000003C : Rom_data = 32'h01288F33; // add x30, x17, x18
         32'h00000040 : Rom_data = 32'h00000013; // addi x0, x0, 0
         32'h00000044 : Rom_data = 32'h011F3133; // sltu x2, x30, x17
         32'h00000048 : Rom_data = 32'h00000013; // addi x0, x0, 0
         32'h0000004C : Rom_data = 32'h002181B3; // add x3, x3, x2
         32'h00000050 : Rom_data = 32'h014F0F33; // add x30, x30, x20
         32'h00000054 : Rom_data = 32'h00000013; // addi x0, x0, 0
         32'h00000058 : Rom_data = 32'h014F3133; // sltu x2, x30, x20
         32'h0000005C : Rom_data = 32'h00000013; // addi x0, x0, 0
         32'h00000060 : Rom_data = 32'h002181B3; // add x3, x3, x2
         32'h00000064 : Rom_data = 32'h01318EB3; // add x29, x3, x19
         32'h00000068 : Rom_data = 32'h00000013; // addi x0, x0, 0
         32'h0000006C : Rom_data = 32'h003EB133; // sltu x2, x29, x3
         32'h00000070 : Rom_data = 32'h00000013; // addi x0, x0, 0
         32'h00000074 : Rom_data = 32'h002001B3; // add x3, x0, x2
         32'h00000078 : Rom_data = 32'h01DA8EB3; // add x29, x21, x29
         32'h0000007C : Rom_data = 32'h00000013; // addi x0, x0, 0
         32'h00000080 : Rom_data = 32'h015EB133; // sltu x2, x29, x21
         32'h00000084 : Rom_data = 32'h00000013; // addi x0, x0, 0
         32'h00000088 : Rom_data = 32'h002181B3; // add x3, x3, x2
         32'h0000008C : Rom_data = 32'h01DB0EB3; // add x29, x22, x29
         32'h00000090 : Rom_data = 32'h00000013; // addi x0, x0, 0
         32'h00000094 : Rom_data = 32'h016EB133; // sltu x2, x29, x22
         32'h00000098 : Rom_data = 32'h00000013; // addi x0, x0, 0
         32'h0000009C : Rom_data = 32'h002181B3; // add x3, x3, x2
         32'h000000A0 : Rom_data = 32'h00000013; // addi x0, x0, 0
         32'h000000A4 : Rom_data = 32'h003B8E33; // add x28, x23, x3
         default : Rom_data = 32'h00000013;      // NOP
      endcase
   end

endmodule