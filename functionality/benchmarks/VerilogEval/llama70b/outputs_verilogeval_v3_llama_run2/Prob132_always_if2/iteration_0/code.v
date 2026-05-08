module TopModule (
    input      cpu_overheated,
    output reg shut_off_computer,
    input      arrived,
    input      gas_tank_empty,
    output reg keep_driving
);

// Step 1: Declare the module TopModule with the given input and output ports.
// Already done above.

// Step 2: Initialize the shut_off_computer and keep_driving signals to 0.
initial begin
    // Initialize shut_off_computer and keep_driving signals to 0.
    shut_off_computer = 0;
    keep_driving = 0;
end

// Step 3: Implement the logic for the shut_off_computer signal.
always @(*) begin
    // Step 3a: If the cpu_overheated input is 1, set the shut_off_computer signal to 1.
    if (cpu_overheated) begin
        shut_off_computer = 1;
    end
    // Step 3b: Otherwise, set the shut_off_computer signal to 0.
    else begin
        shut_off_computer = 0;
    end
end

// Step 4: Implement the logic for the keep_driving signal.
always @(*) begin
    // Step 4a: If the cpu_overheated input is 1, set the keep_driving signal to 0.
    if (cpu_overheated) begin
        keep_driving = 0;
    end
    // Step 4b: If the arrived input is 0 and the gas_tank_empty input is 0, set the keep_driving signal to 1.
    else if (~arrived && ~gas_tank_empty) begin
        keep_driving = 1;
    end
    // Step 4c: Otherwise, set the keep_driving signal to 0.
    else begin
        keep_driving = 0;
    end
end

// Step 5: Combine the logic for the shut_off_computer and keep_driving signals into a single always block.
// Not necessary in this case, as the always blocks are already combined.

endmodule