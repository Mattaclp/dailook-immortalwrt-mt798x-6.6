# sed -i '$a src-git momo https://github.com/nikkinikki-org/OpenWrt-momo.git;main' feeds.conf.default
# git reset --hard c0cb2126a3afaa2994c43fcdb9e3a08962a2f9fd
# git clone https://github.com/Slava-Shchipunov/awg-openwrt/ package/awg-openwrt
# git clone -b awg3 --recursive https://github.com/dvv101111/awg-openwrt.git package/awg-openwrt
cp -rf $GITHUB_WORKSPACE/patch/mt7981/filogic.mk target/linux/mediatek/image/filogic.mk
cp -rf $GITHUB_WORKSPACE/patch/mt7981/mt7981b-cmcc-rax3000me.dts target/linux/mediatek/dts/mt7981b-cmcc-rax3000me.dts
ls -l target/linux/mediatek
