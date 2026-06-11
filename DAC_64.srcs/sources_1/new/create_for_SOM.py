import numpy as np

# 参数设置
NUM_POINTS = 1024      # 一周期的点数 (对应 10bit 地址)
AMPLITUDE  = 4095 / 2  # 12bit 峰峰值的一半
OFFSET     = 4095 / 2  # 将正弦波整体抬升至 0 以上

# 生成正弦波数据
t = np.linspace(0, 2 * np.pi, NUM_POINTS, endpoint=False)
sine_wave = np.round(AMPLITUDE * np.sin(t) + OFFSET).astype(int)

# 确保数据在 0 ~ 4095 范围内
sine_wave = np.clip(sine_wave, 0, 4095)

# 写入 .coe 文件
with open("sine_wave_12bit_1024.coe", "w") as f:
    f.write("memory_initialization_radix=10;\n") # 指定数据为十进制
    f.write("memory_initialization_vector=\n")
    for i in range(NUM_POINTS):
        if i == NUM_POINTS - 1:
            f.write(f"{sine_wave[i]};\n") # 最后一个数据用分号结束
        else:
            f.write(f"{sine_wave[i]},\n") # 其他数据用逗号分隔
            
print("COE 文件生成成功！")