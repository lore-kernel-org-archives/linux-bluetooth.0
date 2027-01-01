Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807866;
	b=r8p5fsAiIanSj5eo6TqXy3D63bv/wtFZ/JRpSHxQq/oFuwbbNqEfCxBDdYgqf6AX/OFV
	 94q/riXhgm5/KGcCrqoHPlly8F8TPF3reOHNs2vYPDqvmfoYCI4Z3DC+VfWAD++Jfdasd
	 vZruhf/O4WTg/UTBSLPNcZFciNkOIkECKUtS/4jszCK343L9z38UVydnj9/EN95wGX4jY
	 aHMEBspBqYifoWnas54USAvXDtvMjIuEuQzeZOEFLbp81TFve7CV7/f5JdzERq02ZRiYp
	 JoQxIJ1CQbaNj2G1EbsZJOshXZyBaX0+pkHNiodltqE3jJApqcO2Pj3wrEtPK+HqJ9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807866;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=rSdKDXe0sxa2TR/G+T68VUl5/Tv6ET+tlWIb0AD6Iao=;
	b=f2u4E5iFX/n/q5YV9oGXunq7kBG34o1ngZ8N1woVy2Qp/wJo8oy3iOHTXQztT/VFeVMd
	 1nOa/OcPT6MpuQR0AhfTfbHf6+ZnyQtsdfw3ROBaBx39HTrlY5btzEfwC39d2JjZaOnLJ
	 wM57Nno4fVg7Rg5VtPJQI8JeAsM8IlUGLD3gVnLtgC+p93suBVZkTR2/m32W5N+I9KxOn
	 qxtid7tcQcK0s5Vm/RQzvyWqjFbhN59xJWQmjeKwC0WQiO8Wz5LsPGUba3JOKhwUZEPBR
	 YTlZehloBfhj2M5Kiou9IX0QV98QYkM/PqzorrCbUFZcC95DxkEeUmYhkDlaxuhgd9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=HWGklBN3;
	arc=none smtp.remote-ip=185.70.43.17
Received: from mail-4317.protonmail.ch (mail-4317.protonmail.ch [185.70.43.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4355606A684;
	Fri,  1 Jan 2027 12:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4355606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=HWGklBN3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798807862; x=1799067062;
	bh=rSdKDXe0sxa2TR/G+T68VUl5/Tv6ET+tlWIb0AD6Iao=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=HWGklBN3Pb63jX89v2JObfEh7K3vLPizSlRZxIO8PRATsQWBQVe/tGac/F8j3LDP9
	 p20tbiKCc7qCnPIVj2izCGZXr5TZ/siDlrIijGuKYHuHLfH7M/dVhHLkBm88y2N7bE
	 JTbzNzLihc4uLRvH1qo1sLodbR3HU72oZkMaS2an/ml4KttogQYt7E2p/tyjzYrl42
	 4QxX9A+QdNMW3evj1Ou3FSFr3SzJbqeJHot0FR5WPfoBRThRsTUNYq7A2Xvrd2XORf
	 naRx7xeKbjKCiaaaM0HYQvF8v1ukRPRnVMRucdbcikfBrG4wR+GWkAUgnzJYDxKG0+
	 6e+xOC3bk1M5A==
Date: Fri, 01 Jan 2027 12:50:57 +0000
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
From: Yun Wang <arsenova@a7snv.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: [PATCH 6.6.y v3 2/3] Bluetooth: hci_qca: Don't use the serdev port after a failed reopen
Message-ID: <20270101125030.3405472-3-arsenova@a7snv.com>
In-Reply-To: <20270101125030.3405472-1-arsenova@a7snv.com>
References: <mjDo960Edrk-ApEpEpPDNxU3JgaJ6m3yYhLQxHYvi-ocfRrny8YvCImbSQCMkspnAcpGh3uTe5udsN76UBmzkQ2jEtJXWkYNHwMtOOFHK70=@a7snv.com> <2026-12-30-1-daily-reply-0001@kernel.org> <20270101125030.3405472-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: ea6491882d5dd7e81c187e9c7c85fbd2f33a4eaa
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

From: Shuai Zhang <shuai.zhang@oss.qualcomm.com>

commit 45e28b01e4d06282d03f08888f09722709d4b552 upstream.

If serdev_device_open() fails in qca_port_reopen(), qca_regulator_init()
or the qca_setup() retry path, the port is left closed but
HCI_UART_PROTO_READY stays set. The error reaches qca_setup(), whose
retry loop calls serdev_device_close() again, and hci_uart_close() or
hci_uart_unregister_device() close it once more later. The HCI core
also calls hci_uart_flush() from hci_dev_close_sync() before
hdev->close(), which writes to the closed port.

serdev_device_close() and serdev_device_write_flush() have no "not open"
check. ttyport_open() clears serport->tty when it fails, so both end up
passing NULL to the tty layer, and the runtime PM usage count is dropped
once too often.

Keep HCI_UART_PROTO_READY in sync with the port state in hci_qca: clear
it when the port is closed, set it only after a successful open, and
only call serdev_device_close() when it was set. hci_uart_open() already
treats the flag as "port is open" and reopens the port when it is
clear, so the next power on recovers. Make hci_uart_flush() skip the
port flush when the flag is clear, as it already does for the proto
flush.

Signed-off-by: Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
[ qca_port_reopen() does not exist here, its code is at the end of
  qca_regulator_init(). ]
Signed-off-by: Yun Wang <arsenova@a7snv.com>
---
 drivers/bluetooth/hci_qca.c    | 33 +++++++++++++++++++++++++++------
 drivers/bluetooth/hci_serdev.c |  6 ++++--
 2 files changed, 31 insertions(+), 8 deletions(-)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index dc2dc2b11fac..8cd4eefa81c3 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -1695,6 +1695,27 @@ static bool qca_wakeup(struct hci_dev *hdev)
 =09return wakeup;
 }
=20
+static void qca_port_close(struct hci_uart *hu)
+{
+=09/* HCI_UART_PROTO_READY tracks whether the port is open, so a port
+=09 * left closed by a failed qca_port_open() is not closed again by
+=09 * hci_uart_close() or hci_uart_unregister_device().
+=09 */
+=09if (test_and_clear_bit(HCI_UART_PROTO_READY, &hu->flags))
+=09=09serdev_device_close(hu->serdev);
+}
+
+static int qca_port_open(struct hci_uart *hu)
+{
+=09int ret;
+
+=09ret =3D serdev_device_open(hu->serdev);
+=09if (!ret)
+=09=09set_bit(HCI_UART_PROTO_READY, &hu->flags);
+
+=09return ret;
+}
+
 static int qca_regulator_init(struct hci_uart *hu)
 {
 =09enum qca_btsoc_type soc_type =3D qca_soc_type(hu);
@@ -1707,12 +1728,12 @@ static int qca_regulator_init(struct hci_uart *hu)
 =09 */
 =09qcadev =3D serdev_device_get_drvdata(hu->serdev);
 =09if (!qcadev->bt_power->vregs_on) {
-=09=09serdev_device_close(hu->serdev);
+=09=09qca_port_close(hu);
 =09=09ret =3D qca_regulator_enable(qcadev);
 =09=09if (ret)
 =09=09=09return ret;
=20
-=09=09ret =3D serdev_device_open(hu->serdev);
+=09=09ret =3D qca_port_open(hu);
 =09=09if (ret) {
 =09=09=09bt_dev_err(hu->hdev, "failed to open port");
 =09=09=09return ret;
@@ -1768,8 +1789,8 @@ static int qca_regulator_init(struct hci_uart *hu)
 =09 * Without this, we will have RTS and CTS synchronization
 =09 * issues.
 =09 */
-=09serdev_device_close(hu->serdev);
-=09ret =3D serdev_device_open(hu->serdev);
+=09qca_port_close(hu);
+=09ret =3D qca_port_open(hu);
 =09if (ret) {
 =09=09bt_dev_err(hu->hdev, "failed to open port");
 =09=09return ret;
@@ -1974,8 +1995,8 @@ static int qca_setup(struct hci_uart *hu)
 =09=09if (retries < MAX_INIT_RETRIES) {
 =09=09=09bt_dev_warn(hdev, "Retry BT power ON:%d", retries);
 =09=09=09if (hu->serdev) {
-=09=09=09=09serdev_device_close(hu->serdev);
-=09=09=09=09ret =3D serdev_device_open(hu->serdev);
+=09=09=09=09qca_port_close(hu);
+=09=09=09=09ret =3D qca_port_open(hu);
 =09=09=09=09if (ret) {
 =09=09=09=09=09bt_dev_err(hdev, "failed to open port");
 =09=09=09=09=09return ret;
diff --git a/drivers/bluetooth/hci_serdev.c b/drivers/bluetooth/hci_serdev.=
c
index 33ccf87623ea..57836a3e4ad1 100644
--- a/drivers/bluetooth/hci_serdev.c
+++ b/drivers/bluetooth/hci_serdev.c
@@ -101,11 +101,13 @@ static int hci_uart_flush(struct hci_dev *hdev)
 =09=09kfree_skb(hu->tx_skb); hu->tx_skb =3D NULL;
 =09}
=20
+=09if (!test_bit(HCI_UART_PROTO_READY, &hu->flags))
+=09=09return 0;
+
 =09/* Flush any pending characters in the driver and discipline. */
 =09serdev_device_write_flush(hu->serdev);
=20
-=09if (test_bit(HCI_UART_PROTO_READY, &hu->flags))
-=09=09hu->proto->flush(hu);
+=09hu->proto->flush(hu);
=20
 =09return 0;
 }
--=20
2.98.0


