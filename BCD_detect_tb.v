`timescale 1ns/1ps

module tb_bcd_detector;

    reg [3:0] bcd;
    wire detect;
    reg expected;
    integer i;

    bcd_detector dut (
        .bcd(bcd),
        .detect(detect)
    );

    initial begin

        for (i = 0; i < 10; i = i + 1) begin

            bcd = i[3:0];

            expected = (i == 5) ||
                       (i == 7) ||
                       (i == 9);

            #10;

            if (detect !== expected)
                $display("FAIL: BCD=%d", bcd);
            else
                $display("PASS: BCD=%d Y=%b",
                          bcd, detect);

        end

        $finish;

    end

endmodule