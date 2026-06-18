module pc (
    input      clk, ld_pc, in_pc,
    input      [7:0] a,
    output     [7:0] c
);

    reg [7:0] temp = 8'h00;

    always @(negedge clk) begin
        if (in_pc)      
            temp <= temp + 1'b1;
        else if (ld_pc) 
            temp <= a;
    end

    assign c = temp;

endmodule