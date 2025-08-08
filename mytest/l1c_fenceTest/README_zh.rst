.. _l1c_fence_test_demo:

L1C Fence 测试 Demo
===================

概述
------

本示例演示了HPM SDK中L1C（L1 Cache）驱动API的使用方法，包括缓存操作、内存屏障指令等。这是一个非常简单的demo，用于学习和理解L1C相关API的功能和使用场景。

功能特性
------------

- **缓存配置信息显示**：显示I-Cache和D-Cache的配置信息
- **缓存行对齐测试**：演示地址对齐计算方法
- **数据缓存操作**：测试失效、写回、刷新等操作
- **指令缓存操作**：测试指令缓存失效操作
- **内存屏障测试**：演示fence.i和fence rw, rw指令的使用
- **全局缓存操作**：测试全局缓存失效、写回、刷新
- **缓存锁定功能**：演示缓存填充锁定和解锁操作
- **写回模式测试**：测试D-Cache写回模式的启用和禁用
- **多核缓存一致性模拟**：模拟多核环境下的缓存一致性操作

API 使用示例
----------------

### 1. 缓存配置查询

```c
// 获取缓存配置信息
uint32_t ic_cfg = l1c_ic_get_config();
uint32_t dc_cfg = l1c_dc_get_config();
uint32_t ctl = l1c_get_control();

// 检查缓存状态
bool ic_enabled = l1c_ic_is_enabled();
bool dc_enabled = l1c_dc_is_enabled();
```

### 2. 数据缓存操作

```c
// 地址对齐
uint32_t aligned_start = HPM_L1C_CACHELINE_ALIGN_DOWN(buffer_addr);
uint32_t aligned_size = HPM_L1C_CACHELINE_SIZE;

// 缓存失效
l1c_dc_invalidate(aligned_start, aligned_size);

// 缓存写回
l1c_dc_writeback(aligned_start, aligned_size);

// 缓存刷新（写回并失效）
l1c_dc_flush(aligned_start, aligned_size);
```

### 3. 指令缓存操作

```c
// 指令缓存失效
l1c_ic_invalidate(aligned_start, aligned_size);
```

### 4. 内存屏障指令

```c
// 指令屏障
l1c_fence_i();
// 或者直接使用汇编
__asm volatile("fence.i");

// 读写屏障
__asm volatile("fence rw, rw");
```

### 5. 全局缓存操作

```c
// 全局数据缓存失效
l1c_dc_invalidate_all();

// 全局数据缓存写回
l1c_dc_writeback_all();

// 全局数据缓存刷新
l1c_dc_flush_all();
```

### 6. 缓存锁定功能

```c
// 数据缓存填充并锁定
l1c_dc_fill_lock(aligned_start, aligned_size);

// 数据缓存解锁
l1c_dc_unlock(aligned_start, aligned_size);

// 指令缓存填充并锁定
l1c_ic_fill_lock(aligned_start, aligned_size);

// 指令缓存解锁
l1c_ic_unlock(aligned_start, aligned_size);
```

### 7. 写回模式控制

```c
// 启用写回模式
l1c_dc_enable_writearound();

// 禁用写回模式
l1c_dc_disable_writearound();
```

多核缓存一致性示例
--------------------

本demo还包含了一个模拟多核环境下的缓存一致性操作示例：

```c
// 模拟Core0写入数据
for (int i = 0; i < buffer_size; i++) {
    shared_buffer[i] = data[i];
}

// 确保数据写入到内存（缓存写回）
l1c_dc_writeback(aligned_start, aligned_size);

// 插入内存屏障确保操作顺序
__asm volatile("fence rw, rw");

// 模拟Core1读取数据前先失效缓存
l1c_dc_invalidate(aligned_start, aligned_size);

// 现在可以安全地读取数据
```

编译和运行
------------

1. 使用CMake生成工程文件
2. 编译项目
3. 下载到目标板
4. 通过串口查看输出结果

注意事项
------------

- 所有缓存操作都需要按缓存行对齐
- 在多核系统中，缓存一致性需要特别注意
- 内存屏障指令用于确保内存操作的顺序
- 缓存锁定功能可以防止缓存行被替换

相关文件
------------

- `src/l1c_fence_demo.c`：主程序文件
- `arch/riscv/l1c/hpm_l1c_drv.h`：L1C驱动头文件
- `arch/riscv/l1c/hpm_l1c_drv.c`：L1C驱动实现文件 