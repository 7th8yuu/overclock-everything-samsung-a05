# overclock-everything-samsung-a05

Module KernelSU cho Galaxy A05 (a05m): tang tan so quet man hinh va tan so lay mau cam ung.

## Trang thai: v0.1 (probe)
- Chua ghi gi vao kernel. Mac dinh khong doi cau hinh nao.
- `action.sh`: thu thong tin node touch va panel vao `/sdcard/oc_probe.txt`.
- `service.sh`: doc `config.conf` luc boot.
  - Man hinh: neu `DISPLAY_HZ` duoc dien va panel bao cao mode do, dat peak/min refresh rate qua `settings`. Gia tri cu duoc ghi vao log de khoi phuc.
  - Touch: chi ghi khi `TOUCH_NODE` va `TOUCH_VALUE` deu duoc dien va node ghi duoc.

## Cach dung
1. Cai module tu KernelSU (Module > Install from storage), reboot.
2. KernelSU > module > Action de probe. Gui noi dung `/sdcard/oc_probe.txt`.
3. Dien `config.conf` sau khi da biet node va mode that (sua bang file manager co root).
4. Log: `/data/local/tmp/oc_everything.log`.

## Ghi chu
- Cay kernel `rsuntk/android_kernel_samsung_a05m-6.6` (lineage-24.0) khong chua device tree cua a05m, driver touch chipone-tddi hay code panel vendor, nen khong va duoc touch/panel o muc ma nguon tu do.
- Ghi sai gia tri touch co the lam cam ung loi hoac khong phan hoi. Ghi lai gia tri goc (trong log) truoc khi thu.
- Panel khong bao cao mode cao hon thi framework khong the dat duoc. Muon vuot muc do can sua o driver panel.
