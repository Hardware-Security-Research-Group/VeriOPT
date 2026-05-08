module TopModule(
    input [5:0] y,   // 6-bit input representing the one-hot encoded state
    input w,         // 1-bit input
    output Y1,       // Output corresponding to next-state signal for y[1]
    output Y3        // Output corresponding to next-state signal for y[3]
);

    // Step 3: Implement Next-State Logic for Y1
    // Y1 = (~w & y[0]) | (w & y[2])
    assign Y1 = (~w & y[0]) | (w & y[2]);

    // Step 4: Implement Next-State Logic for Y3
    // Y3 = (w & y[1]) | (w & y[2]) | (w & y[5])
    assign Y3 = (w & y[1]) | (w & y[2]) | (w & y[5]);

endmodule