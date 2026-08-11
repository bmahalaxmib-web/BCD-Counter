`timescale 1ns/1ps

module bcd_counter_tb;

    reg clk;
    reg rst;
    reg enable;

    wire [7:0] bcd_count;

    bcd_counter dut (
        .clk(clk),
        .rst(rst),
        .enable(enable),
        .bcd_count(bcd_count)
    );

    // 50 MHz clock
    always #10 clk = ~clk;

    initial begin

        $dumpfile("bcd_counter.vcd");
        $dumpvars(0, bcd_counter_tb);

        clk    = 1'b0;
        rst    = 1'b1;
        enable = 1'b0;

        $display("----------------------------------------");
        $display("          BCD COUNTER TEST");
        $display("----------------------------------------");

        // Reset
        #25;

        rst    = 1'b0;
        enable = 1'b1;

        // Display selected values
        repeat (100) begin

            @(posedge clk);
            #1;

            if ((bcd_count == 8'h01) ||
                (bcd_count == 8'h09) ||
                (bcd_count == 8'h10) ||
                (bcd_count == 8'h19) ||
                (bcd_count == 8'h20) ||
                (bcd_count == 8'h49) ||
                (bcd_count == 8'h50) ||
                (bcd_count == 8'h89) ||
                (bcd_count == 8'h90) ||
                (bcd_count == 8'h99)) begin

                $display(
                    "TIME=%0t ns | BCD = %02h | DECIMAL = %0d%0d",
                    $time,
                    bcd_count,
                    bcd_count[7:4],
                    bcd_count[3:0]
                );

            end

        end

        // Check rollover
        @(posedge clk);
        #1;

        $display(
            "TIME=%0t ns | BCD = %02h | ROLLOVER CHECK",
            $time,
            bcd_count
        );

        $display("----------------------------------------");
        $display("       SIMULATION COMPLETE");
        $display("----------------------------------------");

        $finish;

    end

endmodule