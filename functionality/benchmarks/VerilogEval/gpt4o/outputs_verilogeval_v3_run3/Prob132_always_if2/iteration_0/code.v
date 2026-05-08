module TopModule (
    input      cpu_overheated,
    output reg shut_off_computer,
    input      arrived,
    input      gas_tank_empty,
    output reg keep_driving
);

    // Step 3: Combine logic in a single always block
    always @(*) begin
        // Step 4: Set default values for outputs
        shut_off_computer = 0; // Default: Do not shut off the computer
        keep_driving = 0;      // Default: Do not keep driving

        // Step 5: Implement conditional logic for shut_off_computer
        if (cpu_overheated)
            shut_off_computer = 1; // Shut off the computer if CPU is overheated

        // Step 5: Implement conditional logic for keep_driving
        if (~arrived)
            keep_driving = ~gas_tank_empty; // Keep driving if not arrived and tank is not empty
    end

endmodule