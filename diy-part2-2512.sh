sed -i 's/download-ci-llvm=true/download-ci-llvm=false/g' feeds/packages/lang/rust/Makefile

#wget -O target/linux/mediatek/image/filogic.mk https://github.com/dailook/immortalwrt-mt798x-6.6/raw/refs/heads/openwrt-24.10-6.6/target/linux/mediatek/image/filogic.mk 
#wget -O target/linux/mediatek/dts/mt7981b-cmcc-rax3000me.dts https://github.com/dailook/immortalwrt-mt798x-6.6/blob/openwrt-24.10-6.6/target/linux/mediatek/dts/mt7981b-cmcc-rax3000me.dts
#wget -O target/linux/mediatek/image/Makefile https://github.com/dailook/immortalwrt-mt798x-6.6/raw/refs/heads/openwrt-24.10-6.6/target/linux/mediatek/image/Makefile
#wget -O target/linux/mediatek/dts/mt7981b-qihoo-360t7.dts https://github.com/dailook/immortalwrt-mt798x-6.6/raw/refs/heads/openwrt-24.10-6.6/target/linux/mediatek/dts/mt7981b-qihoo-360t7.dts
#wget -O target/linux/mediatek/dts/mt7981b-aigo-ags21.dts https://github.com/dailook/immortalwrt-mt798x-6.6/raw/refs/heads/openwrt-24.10-6.6/target/linux/mediatek/dts/mt7981b-aigo-ags21.dts
#wget -O target/linux/mediatek/image/filogic.mk https://github.com/Mattaclp/dailook-immortalwrt-mt798x-6.6/raw/refs/heads/main/2512/filogic.mk

# 移除 passwall feeds 自带的核心库
rm -rf feeds/packages/net/{xray-core,v2ray-geodata,sing-box,chinadns-ng,dns2socks,hysteria,ipt2socks,microsocks,naiveproxy,shadowsocks-rust,shadowsocksr-libev,simple-obfs,tcping,v2ray-plugin,xray-plugin,geoview,shadow-tls,smartdns}

# 移除过时的luci-app-passwall版本
rm -rf feeds/luci/applications/luci-app-passwall

git clone https://github.com/Openwrt-Passwall/openwrt-passwall-packages package/passwall-packages
git clone https://github.com/Openwrt-Passwall/openwrt-passwall package/passwall-luci

# Modify default IP
sed -i 's/192.168.1.1/192.168.10.1/g' package/base-files/files/bin/config_generate

rm -rf feeds/luci/themes/luci-theme-argon
git clone https://github.com/jerrykuku/luci-theme-argon.git package/luci-theme-argon

rm -rf feeds/luci/applications/luci-app-openclash

function git_sparse_clone() {
  branch="$1" repourl="$2" && shift 2
  git clone --depth=1 -b $branch --single-branch --filter=blob:none --sparse $repourl
  repodir=$(echo $repourl | awk -F '/' '{print $(NF)}')
  cd $repodir && git sparse-checkout set $@
  mv -f $@ ../
  cd .. && rm -rf $repodir
}

git_sparse_clone dev https://github.com/vernesong/OpenClash luci-app-openclash
cp -rf luci-app-openclash package

mkdir bin
mkdir bin/packages
cp -r package/luci-app-openclash bin/packages/
zip -r luci-app-openclash.zip bin/packages/luci-app-openclash
cp -r luci-app-openclash.zip bin/packages/luci-app-openclash.zip
