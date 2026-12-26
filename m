Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284441;
	b=x8PUr9Vc02+IkHaUFVtTUim+GC+oXdg+letMH00/2rS+4IbuPsajoOSRm9vVBlJKdBxE
	 9g8elq/GeRBin/K8P8hxA1ZiEQp6v1WlAWEF/EZCb0XTAMH7lk0921itmfLtUH+8VDNxI
	 dZ4VwoOx3NeQGFCSYBJ0BqgcAzky79laABUKDb3XSdWncnuRzgaI11c+TScg7xcwVoEER
	 87vs8lOFROxkR+P7/ZcuaKMJ6lJk45wnzWnzL5LX/4YYXmtqw/UrTFBJ7PW4Uo+rjea8P
	 b9orcU6Eszxc0LAE8cuNxhWKBpqSXoH6nSP+YSpu/pr/rg9MWxL6nPTOqXQYp5GpX1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284441;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=mMVgoN5kHKF2cRsYx+r+/hJ7IV5H/4ehMJU2qEn5psQ=;
	b=rk86UN+M5UxwzSVv8FJfVU16w5SAZ3gvWIDcUlSl/7yDZVrQsuE68wcm96CiYgmm2mjz
	 lD7zYUbt/tuLH2rXCeLzq8ELpX8gq8LiZpI42QNYMtSBKyByK2lDtuKeRichFMGJBKlBr
	 cUT0yfUqL+zeJZtTGtiJZOggoBzYxePEWvrnxu2xF3XAgetwm9j+cuROiw3F0qxBFK29T
	 uVv6Ft5M6jj04ApzRDjlc/U7NdKrLbYvI2O54IrMaCpjFvRH3szF890pkDbcjvJia9bga
	 XhrOjikcBD3Xe1XAyUHcnr65OsG+toaPP5tD5JUNZeLgeD0FfFkY2SZaJfjs6hj3n0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=b15x0mgZ;
	arc=none smtp.remote-ip=79.135.106.116
Received: from mail-106116.protonmail.ch (mail-106116.protonmail.ch [79.135.106.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEBE606A31F
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 11:27:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAEBE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=b15x0mgZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798284438; x=1798543638;
	bh=mMVgoN5kHKF2cRsYx+r+/hJ7IV5H/4ehMJU2qEn5psQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=b15x0mgZpNr8qg2IFe99bh5gUDGUh0NVASLHsH3Fr0j23hUenyDN9LTUKBWew7l9D
	 1JxaSosBld8UBpx7SjXajg6flE2I4dVaL99tI1iGBIUbZbDH28TmdiTns+Qn+takxH
	 OCNNv5S0BJtTVXw6csHrLbrbiv4ucH+q7Owd1zVKWW2U1od+mBTfYAgbx2MGSOMiMl
	 uuJmxsMjZNdNIH5ZQaA1qWTk3hNVX9bK8930Z3wHyxpTuYDaCAedGkdR4Yz8GIbolI
	 Fx1aa5qTrGcv/3I0BJlaECT7hkRxPLgNNABtzcAFYhTNlFMIaKPHJeaTnX5RR8OshY
	 KakZ7/5O7hrVQ==
Date: Sat, 26 Dec 2026 11:27:10 +0000
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
From: Yun Wang <arsenova@a7snv.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, Zhao Li <enderaoelyther@gmail.com>, Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: [PATCH 6.12.y v2 2/5] Bluetooth: hci_qca: Don't use the serdev port after a failed reopen
Message-ID: <20261226112640.1319452-3-arsenova@a7snv.com>
In-Reply-To: <20261226112640.1319452-1-arsenova@a7snv.com>
References: <20261224174346.3616894-1-arsenova@a7snv.com> <2026-12-25-1-daily-reply-r2-0001@kernel.org> <20261226112640.1319452-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: a52e4b8aafd13f0c309dcf8fa924dd32b9533a44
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
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Yun Wang <arsenova@a7snv.com>
---
 drivers/bluetooth/hci_qca.c    | 33 +++++++++++++++++++++++++++------
 drivers/bluetooth/hci_serdev.c |  6 ++++--
 2 files changed, 31 insertions(+), 8 deletions(-)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index e495fa8cf543..eeb0b647fdd6 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -1696,6 +1696,27 @@ static bool qca_wakeup(struct hci_dev *hdev)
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
 static int qca_port_reopen(struct hci_uart *hu)
 {
 =09int ret;
@@ -1705,8 +1726,8 @@ static int qca_port_reopen(struct hci_uart *hu)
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
@@ -1730,12 +1751,12 @@ static int qca_regulator_init(struct hci_uart *hu)
 =09qcadev =3D serdev_device_get_drvdata(hu->serdev);
=20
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
@@ -2002,8 +2023,8 @@ static int qca_setup(struct hci_uart *hu)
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
index 0c1ef51fac1a..c69c86584217 100644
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


