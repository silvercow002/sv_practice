`timescale 1ns/100ps
module tb();

logic rst, clk;
logic [31:0] regs_31;


RSICV v(
    .clk(clk),
    .rst(rst),
    .regs_31(regs_31)
);


always begin
    clk = ~clk;
    #10;
end

initial begin
    rst = 0; clk = 0;
    #9;
    rst = 1;
    #5;
    rst = 0;
    #50000;
    $stop;

end

endmodule