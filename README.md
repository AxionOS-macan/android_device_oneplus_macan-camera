# android_device_oneplus_macan-camera

Prebuilt stock oplus Camera to include in custom ROM builds.

### How to use?

1. Clone this repo to `device/oneplus/macan-camera`

2. Inherit it from `device.mk` in device tree:

```
# Camera
$(call inherit-product-if-exists, device/oneplus/macan-camera/opluscamera.mk)
```

3. Ensure that the PRODUCT_BRAND is either oneplus or oppo or realme and that it is not overriden by any of the safetynet hacks.

### How to extract proprietary files?

From the ROM source root, place or clone this repo at `device/oneplus/macan-camera`,
then run:

```
cd device/oneplus/macan-camera
./extract-files.py /path/to/OP15R/dump
```

The extractor reads `proprietary-files.txt`, pulls the listed files from the
dump, applies the blob fixups in `extract-files.py`, and writes the results to:

```
vendor/oneplus/macan-camera/proprietary
```

It also regenerates the generated build files under:

```
vendor/oneplus/macan-camera
```

After changing `proprietary-files.txt`, rerun `./extract-files.py` against the
OP15R dump before building.

### OnePlus Gallery

OnePlus Gallery (`OppoGallery2`), `AIUnit` (for the AI editor) and Private
Safe (`FileEncryption`) are pinned to OxygenOS 17.0.1.200 (CPH2769_11.C.17),
a newer build than the camera blobs. Extract them from that dump with:

```
./extract-files.py /path/to/CPH2769_17.0.1.200/dump --section "OnePlus Gallery*"
```

`OppoGallery2.apk` is over GitHub's 100 MB limit, so the fixups split it into
20M parts; `vendorsetup.sh` joins them back together.
