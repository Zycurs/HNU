module sm (
    input      sm_en, clk,
    output reg sm
);
    always @(negedge clk) begin
        sm <= sm ^ sm_en;
    end
endmodule