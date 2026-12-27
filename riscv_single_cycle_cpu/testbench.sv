`timescale 1ns/1ps

module testbench;

    logic clk;
    logic rst;

    riscv_single_cycle dut (
        .clk(clk),
        .rst(rst)
    );

    initial clk = 0;

    always #5 clk = ~clk;

    initial begin

        $dumpfile("dump.vcd");
        $dumpvars(0, testbench);

        rst = 1;
        #12;
        rst = 0;

        repeat (8) @(posedge clk);
        #1;

        $display("x0 = %0d", dut.rf.registers[0]);
        $display("x1 = %0d", dut.rf.registers[1]);
        $display("x2 = %0d", dut.rf.registers[2]);
        $display("x3 = %0d", dut.rf.registers[3]);
        $display("x4 = %0d", dut.rf.registers[4]);
        $display("x5 = %0d", dut.rf.registers[5]);
        $display("x6 = %0d", dut.rf.registers[6]);
        $display("x7 = %0d", dut.rf.registers[7]);
        $display("RAM[4] = %0d", dut.dmem.ram[1]);

        if (
            dut.rf.registers[0] === 32'd0 &&
            dut.rf.registers[1] === 32'd10 &&
            dut.rf.registers[2] === 32'd6 &&
            dut.rf.registers[3] === 32'd16 &&
            dut.rf.registers[4] === 32'd4 &&
            dut.rf.registers[5] === 32'd16 &&
            dut.rf.registers[6] === 32'd0 &&
            dut.rf.registers[7] === 32'd20 &&
            dut.dmem.ram[1] === 32'd16 &&
            dut.pc === 32'd36
        )
            $display("TEST BASARILI!");
        else
            $fatal(1, "TEST BASARISIZ!");

        $finish;
    end

endmodule