arch-chroot $workdir systemctl enable --now docker.socket
arch-chroot $workdir chmod 666 /var/run/docker.sock
arch-chroot $workdir systemctl enable systemd-gig@7860.socket
arch-chroot $workdir systemctl enable dnsmasq-docker.service

# The stock dnsmasq.service must never run: NetworkManager's dnsmasq plugin
# owns 127.0.0.1:53 and dnsmasq-docker owns 172.17.0.1:53. Mask it so it
# cannot be enabled by accident and crash-loop with "address already in use".
arch-chroot $workdir systemctl mask dnsmasq.service

# New users join the docker group, patched onto upstream's /etc/default/useradd
grep -q '^EXTRA_GROUPS=' $workdir/etc/default/useradd ||
  printf 'EXTRA_GROUPS=docker\nADD_EXTRA_GROUPS=1\n' >> $workdir/etc/default/useradd

