`include "define.sv"
module mul(
    input logic [2:0] funct3,
    input logic [31:0] rs1_value,
    input logic [31:0] rs2_value,

    output logic [31:0] mul_out
);



logic [63:0] product;

always_comb begin
    product = 64'd0;
    unique case(funct3)
        `F_MUL: product = $signed(rs1_value) * $signed(rs2_value);
        `F_MULH: product = $signed(rs1_value) * $signed(rs2_value);
        `F_MULHSU: product = $signed({{32{rs1_value[31]}}, rs1_value}) * $signed({32'b0, rs2_value});
        `F_MULHU: product = rs1_value * rs2_value;
        default: product = 64'd0;
    endcase

end

assign mul_out = (funct3 == `F_MUL) ? product[31:0] : product[63:32];


endmodule
