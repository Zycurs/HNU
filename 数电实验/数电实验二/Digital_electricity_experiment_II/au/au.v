module au (
    input  wire       au_en,    // 使能信号
    input  wire [3:0] ac,       // 控制信号
    input  wire [7:0] a,        // 操作数 A (8位补码)
    input  wire [7:0] b,        // 操作数 B (8位补码)
    output wire [7:0] t,        // 运算结果 (三态输出)
    output reg        gf        // 状态位
);

    // 定义内部寄存器用于保存计算结果和输出使能控制
    reg [7:0] t_reg;
    reg       t_output_en;

    // 组合逻辑块
    always @(*) begin
        // 初始化默认值
        t_reg = 8'h00;
        t_output_en = 1'b0; // 默认关闭输出（即高阻）
        gf = 1'b0;

        if (au_en) begin
            case (ac)
                // 1. 加法运算: t = a + b
                4'b1000: begin
                    t_reg = a + b;
                    t_output_en = 1'b1;
                    gf = 1'b0;
                end

                // 2. 减法运算: t = b - a
                4'b1001: begin
                    t_reg = b - a;
                    t_output_en = 1'b1;
                    
                    // 判断 b > a (使用 $signed 确保按补码有符号数比较)
                    if ($signed(b) > $signed(a))
                        gf = 1'b1;
                    else
                        gf = 1'b0;
                end

                // 3. 数据传送: t = a (MOVA, MOVB, OUT 相关指令)
                4'b0100, 4'b0101, 4'b1101: begin
                    t_reg = a;
                    t_output_en = 1'b1;
                    gf = 1'b0;
                end

                // 4. 其他组合: t = 8'hZZ (由 t_output_en 控制)
                default: begin
                    t_output_en = 1'b0; // 输出高阻
                    gf = 1'b0;
                end
            endcase
        end 
        else begin
            // au_en = 0 时: t = 8'hZZ
            t_output_en = 1'b0; // 输出高阻
            gf = 1'b0;
        end
    end

    // 三态门控制
    // 当 t_output_en 为 1 时驱动 t_reg，否则输出高阻态 Z
    assign t = (t_output_en) ? t_reg : 8'hZZ;

endmodule