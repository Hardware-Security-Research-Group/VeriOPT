// Dual-port RAM module implementation with a depth of 8 and bit width of 6 bits
module RAM (
    input clk,            // Clock signal
    input rst_n,          // Active-low reset signal
    input write_en,       // Write enable signal
    input [2:0] write_addr, // Write address signal (3 bits for DEPTH = 8)
    input [5:0] write_data, // Write data signal (WIDTH = 6)
    input read_en,        // Read enable signal
    input [2:0] read_addr, // Read address signal (3 bits for DEPTH = 8)
    output reg [5:0] read_data // Read data output (WIDTH = 6)
);

    // Step 2: RAM Data Initialization
    // Declare a register array to store the RAM data
    reg [5:0] RAM [0:7]; // DEPTH = 8, WIDTH = 6

    // Step 3: Write Operation
    // Triggered on the positive edge of the clock or negative edge of the reset
    always @(posedge clk or negedge rst_n) begin
        // Reset Logic: Initialize all memory locations to 0
        if (!rst_n) begin
            integer i;
            for (i = 0; i < 8; i = i + 1) begin
                RAM[i] <= 6'b000000;
            end
        end
        // Write Logic: Write data to the RAM at the specified address
        else if (write_en) begin
            RAM[write_addr] <= write_data;
        end
    end

    // Step 4: Read Operation
    // Triggered on the positive edge of the clock or negative edge of the reset
    always @(posedge clk or negedge rst_n) begin
        // Reset Logic: Clear the read_data register to 0
        if (!rst_n) begin
            read_data <= 6'b000000;
        end
        // Read Logic: Read data from the RAM at the specified address
        else if (read_en) begin
            read_data <= RAM[read_addr];
        end
        // Default Logic: Clear the read_data register
        else begin
            read_data <= 6'b000000;
        end
    end

endmodule