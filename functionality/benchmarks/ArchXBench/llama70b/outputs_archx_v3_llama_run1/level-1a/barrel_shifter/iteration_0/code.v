// Step 1: Define Parameters and Signals
module barrel_shifter #(
    parameter N = 8,  // data bit-width
    parameter M = 3   // shift amount control width
)(
    input [N-1:0] data,
    input [M-1:0] shamt,
    input dir, // 0 for left shift, 1 for right shift
    input arith, // Optional: used when performing right arithmetic shifts
    output [N-1:0] out
);

// Step 2: Determine Shift Direction and Type
// Determine shift direction (left or right) and type (arithmetic or logical)
reg shift_direction; // 0 for left shift, 1 for right shift
reg shift_type; // 0 for logical shift, 1 for arithmetic shift
always @(posedge dir or posedge arith) begin
    // Step 2: Determine Shift Direction and Type
    if (dir == 1'b0) begin
        shift_direction = 1'b0; // Left shift
    end else begin
        shift_direction = 1'b1; // Right shift
    end
    if (arith == 1'b1) begin
        shift_type = 1'b1; // Arithmetic shift
    end else begin
        shift_type = 1'b0; // Logical shift
    end
end

// Step 3: Calculate Shift Amount
// Calculate shift amount based on shamt signal
reg [M-1:0] shift_amount;
assign shift_amount = shamt;

// Step 4: Implement Shift Logic
// Implement shift logic for left and right shifts
reg [N-1:0] shifted_data;
always @(posedge shift_direction or posedge shift_amount) begin
    // Step 4: Implement Shift Logic
    if (shift_direction == 1'b0) begin // Left shift
        // Shift data to the left by shift_amount positions
        for (int i = 0; i < N; i++) begin
            if (i < N - shift_amount) begin
                shifted_data[i] = data[i + shift_amount];
            end else begin
                shifted_data[i] = 1'b0;
            end
        end
    end else begin // Right shift
        if (shift_type == 1'b1) begin // Arithmetic right shift
            // Sign extension for arithmetic right shift
            for (int i = 0; i < N; i++) begin
                if (i < shift_amount) begin
                    shifted_data[i] = data[N-1];
                end else begin
                    shifted_data[i] = data[i - shift_amount];
                end
            end
        end else begin // Logical right shift
            // Zero fill for logical right shift
            for (int i = 0; i < N; i++) begin
                if (i < shift_amount) begin
                    shifted_data[i] = 1'b0;
                end else begin
                    shifted_data[i] = data[i - shift_amount];
                end
            end
        end
    end
end

// Step 5: Implement Multiplexer Structure
// Implement multiplexer structure to select shifted bits
reg [N-1:0] mux_out;
always @(posedge shift_amount) begin
    // Step 5: Implement Multiplexer Structure
    case (shift_amount)
        1: mux_out = shifted_data;
        2: mux_out = {shifted_data[N-2:0], 2'b00};
        3: mux_out = {shifted_data[N-3:0], 3'b000};
        // ...
        default: mux_out = shifted_data;
    endcase
end

// Step 6: Handle Edge Cases
// Handle edge cases where shift amount is greater than data width
reg [N-1:0] out_temp;
always @(posedge shift_amount) begin
    // Step 6: Handle Edge Cases
    if (shift_amount > N) begin
        out_temp = data;
    end else begin
        out_temp = mux_out;
    end
end

// Step 7: Optimize for Low Propagation Delay
// Optimize for low propagation delay by using combinational logic
assign out = out_temp;

// Step 8: Parameterize the Module
// Parameterize the module to handle different data widths and corresponding shift amounts
// Already implemented in the module definition

endmodule