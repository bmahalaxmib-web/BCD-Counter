`timescale 1ns/1ps

module bcd_counter (
    input  wire       clk,
    input  wire       rst,
    input  wire       enable,

    // [7:4] = tens digit
    // [3:0] = ones digit
    output reg [7:0] bcd_count
);

    always @(posedge clk) begin

        if (rst) begin
            bcd_count <= 8'h00;
        end

        else if (enable) begin

            // Ones digit reaches 9
            if (bcd_count[3:0] == 4'd9) begin

                bcd_count[3:0] <= 4'd0;

                // Tens digit reaches 9
                if (bcd_count[7:4] == 4'd9)
                    bcd_count[7:4] <= 4'd0;
                else
                    bcd_count[7:4] <= bcd_count[7:4] + 1'b1;

            end

            else begin
                bcd_count[3:0] <= bcd_count[3:0] + 1'b1;
            end

        end

    end

endmodule