module simple_pipeline(clk);

input clk;

// Registers
reg [7:0] R[0:3];     // 4 general registers
reg [7:0] MEM[0:15];  // small memory

// Instructions (opcode only for simplicity)
reg [1:0] instr_mem[0:7];

// Pipeline registers
reg [1:0] IF_ID, ID_EX, EX_MEM;

// ALU output
reg [7:0] ALU_out;

// Program Counter
reg [2:0] PC = 0;

// ---------------- IF Stage ----------------
always @(posedge clk) begin
    IF_ID <= instr_mem[PC];
    PC <= PC + 1;
end

// ---------------- ID Stage ----------------
always @(posedge clk) begin
    ID_EX <= IF_ID;
end

// ---------------- EX Stage ----------------
always @(posedge clk) begin
    case(ID_EX)
        2'b00: ALU_out <= R[0] + R[1]; // ADD
        2'b01: ALU_out <= R[0] - R[1]; // SUB
        2'b10: ALU_out <= R[0] & R[1]; // AND
        2'b11: ALU_out <= MEM[0];      // LOAD
    endcase
    EX_MEM <= ID_EX;
end

// ---------------- WB Stage ----------------
always @(posedge clk) begin
    R[2] <= ALU_out; // store result in R2
end

endmodule