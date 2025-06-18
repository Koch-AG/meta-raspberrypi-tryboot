CMDLINE_ROOT_PARTITION = "XXX"

do_compile:append() {
    cp "${WORKDIR}/cmdline.txt" "${WORKDIR}/cmdline_rootfs_a.txt"
    cp "${WORKDIR}/cmdline.txt" "${WORKDIR}/cmdline_rootfs_b.txt"

    sed -i 's/root=XXX/root=\/dev\/mmcblk0p5/g' "${WORKDIR}/cmdline_rootfs_a.txt"
    sed -i 's/root=XXX/root=\/dev\/mmcblk0p6/g' "${WORKDIR}/cmdline_rootfs_b.txt"
}

do_deploy:append() {
    install -m 0644 "${WORKDIR}/cmdline_rootfs_a.txt" "${DEPLOYDIR}/${BOOTFILES_DIR_NAME}"
    install -m 0644 "${WORKDIR}/cmdline_rootfs_b.txt" "${DEPLOYDIR}/${BOOTFILES_DIR_NAME}"
}
