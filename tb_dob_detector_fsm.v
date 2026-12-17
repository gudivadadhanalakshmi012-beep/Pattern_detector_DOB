`timescale 1ns / 1ps

module tb_dob_detector_fsm;

    reg clk;
    reg rst;
    reg data_in;

    wire detected;

    integer i;

    reg [8:0] birthday;
    
    // DUT instantiation
    dob_detector_fsm uut (
                .clk(clk),
                .rst(rst),
                .data_in(data_in),
                .detected(detected)
    );

      // Clock generation
      
        always #5 clk = ~clk;
         initial begin
         clk = 0;
         rst = 1;
         data_in = 0;

        birthday = 9'b010010010;

        // reset
        #12;
        rst = 0;

        // Random input bits
        for (i = 0; i < 10; i = i + 1) begin
            @(negedge clk);
            data_in = $random & 1;
        end

        // birthday sequence
        for (i = 8; i >= 0; i = i - 1) begin
            @(negedge clk);
            data_in = birthday[i];
        end

        // Additional random bits
        for (i = 0; i < 10; i = i + 1) begin
            @(negedge clk);
            data_in = $random & 1;
        end

        #20;
        $finish;

    end

    // Monitor output
    initial begin
        $monitor("Time=%0t clk=%b rst=%b data_in=%b detected=%b",
                 $time, clk, rst, data_in, detected);
    end
    
endmodule
