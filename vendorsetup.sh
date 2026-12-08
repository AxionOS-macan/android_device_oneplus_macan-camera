export UNSAFE_DISABLE_HIDDENAPI_FLAGS=true

# These APKs are stored as parts (GitHub file size limit), join them back.
for apk in \
    vendor/oneplus/macan-camera/proprietary/system_ext/priv-app/OplusCamera/OplusCamera.apk \
    vendor/oneplus/macan-camera/proprietary/system_ext/priv-app/NTGallery/NTGallery.apk; do
    if [ ! -f "$apk" ] || [ "${apk}.part00" -nt "$apk" ]; then
        cat "${apk}".part* > "$apk"
    fi
done
unset apk
