module Program_Rom(
   output logic [31:0] Rom_data,
   input [31:0] Rom_addr
);

   always_comb begin
      case (Rom_addr)
         // init
         32'h00000000 : Rom_data = 32'h00100213; // addi x4 x0 1   x4 = 1
         // a:
         32'h00000004 : Rom_data = 32'h00110113; // addi x2 x2 1
         32'h00000008 : Rom_data = 32'h00020F93; // addi x31 x4 0  loop 結束後寫到 x31
         32'h0000000C : Rom_data = 32'h00010193; // addi x3 x2 0
         32'h00000010 : Rom_data = 32'h00020093; // addi x1 x4 0 同時避開為帳
         // b:
         32'h00000014 : Rom_data = 32'hFE0188E3; // beq x3 x0 a(-16)
         32'h00000018 : Rom_data = 32'h00120233; // add x4 x4 x1
         32'h0000001C : Rom_data = 32'hFFF18193; // addi x3 x3 -1
         32'h00000020 : Rom_data = 32'hFF5FF06F; // jal x0 loop(-14)
         default : Rom_data = 32'h00000013;      // NOP
      endcase
   end

endmodule
