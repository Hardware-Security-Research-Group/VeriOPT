// Define the barrel_shifter module
module barrel_shifter(
    input [N-1:0] data,
    input [M-1:0] shamt,
    input dir,
    input arith, // Optional: used when performing right arithmetic shifts
    output [N-1:0] out
);

// Step 1: Define Parameters and Signals
parameter N = 8; // data bit-width
parameter M = $clog2(N); // shift amount control width

// Step 2: Determine Shift Direction and Type
wire left_shift; // left shift direction
assign left_shift = ~dir; // 0 indicates left shift, 1 indicates right shift

// Step 3: Calculate Shift Amount
wire [M-1:0] shift_amount; // calculated shift amount
assign shift_amount = shamt;

// Step 4: Implement Left Shift Logic
wire [N-1:0] left_shifted_data; // left shifted data
// Use a series of multiplexers to select the shifted bits
genvar i;
generate
    for (i = 0; i < N; i++) begin
        // Step 5: Implement Right Shift Logic
        wire [N-1:0] right_shifted_data; // right shifted data
        // Use a series of multiplexers to select the shifted bits
        if (i < N - shift_amount) begin
            assign left_shifted_data[i] = data[i + shift_amount];
        end else begin
            assign left_shifted_data[i] = 1'b0; // fill vacant positions with zeros
        end
        
        // Step 6: Implement Multiplexer Structure
        // Use a logarithmic structure to arrange the multiplexers
        if (dir) begin // right shift
            // Step 7: Assign Output Signal
            if (arith) begin // arithmetic right shift
                assign right_shifted_data[i] = (data[N-1] == 1'b1) ? 1'b1 : data[N - shift_amount + i];
            end else begin // logical right shift
                assign right_shifted_data[i] = (i >= shift_amount) ? data[i - shift_amount] : 1'b0;
            end
        end
    end
endgenerate

// Step 8: Optimize for Low Propagation Delay
// Use optimization techniques to minimize the propagation delay
assign out = (left_shift) ? left_shifted_data : right_shifted_data;

endmodule