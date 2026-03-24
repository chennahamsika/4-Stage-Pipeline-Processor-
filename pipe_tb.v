module tb;

reg clk;

simple_pipeline uut(clk);

always #5 clk = ~clk;

initial begin
    clk = 0;

    // Initialize registers
    uut.R[0] = 10;
    uut.R[1] = 5;
    uut.MEM[0] = 20;

    // Load instructions
    uut.instr_mem[0] = 2'b00; // ADD
    uut.instr_mem[1] = 2'b01; // SUB
    uut.instr_mem[2] = 2'b10; // AND
    uut.instr_mem[3] = 2'b11; // LOAD

    #50 $finish;
end

endmodule