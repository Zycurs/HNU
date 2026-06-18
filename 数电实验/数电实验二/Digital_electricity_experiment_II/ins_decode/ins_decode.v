module ins_decode (
    input  wire       en,   // 使能信号
    input  wire [3:0] ir,   // 指令的高4位操作码
    output reg        mova, // 输出信号
    output reg        movb,
    output reg        movc,
    output reg        movd,
    output reg        add,
    output reg        sub,
    output reg        jmp,
    output reg        jg,
    output reg        in1,
    output reg        out1,
    output reg        movi,
    output reg        halt
);

    // 组合逻辑电路使用 always @(*)
    always @(*) begin
        // 1. 初始化所有输出为0
        // 这样做有两个好处：
        // a) 避免产生锁存器 (Latch)
        // b) 默认覆盖了 "en=0" 和 "default/其它" 的情况
        mova = 0; movb = 0; movc = 0; movd = 0;
        add  = 0; sub  = 0; jmp  = 0; jg   = 0;
        in1  = 0; out1 = 0; movi = 0; halt = 0;

        // 2. 判断使能信号
        if (en == 1'b1) begin
            // 3. 根据 ir 的值进行译码 (对应表6)
            case (ir)
                4'b0100: mova = 1'b1;
                4'b0101: movb = 1'b1;
                4'b0110: movc = 1'b1;
                4'b0111: movd = 1'b1;
                4'b1000: add  = 1'b1;
                4'b1001: sub  = 1'b1;
                4'b1010: jmp  = 1'b1;
                4'b1011: jg   = 1'b1;
                4'b1100: in1  = 1'b1;
                4'b1101: out1 = 1'b1;
                4'b1110: movi = 1'b1;
                4'b1111: halt = 1'b1;
                default: begin
                    // 这里的 default 实际上对应表6中的 "其它" 行
                    // 输出保持初始化时的 0
                    mova = 0; 
                end
            endcase
        end
    end

endmodule