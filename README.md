# Counter IP (VHDL)

Bộ đếm N-bit dùng 4 bit cao nhất để nhấp nháy LED, viết bằng VHDL cho FPGA Artix-7.

| Thông số | Giá trị |
|---|---|
| Board | VXL Artix-7 35T |
| Part | `xc7a35tfgg484-1` |
| Vivado | 2022.2 |
| Top module | `counter` |
| Sim top | `counter_test` |
| Clock | 50 MHz (chu kỳ 20 ns, chân `Y18`) |

## Cấu trúc repo

```
counter.vhd            # Design: entity counter + 2 architecture (rtl01, rtl02)
counter_test.vhd       # Testbench behavioral
counter.xdc            # Constraint: pin + clock cho board Artix-7 35T
scripts/
  create_project.tcl   # Script tái tạo project Vivado từ source
```

Thư mục project Vivado (`counter_IP/`) **không** được commit — nó chứa hàng nghìn
file sinh tự động và phụ thuộc đường dẫn tuyệt đối trên từng máy. Mỗi máy tự tái
tạo project bằng script Tcl.

## Thiết kế

`counter.vhd` khai báo một entity với hai architecture:

- **`rtl01`** — cộng trực tiếp trong process: `cnt_reg <= cnt_reg + 1`
- **`rtl02`** — tách phép cộng ra combinational: `sum <= cnt_reg + 1`, process chỉ chốt `cnt_reg <= sum`

Hai kiến trúc cho cùng kết quả chức năng, khác nhau ở cách tổ chức logic. Vivado
mặc định lấy architecture **cuối cùng** trong file (`rtl02`). Muốn chọn cụ thể,
dùng configuration hoặc đổi thứ tự khai báo.

Generic `N` (mặc định 30) quyết định tốc độ nháy LED: với clock 50 MHz, LED bit
cao nhất đổi trạng thái sau `2^(N-1)/50e6` ≈ 10.7 giây.

## Cách sử dụng trên máy mới

### 1. Clone repo

```bash
git clone <URL-repo-cua-ban>
cd counter
```

### 2. Tái tạo project Vivado

Mở Vivado → **Tools → Run Tcl Script...** → chọn `scripts/create_project.tcl`

Hoặc chạy từ terminal tại thư mục gốc repo:

```bash
vivado -mode batch -source scripts/create_project.tcl
```

Script sẽ tạo `counter_IP/counter_IP.xpr` với source, testbench và constraint đã
add sẵn. Mở file `.xpr` đó lên là làm việc được ngay.

> Script báo lỗi nếu `counter_IP/` đã tồn tại — xoá thư mục đó trước khi chạy lại.

### 3. Mô phỏng / nạp bit

- **Simulation**: Flow Navigator → Run Simulation → Run Behavioral Simulation
- **Bitstream**: Generate Bitstream → Open Hardware Manager → Program Device

## Quy trình làm việc chung nhiều máy

Chỉ sửa các file source (`.vhd`, `.xdc`, `.tcl`) rồi commit:

```bash
git pull                      # lấy thay đổi mới nhất trước khi làm
git add counter.vhd
git commit -m "Mo ta thay doi"
git push
```

Nếu có thêm file `.vhd` mới, nhớ bổ sung vào `scripts/create_project.tcl` để máy
khác tái tạo project cũng có file đó.
