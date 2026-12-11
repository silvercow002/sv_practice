`include "define.sv"
module RSICV(
    input logic clk,
    input logic rst,
    output logic [31:0] regs_31
);



logic [31:0] Rom_addr, Rom_data;
Program_Rom rom(
    .Rom_addr(Rom_addr),
    .Rom_data(Rom_data)
);


// PC register
logic [31:0] pc, pc_next, pc_r, pc_rr;
logic [31:0] jump_addr_, base_addr, j_addr;
logic  rst_pc_, rst_pc;
logic sel_pc, sel_pc_r;

assign rst_pc = rst | rst_pc_;
assign Rom_addr = pc;
assign pc_next = pc + 4;
always_ff @(posedge clk) begin
    if (rst_pc) begin
        pc <= 0;
    end else begin
        pc <= sel_pc_r ? jump_addr_ : pc_next;

    end
end


// IFID
logic [31:0] inst_r, inst_r_;
logic  flush_IFID_, flush_IFID_r;
logic  rst_or_flush_IFID;
assign inst_r_ = Rom_data;
assign rst_or_flush_IFID  = flush_IFID_r | rst;
always_ff @(posedge clk) begin
    if (rst_or_flush_IFID) begin
        inst_r <= `I_NOP;
        pc_r <= 0;
    end else begin
        inst_r <= inst_r_;
        pc_r <= pc;
    end

end



// INST_DEC
logic [6:0] opcode_, funct7_;
logic [4:0] addr_rd_, addr_rs1_, addr_rs2_;
logic [2:0] funct3_, funct3_r;
logic [31:0] imm_, IMM_I, IMM_B, IMM_JAL, IMM_LUI_AUIPC, IMM_S;
assign opcode_ = inst_r[6:0];
assign addr_rd_ = inst_r[11:7];
assign funct3_ = inst_r[14:12];
assign addr_rs1_= inst_r[19:15];
assign addr_rs2_ = inst_r[24:20];
assign funct7_ = inst_r[31:25];

assign IMM_I = {{20{inst_r[31]}}, inst_r[31:20]};
assign IMM_B = {{20{inst_r[31]} } , inst_r[7], inst_r[30:25], inst_r[11:8], 1'b0};
assign IMM_JAL = {{12{inst_r[31]}}, inst_r[19:12], inst_r[20], inst_r[30:21], 1'b0};
assign IMM_LUI_AUIPC = {inst_r[31:12], 12'b0};
assign IMM_S = {{20{inst_r[31]}}, inst_r[31:25], inst_r[11:7]};

always_comb begin
    case(opcode_)
        `Opcode_I: imm_ = IMM_I;
        `Opcode_B: imm_ = IMM_B;
        `Opcode_JAL: imm_ = IMM_JAL;
        `Opcode_JALR: imm_ = IMM_I;
        `Opcode_LUI: imm_ = IMM_LUI_AUIPC;
        `Opcode_AUIPC: imm_ = IMM_LUI_AUIPC;
        `Opcode_S: imm_ = IMM_S;
        `Opcode_L: imm_ = IMM_I;
        default: imm_ = IMM_I;
    endcase
end 



// controller
logic write_regf_en_, write_regf_en_r;
logic [1:0] sel_alu_b_, sel_alu_b_r;
logic sel_alu_a_, sel_alu_a_r;
logic sel_jump_, sel_jump_r;


logic [3:0] op_, op_r;
logic [31:0] rd_value_, rs1_value, rs2_value;

logic BEQ_FLAG, BNE_FLAG, BLT_FLAG, BGE_FLAG, BLTU_FLAG, BGEU_FLAG; 
assign BEQ_FLAG = (rs1_value == rs2_value) ;
assign BNE_FLAG = (rs1_value != rs2_value) ;
assign BLT_FLAG = ($signed(rs1_value) < $signed(rs2_value));
assign BGE_FLAG = ($signed(rs1_value) >= $signed(rs2_value));
assign BLTU_FLAG = (rs1_value < rs2_value) ;
assign BGEU_FLAG = (rs1_value >= rs2_value) ;

logic [4:0] addr_rd_r;
Reg_file reg_file(
    .clk(clk),
    .rst(rst),
    .write_regf_en_r(write_regf_en_r),
    .addr_rs1(addr_rs1_),
    .addr_rs2(addr_rs2_),
    .addr_rd_r(addr_rd_r),
    .rd_value_(rd_value_),

    .rs1_value(rs1_value),
    .rs2_value(rs2_value),
    .regs_31(regs_31)
);






// IDEX
logic write_ram_, write_ram_r;
logic [1:0] sel_rd_value_, sel_rd_value_r;
logic flush_IDEX_, flush_IDEX_r;
logic rst_or_flush_IDEX;
assign rst_or_flush_IDEX = flush_IDEX_r | rst;
logic [31:0] imm_r, rs1_value_r, rs2_value_r;
always_ff @(posedge clk) begin
    if (rst_or_flush_IDEX) begin
        // controller
        op_r <= 0;
        write_regf_en_r <= 0;
        sel_alu_b_r <= 0;
        sel_alu_a_r <= 0;
        sel_jump_r <= 0;
        // inst_dec
        addr_rd_r <= 0;
        imm_r <= 0;
        // reg_file
        rs1_value_r <= 0;
        rs2_value_r <= 0;

        pc_rr <= 0;
        sel_pc_r <= 0;

        flush_IDEX_r <= 0;
        flush_IFID_r <= 0;
                        
        sel_rd_value_r <= 0;
        funct3_r <= 0;
        write_ram_r <= 0;

    end else begin
        // controller
        op_r <= op_;
        write_regf_en_r <= write_regf_en_;
        sel_alu_b_r <= sel_alu_b_;
        sel_alu_a_r <= sel_alu_a_;
        sel_jump_r <= sel_jump_;
        // inst_dec
        addr_rd_r <= addr_rd_;
        imm_r <= imm_;
        // rsg_file
        rs1_value_r <= rs1_value;
        rs2_value_r <= rs2_value;

        pc_rr <= pc_r;
        sel_pc_r <= sel_pc;

        flush_IDEX_r <= flush_IDEX_;
        flush_IFID_r <= flush_IFID_;

        sel_rd_value_r <= sel_rd_value_;
        funct3_r <= funct3_;
        write_ram_r <= write_ram_;
    end
end




// jmmp address calculation
assign base_addr = sel_jump_r ? pc_rr : rs1_value_r;
assign j_addr = base_addr + imm_r;
assign jump_addr_ = {j_addr[31:1], (j_addr[0] & sel_jump_r)};


// ALU
logic [31:0] alu_out, alu_a, alu_b, read_data, mul_out, div_out;
assign rd_value_ = sel_rd_value_r == 0 ? alu_out : 
                    sel_rd_value_r == 1 ? read_data :
                    sel_rd_value_r == 2 ? mul_out : div_out;
always_comb begin
    alu_a = (sel_alu_a_r == 0) ? rs1_value_r : pc_rr;

    alu_b = (sel_alu_b_r == 2'd2) ? 32'd4 : 
            (sel_alu_b_r == 2'd1) ? rs2_value_r : imm_r;

    unique case(op_r)
        `ALUOP_ADD: 
            alu_out = alu_a + alu_b;
        `ALUOP_SUB:
            alu_out = $signed(alu_a) - $signed(alu_b);
        `ALUOP_AND:
            alu_out = alu_a & alu_b;
        `ALUOP_OR:
            alu_out = alu_a | alu_b;
        `ALUOP_XOR:
            alu_out = alu_a ^ alu_b;
        `ALUOP_A:
            alu_out = alu_a;
        `ALUOP_A_ADD_4:
            alu_out = alu_a + 4;
        `ALUOP_LTU:
            alu_out = alu_a < alu_b;
        `ALUOP_LT:
            alu_out = $signed(alu_a) < $signed(alu_b);
        `ALUOP_SLL:
            alu_out = alu_a << alu_b[4:0];
        `ALUOP_SRL:
            alu_out = alu_a >> alu_b[4:0];
        `ALUOP_SRA:
            alu_out = $signed(alu_a) >>> alu_b[4:0];
        `ALUOP_B:
            alu_out = alu_b;
        default:
            alu_out = alu_a;
    endcase
end


// LSU
lsu lsu(
    .clk(clk),
    .write_ram(write_ram_r),
    .funct3(funct3_r),
    .write_data(rs2_value_r),
    .ram_addr(alu_out),

    .read_data(read_data)
);

div div(
    .funct3(funct3_r),
    .rs1_value(rs1_value_r),
    .rs2_value(rs2_value_r),
    
    .div_out(div_out)
);

mul mul(
    .funct3(funct3_r),
    .rs1_value(rs1_value_r),
    .rs2_value(rs2_value_r),

    .mul_out(mul_out)
);

typedef enum { 
    t0, t1, t2, t3
} state_t;
state_t ps, ns;

always_ff @(posedge clk) begin
    if (rst) begin
        ps <= t0;
    end else begin
        ps <= ns;
    end
end



always_comb begin
    op_ = 0;
    rst_pc_ = 0;
    sel_pc = 0;
    flush_IFID_ = 0;
    flush_IDEX_ = 0;
    ns = ps;
    sel_alu_b_ = 0;
    sel_alu_a_ = 0;
    write_regf_en_ = 0;
    sel_jump_ = 0;
    sel_rd_value_ = 0;
    write_ram_ = 0;
    unique case(ps)
        t0: begin
            flush_IDEX_ = 1;
            flush_IFID_ = 1;
            rst_pc_ = 1;
            ns = t1;
        end
        t1: begin
            flush_IDEX_ = 1;
            flush_IFID_ = 1;
            rst_pc_ = 1;
            ns = t2;
            
        end
        t2: begin
            unique case(opcode_)
                `Opcode_I: begin
                    write_regf_en_ = 1;
                    unique case(funct3_)
                        `F_ANDI:
                            op_ = `ALUOP_AND;
                        `F_SLTI:
                            op_ = `ALUOP_LT;
                        `F_SLTIU:
                            op_ = `ALUOP_LTU;
                        `F_ORI:
                            op_ = `ALUOP_OR;
                        `F_XORI:
                            op_ = `ALUOP_XOR;
                        `F_SLLI:
                            op_ = `ALUOP_SLL;
                        `F_SRLI_SRAI: begin
                            if (funct7_ == `F7_SRLI) begin
                                op_ = `ALUOP_SRL;
                            end else if (funct7_ == `F7_SRAI) begin
                                op_ = `ALUOP_SRA;
                            end
                        end
                        default:
                            op_ = `ALUOP_ADD;
                    endcase
                end
                `Opcode_R_M: begin
                    write_regf_en_ = 1;
                    sel_alu_b_ = 1;
                    if (funct7_ == `F7_R_M) begin
                        unique case(funct3_)
                            `F_MUL: sel_rd_value_ = 2;
                            `F_MULH: sel_rd_value_ = 2;
                            `F_MULHSU: sel_rd_value_ = 2;
                            `F_MULHU: sel_rd_value_ = 2;
                            `F_DIV: sel_rd_value_ = 3;
                            `F_DIVU: sel_rd_value_ = 3;
                            `F_REM: sel_rd_value_ = 3;
                            `F_REMU: sel_rd_value_ = 3;
                        endcase
                    end else begin
                        unique case(funct3_)
                            `F_AND:
                                if (funct7_ == `F7_OPCODE_R) begin
                                    op_ = `ALUOP_AND;
                                end
                            `F_ADD_SUB:
                                if (funct7_ == `F7_ADD) begin
                                    op_ = `ALUOP_ADD;
                                end else if (funct7_ == `F7_SUB) begin
                                    op_ = `ALUOP_SUB;
                                end
                            `F_SLT:
                                if (funct7_ == `F7_OPCODE_R) begin
                                    op_ = `ALUOP_LT;
                                end
                            `F_SLTU:
                                if (funct7_ == `F7_OPCODE_R) begin
                                    op_ = `ALUOP_LTU;
                                end
                            `F_OR:
                                if (funct7_ == `F7_OPCODE_R) begin
                                    op_ = `ALUOP_OR;
                                end
                            `F_XOR:
                                if (funct7_ == `F7_OPCODE_R) begin
                                    op_ = `ALUOP_XOR;
                                end
                            `F_SLL:
                                if (funct7_ == `F7_OPCODE_R) begin
                                    op_ = `ALUOP_SLL;
                                end
                            `F_SRL_SRA:
                                if (funct7_ == `F7_OPCODE_R) begin
                                    op_ = `ALUOP_SRL;
                                end else if (funct7_ == `F7_SRA) begin
                                    op_ = `ALUOP_SRA;
                                end
                            default: ;
                        endcase
                    end
                end
                `Opcode_B: begin
                    sel_jump_ = 1;
                    unique case(funct3_) 
                        `F_BEQ:
                            if (BEQ_FLAG) begin
                                sel_pc = 1; flush_IDEX_ = 1; flush_IFID_ = 1;
                            end
                        `F_BNE:
                            if (BNE_FLAG) begin
                                sel_pc = 1; flush_IDEX_ = 1; flush_IFID_ = 1;
                            end
                        `F_BLT:
                            if (BLT_FLAG) begin
                                sel_pc = 1; flush_IDEX_ = 1; flush_IFID_ = 1;
                            end
                        `F_BGE:
                            if (BGE_FLAG) begin
                                sel_pc = 1; flush_IDEX_ = 1; flush_IFID_ = 1;
                            end
                            
                        `F_BLTU:
                            if (BLTU_FLAG) begin
                                sel_pc = 1; flush_IDEX_ = 1; flush_IFID_ = 1;
                            end
                        `F_BGEU:
                            if (BGEU_FLAG) begin
                                sel_pc = 1; flush_IDEX_ = 1; flush_IFID_ = 1;
                            end
                        

                    endcase
                end
                `Opcode_JAL: begin
                    sel_pc = 1;
                    flush_IDEX_ = 1;
                    flush_IFID_ = 1;
                    sel_alu_a_ = 1;
                    sel_alu_b_ = 2;
                    sel_jump_ = 1;
                    op_ = `ALUOP_ADD;
                    write_regf_en_ = 1;
                end
                `Opcode_JALR: begin
                    sel_pc = 1;
                    flush_IDEX_ = 1;
                    flush_IFID_ = 1;
                    sel_alu_a_ = 1;
                    sel_alu_b_ = 2;
                    op_ = `ALUOP_ADD;
                    write_regf_en_ = 1;
                end
                `Opcode_LUI: begin
                    op_ = `ALUOP_B;
                    write_regf_en_ = 1;
                end
                `Opcode_AUIPC: begin
                    sel_alu_a_ = 1;
                    op_ = `ALUOP_ADD;
                    write_regf_en_ = 1;
                end
                `Opcode_L: begin
                    op_ = `ALUOP_ADD;
                    write_regf_en_ = 1;
                    sel_rd_value_ = 1;
                    unique case(funct3_)
                        `F_LB: begin
                        end
                        `F_LH: begin

                        end
                        `F_LW: begin
                        end
                        `F_LBU: begin
                        end
                        `F_LHU: begin
                        end
                    endcase
                end
                `Opcode_S: begin
                    op_ = `ALUOP_ADD;
                    write_ram_ = 1;
                    unique case(funct3_)
                        `F_SB: begin
                        end
                        `F_SH: begin
                        end
                        `F_SW: begin
                        end

                    endcase
                end
            endcase
        end

    endcase

end

endmodule

