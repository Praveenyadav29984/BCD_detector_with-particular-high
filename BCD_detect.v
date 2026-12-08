module bcd_detector (
    input  wire [3:0] bcd,
    output wire detect
);

    assign detect = bcd[0] &
                   (bcd[3] | bcd[2]);

endmodule