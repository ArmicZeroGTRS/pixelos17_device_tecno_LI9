# Device tree for the TECNO POVA 6 Pro (LI9)

## Device specifications

| Basic                   | Spec                                                                |
| ----------------------- | :------------------------------------------------------------------ |
| SoC                     | Mediatek Dimensity 6080 (6 nm)                                      |
| CPU                     | Octa-core (2x2.4 GHz Cortex-A76 & 6x2.0 GHz Cortex-A55)             |
| GPU                     | Mali-G57 MC2                                                        |
| Memory                  | 8GB / 12GB                                                          |
| Shipped Android version | 14 (HIOS 14)                                                        |
| Storage                 | 256GB                                                               |
| MicroSD                 | microSDXC (dedicated slot)                                          |
| Battery                 | 6000 mAh, 70W wired, 10W reverse wired                              |
| Display                 | 1080 x 2436 pixels (~393 ppi), 6.78 inches, AMOLED, 120Hz, 1300 nits (peak) |
| Rear Camera 1           | 108 MP, f/1.9, 24mm (wide), 1/1.52", 0.7µm, PDAF                    |
| Rear Camera 2           | 2 MP (depth)                                                        |
| Rear Camera 3           | 0.08 MP (auxiliary lens)                                            |
| Front Camera            | 32 MP, f/2.2, 22mm (wide), 1/3.1", 0.7µm                            |


## Device Picture

![TECNO POVA 6 Pro 5G](device.jpg)

## PixelOS 17 (`seventeen-qpr2`) Build Notes

- **Target:** `lunch custom_LI9-cp4a-userdebug` (or `breakfast LI9 && mka pixelos`)
- **Companion repositories:**
  - `vendor/tecno/LI9` (`lineage-24.0`): `https://github.com/mt6833-dev-transsion/android_vendor_tecno_LI9`
  - `device/tecno/LI9-kernel` (`lineage-24.0`): `https://github.com/mt6833-dev-transsion/android_device_tecno_LI9-kernel`
- **Notes:**
  - Uses LI9's native SenseTime Face Unlock HAL (`TARGET_PROVIDES_FACE_UNLOCK_HAL := true`).
  - Removes `LineageDialer` and `Launcher3DeviceOverlay_LI9` (PixelOS ships Google Dialer & Pixel Launcher via `vendor/pixel/*`).
  - PixelOS enables full GMS (`WITH_GMS := true`). Verify that `system`/`product` `ext4` images fit inside `BOARD_MAIN_SIZE` (`10271850496` bytes) during the first PixelOS build.
  - This branch has not yet been compiled against a synced PixelOS `seventeen-qpr2` source tree.
