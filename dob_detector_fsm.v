`timescale 1ns / 1ps
module dob_detector_fsm(
    input clk,
    input rst,
    input data_in,
    output reg detected
);

    reg [3:0] state;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= 0;
            detected <= 0;
        end
        else begin
            detected <= 0;

            case (state)

                0: begin
                    if (data_in == 0)
                        state <= 1;
                    else
                        state <= 0;
                end

                1: begin
                    if (data_in == 0)
                        state <= 1;
                    else
                        state <= 2;
                end

                2: begin
                    if (data_in == 0)
                        state <= 3;
                    else
                        state <= 0;
                end

                3: begin
                    if (data_in == 0)
                        state <= 4;
                    else
                        state <= 2;
                end

                4: begin
                    if (data_in == 0)
                        state <= 1;
                    else
                        state <= 5;
                end

                5: begin
                    if (data_in == 0)
                        state <= 6;
                    else
                        state <= 0;
                end

                6: begin
                    if (data_in == 0)
                        state <= 7;
                    else
                        state <= 2;
                end

                7: begin
                    if (data_in == 0)
                        state <= 1;
                    else
                        state <= 8;
                end

                8: begin
                    if (data_in == 0) begin
                        detected <= 1;
                        state <= 1;
                    end
                    else
                        state <= 0;
                end

                default: state <= 0;

            endcase
        end
    end
endmodule
