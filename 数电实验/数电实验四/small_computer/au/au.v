module au (
    input        au_en,
    input  [3:0] ac,
    input  [7:0] a, b,
    output reg [7:0] t,
    output reg       gf
);
    always @(*) begin
        gf = 1'b0;
        t  = 8'hzz;

        if (au_en) begin
            case (ac)
                4'b1000: t = a + b;
                4'b1001: begin      
                    t = b - a;
                    if (b[7]==0 && a[7]==1) gf = 1'b1;
                    else if ((a[7]==b[7]) && (b > a)) gf = 1'b1;
                end
                4'b0100, 4'b0101, 4'b1101: t = a;
                default: t = 8'hzz;
            endcase
        end
    end
endmodule