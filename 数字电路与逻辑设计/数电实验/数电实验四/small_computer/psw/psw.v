module psw (
    input      g_en, g, clk,
    output reg gf
);
    always @(negedge clk) begin
        if (g_en) gf <= g;
    end
endmodule