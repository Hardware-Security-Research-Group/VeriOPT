`timescale 1ns/1ns

// Define the dual-port RAM module
module dual_port_RAM #(
    parameter DEPTH = 16,
    parameter WIDTH = 8
)(
    input wclk,
    input wenc,
    input [3:0] waddr, // Fix: Changed the width of waddr to 4 bits
    input [WIDTH-1:0] wdata,
    input rclk,
    input renc,
    input [3:0] raddr, // Fix: Changed the width of raddr to 4 bits
    output reg [WIDTH-1:0] rdata
);
    // Step 1: Define the RAM module
    // Define the RAM memory
    reg [WIDTH-1:0] RAM_MEM [0:DEPTH-1];
    
    // Step 2: Implement the write logic
    always @(posedge wclk) begin
        // Write data to the RAM memory
        if (wenc) begin
            RAM_MEM[waddr] <= wdata;
        end
    end
    
    // Step 3: Implement the read logic
    always @(posedge rclk) begin
        // Read data from the RAM memory
        if (renc) begin
            rdata <= RAM_MEM[raddr];
        end
    end
endmodule

// Define the asynchronous FIFO module
module asyn_fifo #(
    parameter WIDTH = 8,
    parameter DEPTH = 16
)(
    input wclk,
    input rclk,
    input wrstn,
    input rrstn,
    input winc,
    input rinc,
    input [WIDTH-1:0] wdata,
    output reg wfull, // Fix: Declare wfull as a reg
    output reg rempty, // Fix: Declare rempty as a reg
    output wire [WIDTH-1:0] rdata
);
    // Step 4: Define the write and read pointers
    reg [3:0] waddr_bin; // Fix: Changed the width of waddr_bin to 4 bits
    reg [3:0] raddr_bin; // Fix: Changed the width of raddr_bin to 4 bits
    
    // Step 5: Implement the write pointer logic
    always @(posedge wclk or negedge wrstn) begin
        // Reset the write pointer
        if (~wrstn) begin
            waddr_bin <= 'd0;
        end
        // Increment the write pointer
        else if (winc && ~wfull) begin
            waddr_bin <= waddr_bin + 1'd1;
        end
    end
    
    // Step 6: Implement the read pointer logic
    always @(posedge rclk or negedge rrstn) begin
        // Reset the read pointer
        if (~rrstn) begin
            raddr_bin <= 'd0;
        end
        // Increment the read pointer
        else if (rinc && ~rempty) begin
            raddr_bin <= raddr_bin + 1'd1;
        end
    end
    
    // Step 7: Convert the write and read pointers to Gray code
    wire [3:0] waddr_gray;
    wire [3:0] raddr_gray;
    reg [3:0] wptr;
    reg [3:0] rptr;
    assign waddr_gray = waddr_bin ^ (waddr_bin >> 1); // Fix: Use the correct Gray code conversion formula
    assign raddr_gray = raddr_bin ^ (raddr_bin >> 1);
    
    // Step 8: Implement the Gray code conversion logic
    always @(posedge wclk or negedge wrstn) begin
        // Reset the write pointer Gray code
        if (~wrstn) begin
            wptr <= 'd0;
        end
        // Update the write pointer Gray code
        else begin
            wptr <= waddr_gray;
        end
    end
    
    // Step 9: Implement the read pointer Gray code logic
    always @(posedge rclk or negedge rrstn) begin
        // Reset the read pointer Gray code
        if (~rrstn) begin
            rptr <= 'd0;
        end
        // Update the read pointer Gray code
        else begin
            rptr <= raddr_gray;
        end
    end
    
    // Step 10: Define the pointer buffers
    reg [3:0] wptr_buff;
    reg [3:0] wptr_syn;
    reg [3:0] rptr_buff;
    reg [3:0] rptr_syn;
    
    // Step 11: Implement the write pointer buffer logic
    always @(posedge wclk or negedge wrstn) begin
        // Reset the write pointer buffer
        if (~wrstn) begin
            rptr_buff <= 'd0;
            rptr_syn <= 'd0;
        end
        // Update the write pointer buffer
        else begin
            rptr_buff <= rptr;
            rptr_syn <= rptr_buff;
        end
    end
    
    // Step 12: Implement the read pointer buffer logic
    always @(posedge rclk or negedge rrstn) begin
        // Reset the read pointer buffer
        if (~rrstn) begin
            wptr_buff <= 'd0;
            wptr_syn <= 'd0;
        end
        // Update the read pointer buffer
        else begin
            wptr_buff <= wptr;
            wptr_syn <= wptr_buff;
        end
    end
    
    // Step 13: Determine the full and empty conditions
    always @(posedge wclk) begin
        // Determine the full condition
        if (wptr == {~rptr_syn[3:2], rptr_syn[1:0]}) begin
            wfull <= 1'b1; // Fix: Use non-blocking assignment
        end
        else begin
            wfull <= 1'b0; // Fix: Use non-blocking assignment
        end
    end
    
    always @(posedge rclk) begin
        // Determine the empty condition
        if (rptr == wptr_syn) begin
            rempty <= 1'b1; // Fix: Use non-blocking assignment
        end
        else begin
            rempty <= 1'b0; // Fix: Use non-blocking assignment
        end
    end
    
    // Step 14: Connect the input and output signals to the RAM module
    wire wen;
    wire ren;
    assign wen = winc && ~wfull; // Fix: Use the correct logic for the write enable signal
    assign ren = rinc && ~rempty;
    
    // Instantiate the dual-port RAM module
    dual_port_RAM #(.DEPTH(DEPTH),.WIDTH(WIDTH)) dual_port_RAM_inst (
       .wclk(wclk),
       .wenc(wen),
       .waddr(waddr_bin), // Fix: Use the correct signal for waddr
       .wdata(wdata),
       .rclk(rclk),
       .renc(ren),
       .raddr(raddr_bin), // Fix: Use the correct signal for raddr
       .rdata(rdata)
    );
    
    // Fix: Add a check for the case where the write pointer has one more cycle RAM than the read pointer
    always @(posedge wclk) begin
        if (wptr == {~rptr_syn[3:2], rptr_syn[1:0]}) begin
            wfull <= 1'b1; // Fix: Use non-blocking assignment
        end
    end
endmodule