# Map the hostname to the static LAN IP instead of loopback, so kube-apiserver's
# node proxy (used by the Portainer agent for node metrics) accepts the address.
# Keep VPN_HOST_IP in sync with eno2-static-vpn.nmconnection.
VPN_HOST_IP ??= "192.168.1.3"
VPN_HOSTNAME ??= "iot2050-debian"

ROOTFS_POSTPROCESS_COMMAND += "vpn_fix_hosts"

vpn_fix_hosts() {
    sed -i -E "s/^127\.0\.[01]\.1[[:space:]]+${VPN_HOSTNAME}\b/${VPN_HOST_IP}\t${VPN_HOSTNAME}/" \
        "${IMAGE_ROOTFS}/etc/hosts"
    # Fail the build if the rewrite did not take effect.
    grep -qE "^${VPN_HOST_IP}[[:space:]]+${VPN_HOSTNAME}\b" "${IMAGE_ROOTFS}/etc/hosts"
}
