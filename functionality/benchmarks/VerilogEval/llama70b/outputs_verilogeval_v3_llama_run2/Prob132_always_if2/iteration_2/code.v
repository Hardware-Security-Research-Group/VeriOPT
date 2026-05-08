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
// Fix: Modified the condition to handle the case when cpu_overheated is 0, arrived is 1, and gas_tank_empty is either 0 or 1.
always @(*) begin
    // Step 4a: If the cpu_overheated input is 1, set the keep_driving signal to 0.
    if (cpu_overheated) begin
        keep_driving = 0; // Fix: Set keep_driving to 0 when cpu_overheated is 1.
    end
    // Step 4b: If the cpu_overheated input is 0 and the arrived input is 0, set the keep_driving signal to 1 if the gas_tank_empty input is 0.
    else if (~cpu_overheated && ~arrived) begin
        keep_driving = ~gas_tank_empty; // Fix: Set keep_driving to ~gas_tank_empty when cpu_overheated is 0 and arrived is 0.
    end
    // Step 4c: Otherwise, set the keep_driving signal to 0.
    else begin
        keep_driving = 0; // Fix: Set keep_driving to 0 when cpu_overheated is 0 and arrived is 1.
    end
end

endmodule