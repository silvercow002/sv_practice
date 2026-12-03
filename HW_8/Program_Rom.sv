`timescale 1ns/100ps
module Program_Rom(
	input	logic [31:0] Rom_addr,
	output	logic [31:0] Rom_data
);    
  
    always_comb begin
        case (Rom_addr)
			32'h0  : Rom_data = 32'h00100093;	//addi	x1, x0, 1	
			32'h4  : Rom_data = 32'h03300113;	//addi	x2, x0, 51	
			32'h8  : Rom_data = 32'hfff00193;	//addi	x3, x0, -1
			32'hc  : Rom_data = 32'hf8e00213;	//addi	x4, x0, -114 
			32'h10 : Rom_data = 32'h3e800293;	//addi	x5, x0, 1000

			32'h14 : Rom_data = 32'h00208333;	//add	x6, x1, x2

			32'h18 : Rom_data = 32'h403103b3;	//sub	x7, x2, x3
			32'h1c : Rom_data = 32'h0040a433;	//slt	x8, x1, x4
			32'h20 : Rom_data = 32'h005234b3;	//sltu	x9, x4, x5  
			32'h24 : Rom_data = 32'h0020f533;	//and	x10, x1, x2
			32'h28 : Rom_data = 32'h003165b3;	//or    x11, x2, x3
			32'h2c : Rom_data = 32'h0040c633;	//xor   x12, x1, x4
			32'h30 : Rom_data = 32'h001316b3;   //sll   x13, x6, x1
			32'h34 : Rom_data = 32'h0023d733;   //srl	x14, x7, x2  
			32'h38 : Rom_data = 32'h403457b3;   //sra	x15, x8, x3
            default: Rom_data = 32'h00000013;   //NOP
        endcase
    end
endmodule


     






	
		



     	




  















