`timescale 1ns/100ps
module Program_Rom(
	input	logic [31:0] Rom_addr,
	output	logic [31:0] Rom_data
);    
  
    always_comb begin
        case (Rom_addr)
			32'h0  : Rom_data = 32'h00100f93;	//init:			addi x31, x0, 1
			32'h4  : Rom_data = 32'h00100193;	//				addi x3, x0, 1
			32'h8  : Rom_data = 32'h00000113;	//				addi x2, x0, 0
			32'hc  : Rom_data = 32'h00900093;	//				addi x1, x0, 9
			32'h10 : Rom_data = 32'h003f9fb3;	//shift_left:	sll x31, x31, x3
			32'h14 : Rom_data = 32'h00000013;	//				nop
			32'h18 : Rom_data = 32'h00110113;	//				addi x2, x2, 1
			32'h1c : Rom_data = 32'h00000013;	//				nop
			32'h20 : Rom_data = 32'h00000013;	//				nop 
			32'h24 : Rom_data = 32'hfe1146e3;	//				blt x2, x1, shift_left
			32'h28 : Rom_data = 32'h00000113;	//				addi x2, x0, 0
			32'h2c : Rom_data = 32'h003fdfb3;	//shift_right:	srl x31, x31, x3
			32'h30 : Rom_data = 32'h00000013;	//				nop
			32'h34 : Rom_data = 32'h00110113;	//				addi x2, x2, 1 
			32'h38 : Rom_data = 32'h00000013;	//				nop
			32'h3c : Rom_data = 32'h00000013;   //				nop
			32'h40 : Rom_data = 32'hfe1146e3;   //				blt x2, x1, shift_right
			32'h44 : Rom_data = 32'h00000113;   //				addi x2, x0, 0
			32'h48 : Rom_data = 32'hfc1044e3;   //				blt x0, x1, shift_left
            default: Rom_data = 32'h00000013;   //NOP
        endcase
    end
endmodule










































		



    					




     
