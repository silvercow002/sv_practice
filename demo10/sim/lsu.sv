`include "define.sv"
module lsu (
    input logic clk,
    input logic write_ram,
    input logic [2:0] funct3,
    input logic [31:0] write_data,
    input logic [31:0] ram_addr,
    output logic [31:0] read_data
);
logic  write_ram_0, write_ram_1, write_ram_2, write_ram_3;
logic [7:0] read_data_0, read_data_1, read_data_2, read_data_3;
logic [7:0] write_data_0, write_data_1, write_data_2, write_data_3;
logic [29:0] ram_addr_0, ram_addr_1, ram_addr_2, ram_addr_3;

ram ram_0 (
    .clk(clk),
    .write(write_ram_0),
    .write_data(write_data_0),
    .ram_addr(ram_addr_0),
    .read_data(read_data_0)
);
ram ram_1 (
    .clk(clk),
    .write(write_ram_1),
    .write_data(write_data_1),
    .ram_addr(ram_addr_1),
    .read_data(read_data_1)
);
ram ram_2 (
    .clk(clk),
    .write(write_ram_2),
    .write_data(write_data_2),
    .ram_addr(ram_addr_2),
    .read_data(read_data_2)
);
ram ram_3 (
    .clk(clk),
    .write(write_ram_3),
    .write_data(write_data_3),
    .ram_addr(ram_addr_3),
    .read_data(read_data_3)
);


// ADDR_MUX
logic [31:0] ram_addr_p0;
logic [31:0] ram_addr_p1;
logic [31:0] ram_addr_p2;
logic [31:0] ram_addr_p3;

assign ram_addr_p0 = ram_addr;
assign ram_addr_p1 = ram_addr + 1;
assign ram_addr_p2 = ram_addr + 2;
assign ram_addr_p3 = ram_addr + 3;

always_comb begin
    unique case ( ram_addr_p0[1:0])
        2'b00: begin
            ram_addr_0 = ram_addr_p0[31:2];
            ram_addr_1 = ram_addr_p1[31:2];
            ram_addr_2 = ram_addr_p2[31:2];
            ram_addr_3 = ram_addr_p3[31:2];
        end

        2'b01: begin
            ram_addr_0 = ram_addr_p3[31:2];
            ram_addr_1 = ram_addr_p0[31:2];
            ram_addr_2 = ram_addr_p1[31:2];
            ram_addr_3 = ram_addr_p2[31:2];
        end
        2'b10: begin
            ram_addr_0 = ram_addr_p2[31:2];
            ram_addr_1 = ram_addr_p3[31:2];
            ram_addr_2 = ram_addr_p0[31:2];
            ram_addr_3 = ram_addr_p1[31:2];
        end
        2'b11: begin
            ram_addr_0 = ram_addr_p1[31:2];
            ram_addr_1 = ram_addr_p2[31:2];
            ram_addr_2 = ram_addr_p3[31:2];
            ram_addr_3 = ram_addr_p0[31:2];
        end
        default: begin
            ram_addr_0 = ram_addr_p0[31:2];
            ram_addr_1 = ram_addr_p1[31:2];
            ram_addr_2 = ram_addr_p2[31:2];
            ram_addr_3 = ram_addr_p3[31:2];
        end
    endcase
end

// EN_MUX

logic en_bank_0;
logic en_bank_1;
logic en_bank_2;
logic en_bank_3;

assign write_ram_0 = en_bank_0 & write_ram;
assign write_ram_1 = en_bank_1 & write_ram;
assign write_ram_2 = en_bank_2 & write_ram;
assign write_ram_3 = en_bank_3 & write_ram;

always_comb begin
    en_bank_0 = 0;
    en_bank_1 = 0;
    en_bank_2 = 0;
    en_bank_3 = 0;

    unique case (funct3) 
        `F_SB: begin
            unique case (ram_addr[1:0]) 
                2'b00: en_bank_0 = 1;
                2'b01: en_bank_1 = 1;
                2'b10: en_bank_2 = 1;
                2'b11: en_bank_3 = 1;
                default: ;
            endcase
        end
        `F_SH: begin
            unique case (ram_addr[1:0])
                2'b00: begin
                    en_bank_0 = 1;
                    en_bank_1 = 1;
                end
                2'b01: begin
                    en_bank_1 = 1;
                    en_bank_2 = 1;
                end
                2'b10: begin
                    en_bank_2 = 1;
                    en_bank_3 = 1;
                end
                2'b11: begin
                    en_bank_3 = 1;
                    en_bank_0 = 1;
                end
                default: ;
            endcase
        end
        `F_SW: begin
            en_bank_0 = 1;
            en_bank_1 = 1;
            en_bank_2 = 1;
            en_bank_3 = 1;
        end
        default: ;
    endcase
end

// WDATA_MUX
always_comb begin
    unique case (ram_addr[1:0]) 
        2'b00: begin
            write_data_0 = write_data[7:0];
            write_data_1 = write_data[15:8];
            write_data_2 = write_data[23:16];
            write_data_3 = write_data[31:24];
        end
        2'b01: begin
            write_data_0 = write_data[31:24];
            write_data_1 = write_data[7:0];
            write_data_2 = write_data[15:8];
            write_data_3 = write_data[23:16];
        end
        2'b10: begin
            write_data_0 = write_data[23:16];
            write_data_1 = write_data[31:24];
            write_data_2 = write_data[7:0];
            write_data_3 = write_data[15:8];
        end
        2'b11: begin
            write_data_0 = write_data[15:8];
            write_data_1 = write_data[23:16];
            write_data_2 = write_data[31:24];
            write_data_3 = write_data[7:0];
        end
        default: begin
            write_data_0 = write_data[7:0];
            write_data_1 = write_data[15:8];
            write_data_2 = write_data[23:16];
            write_data_3 = write_data[31:24];
        end
    endcase 

end 

// RDATA_MUX
always_comb begin
    read_data = 32'd0;
    unique case (funct3) 
        `F_LB: begin
            unique case (ram_addr[1:0])
                2'b00: read_data = {{24{read_data_0[7]}}, read_data_0};
                2'b01: read_data = {{24{read_data_1[7]}}, read_data_1};
                2'b10: read_data = {{24{read_data_2[7]}}, read_data_2};
                2'b11: read_data = {{24{read_data_3[7]}}, read_data_3};
                default: read_data = 32'd0;
            endcase
        end
        `F_LH: begin
            unique case (ram_addr[1:0])
                2'b00: read_data = {{16{read_data_1[7]}}, read_data_1, read_data_0};
                2'b01: read_data = {{16{read_data_2[7]}}, read_data_2, read_data_1};
                2'b10: read_data = {{16{read_data_3[7]}}, read_data_3, read_data_2};
                2'b11: read_data = {{16{read_data_0[7]}}, read_data_0, read_data_3};
                default: read_data = 32'd0;
            endcase
        end
        `F_LW: begin
            unique case (ram_addr[1:0])
                2'b00: read_data = {read_data_3, read_data_2, read_data_1, read_data_0};
                2'b01: read_data = {read_data_0, read_data_3, read_data_2, read_data_1};
                2'b10: read_data = {read_data_1, read_data_0, read_data_3, read_data_2};
                2'b11: read_data = {read_data_2, read_data_1, read_data_0, read_data_3};
                default: read_data = 32'd0;
            endcase
        end
        `F_LBU: begin
            unique case (ram_addr[1:0])
                2'b00: read_data = {24'h0, read_data_0};
                2'b01: read_data = {24'h0, read_data_1};
                2'b10: read_data = {24'h0, read_data_2};
                2'b11: read_data = {24'h0, read_data_3};
                default: read_data = 32'd0;
            endcase
        end
        `F_LHU: begin
            unique case (ram_addr[1:0])
                2'b00: read_data = {16'h0, read_data_1, read_data_0};
                2'b01: read_data = {16'h0, read_data_2, read_data_1};
                2'b10: read_data = {16'h0, read_data_3, read_data_2};
                2'b11: read_data = {16'h0, read_data_0, read_data_3};
                default: read_data = 32'd0;
            endcase
        end
        default: read_data = 32'd0;
    endcase
end


endmodule