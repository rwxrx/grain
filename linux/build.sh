#!/bin/sh
# Builds the Linux that Grain runs, from source, with Buildroot. Takes about an hour the first time.
#   linux/build.sh <work folder>
# Leaves linux/Image, and linux/linux-source.tar.xz with everything it was made from.
set -e
here=$(cd "$(dirname "$0")" && pwd); work=${1:?work folder}; mkdir -p "$work"; cd "$work"
commit=851edd247f5e2e8e10f943c52218bc54c657688f # Charles Lohr's Buildroot, with fixes for this kind of chip
if [ ! -d buildroot/.git ]; then
  git init -q buildroot; git -C buildroot fetch -q --depth 1 https://github.com/cnlohr/buildroot $commit; git -C buildroot checkout -q FETCH_HEAD
fi
cd buildroot
cp "$here/buildroot_config" .config; cp "$here/busybox_config" "$here/kernel_config" "$here/uclibc_config" .; cp uclibc_config uclibc_config_extra
mkdir -p overlay/root dl/linux; head -c 65536 /dev/zero > overlay/root/room # makes room for Grain's own programs, which take its place
tarball=dl/linux/linux-6.8-rc1.tar.gz
[ -f $tarball ] || for from in https://github.com/torvalds/linux/archive/refs/tags/v6.8-rc1.tar.gz https://git.kernel.org/torvalds/t/linux-6.8-rc1.tar.gz; do
  curl -fsSL --retry 5 --retry-delay 20 --retry-all-errors -o part $from && gzip -t part && mv part $tarball && break
done
[ -f $tarball ]
yes '' | make olddefconfig
make
make legal-info
cp output/images/Image "$here/Image"
rm -rf ../linux-source; mkdir ../linux-source
cp -r output/legal-info/sources ../linux-source/packages; git archive --prefix=buildroot/ HEAD | tar x -C ../linux-source
mkdir ../linux-source/settings; cp "$here"/*_config "$here/build.sh" ../linux-source/settings
tar cJf "$here/linux-source.tar.xz" -C .. linux-source
