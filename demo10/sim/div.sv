`include "define.sv"
module div(
    input logic [2:0] funct3,
    input logic [31:0] rs1_value,
    input logic [31:0] rs2_value,

    output logic [31:0] div_out
);


always_comb begin
    div_out = 32'd0;
    unique case(funct3)
        `F_DIV: begin
            if (rs2_value == 32'd0)
                div_out = 32'hFFFF_FFFF;
            else if (rs1_value == 32'h8000_0000 && rs2_value == 32'hFFFF_FFFF)
                div_out = 32'h8000_0000;
            else
                div_out = $signed(rs1_value) / $signed(rs2_value);
        end
        `F_DIVU: div_out = (rs2_value == 32'd0) ? 32'hFFFF_FFFF : (rs1_value / rs2_value);
        `F_REM: begin
            if (rs2_value == 32'd0)
                div_out = rs1_value;
            else if (rs1_value == 32'h8000_0000 && rs2_value == 32'hFFFF_FFFF)
                div_out = 32'd0;
            else
                div_out = $signed(rs1_value) % $signed(rs2_value);
        end
        `F_REMU: div_out = (rs2_value == 32'd0) ? rs1_value : (rs1_value % rs2_value);
        default: div_out = 32'd0;
    endcase
end



endmodule