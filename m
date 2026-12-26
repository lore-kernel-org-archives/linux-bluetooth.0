Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284995;
	b=zV4WlxqJJF134f21fTyBBhFAu9/QuFF3KkcGp2ZNKrbjVmDBmW02Mn1kORx5/hemVg8K
	 iSJmVnTkdYHWJbt8WevE4WnrbkVqXfm1eFX9CjvFh3YodTYMqq8yHOMk3iryWj9Z6rT4t
	 tKMcUbepHLYM2Zese5mXDytbMyF3R5AuQeywBjr8Uh/Q6E9tEodmKtSV19PtwXXLkYG7w
	 a1GezNiG8hPtYNU3H2LO4JfxtXF+YRrJk0O6MkLUsZ91WKe7u/82lVjqwVjJMkRIcQ2C9
	 Y070Eum1eJW1m8yVjGXcgOJjRuLvtrRCVlac/STURqRlssxskooVl1AoKvVwXO25fjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284995;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=/o9/shrzjmn87HgpBf9qNOPFErUmjykbLbpMLgRJ4z4=;
	b=Vvdc1ezLuRs4JTXZHvwLJN5GmYB/hrQ6ufva2tu1bTYJj/yiSoKX1+cCfdV9QJdkMdT+
	 X8+i0YSGXiVAtvFQu4O0e3rNkvP4ySAxE3IhRBpfdXJVXbj2Y6VDc1lfBSV7qRPK2BVxj
	 +TCs6/aDDrUC9j4ynQiEPpY+mY1HJ06FvvQQzr6qz3uLloKCV7DPEX0W8YP1FwJamCLDn
	 aHa98Mmy2S+EiUQhIgQH5zLEIQX1c34y/rf0MWLTNYjmhOBzDoN1gc9ZdLUxNf6b6wNxZ
	 OtTDZmRI7UmEsHiLPozFYBopN5JheRADYucALG+r2DtJoIR0KtD0T1sHa6Ts40nqv4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=H0nmkvk7;
	arc=none smtp.remote-ip=185.70.43.17
Received: from mail-4317.protonmail.ch (mail-4317.protonmail.ch [185.70.43.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CC0606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 11:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84CC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=H0nmkvk7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798284992; x=1798544192;
	bh=/o9/shrzjmn87HgpBf9qNOPFErUmjykbLbpMLgRJ4z4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=H0nmkvk79oFA4rEP3f3rZPSvFrYgyzPcTaVnlCVEzB4rXwYvW/mpw2Jobq6rX6CMp
	 1UDWBIP5jux67ByjDSBAlpDfRVMAHW0yw9ZFA2AntAWW1Nml/0H09dpkFouh0HGqhP
	 eFzyBZhPv+b5FCc+xTHsQzebOubz0tmKdOL2KRQ9i4S1kJIL27g0S7yDE/QrrtTe65
	 kztukHH+xsBlQ5AfjifQZyV3yfaeSwGd+tQiOy/uC6QWhDlvIXglPYWXkRV+EIfCIL
	 bBEa7ZJi0Y8/HgDtLGiPGAsZ+aAOlEYBSA5PM+dQsdZzQK6OrVERmpnKiYI+ac+0W9
	 ZQiTxATCqtV6Q==
Date: Sat, 26 Dec 2026 11:36:28 +0000
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
From: Yun Wang <arsenova@a7snv.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: [PATCH 6.1.y v2 3/3] Bluetooth: hci_serdev: Unregister HCI before freeing the TX buffer
Message-ID: <20261226113552.1325999-4-arsenova@a7snv.com>
In-Reply-To: <20261226113552.1325999-1-arsenova@a7snv.com>
References: <20261224174346.3616894-1-arsenova@a7snv.com> <2026-12-25-1-daily-reply-r2-0001@kernel.org> <20261226113552.1325999-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 41fa4ae4bc66228d75449bfbd5b314d861975fb0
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

From: Michael McAllister <me@michaelmcallister.org>

commit 0b70f26a31f3ffd2e4fa3f29f23a0da86dcb1bf5 upstream.

Unregister frees hu->tx_skb before hci_unregister_dev() waits for an
in-flight HCI close or reset. That path can still flush the same frame,
causing a use-after-free or double free.

Unregister HCI first, before clearing protocol readiness and cancelling
write_work. Skip the HCI flush and close callbacks during unregister;
the transport teardown frees the frame and closes the protocol and port
once setup and HCI close have finished.

Flush controller TX after stopping UART work, before protocol and port
close, so previously accepted bytes are discarded rather than drained.

Fixes: 21139b3ac62a ("Bluetooth: hci_serdev: Fix use-after-free in hci_uart=
_unregister_device()")
Cc: stable@vger.kernel.org
Signed-off-by: Michael McAllister <me@michaelmcallister.org>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
[ ee43bade37c4 and 62fd917f6d2d are not in this tree, they need
  disable_work(). Put the HCI_UNREGISTER check into hci_uart_flush() and
  hci_uart_close() as they are here. ]
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Yun Wang <arsenova@a7snv.com>
---
 drivers/bluetooth/hci_serdev.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/bluetooth/hci_serdev.c b/drivers/bluetooth/hci_serdev.=
c
index 57836a3e4ad1..8a2656409ddb 100644
--- a/drivers/bluetooth/hci_serdev.c
+++ b/drivers/bluetooth/hci_serdev.c
@@ -97,6 +97,9 @@ static int hci_uart_flush(struct hci_dev *hdev)
=20
 =09BT_DBG("hdev %p serdev %p", hdev, hu->serdev);
=20
+=09if (hci_dev_test_flag(hdev, HCI_UNREGISTER))
+=09=09return 0;
+
 =09if (hu->tx_skb) {
 =09=09kfree_skb(hu->tx_skb); hu->tx_skb =3D NULL;
 =09}
@@ -144,6 +147,9 @@ static int hci_uart_close(struct hci_dev *hdev)
=20
 =09BT_DBG("hdev %p", hdev);
=20
+=09if (hci_dev_test_flag(hdev, HCI_UNREGISTER))
+=09=09return 0;
+
 =09if (!test_bit(HCI_UART_PROTO_READY, &hu->flags))
 =09=09return 0;
=20
@@ -402,6 +408,10 @@ void hci_uart_unregister_device(struct hci_uart *hu)
 =09/* Wait for init_ready to finish to prevent registration races */
 =09cancel_work_sync(&hu->init_ready);
=20
+=09/* Drain HCI setup before clearing protocol readiness. */
+=09if (test_bit(HCI_UART_REGISTERED, &hu->flags))
+=09=09hci_unregister_dev(hdev);
+
 =09proto_ready =3D test_bit(HCI_UART_PROTO_READY, &hu->flags);
 =09if (proto_ready) {
 =09=09/* Clear HCI_UART_PROTO_READY under the write lock so a
@@ -423,16 +433,16 @@ void hci_uart_unregister_device(struct hci_uart *hu)
 =09cancel_work_sync(&hu->write_work);
=20
 =09/* Free any partially transmitted frame left over by write_work now
-=09 * that the transmit path is fully quiesced. hci_uart_close() would
-=09 * skip hci_uart_flush() because HCI_UART_PROTO_READY is cleared.
+=09 * that the transmit path is fully quiesced. The HCI close and flush
+=09 * callbacks leave transport teardown to us during unregister.
 =09 */
 =09if (hu->tx_skb) {
 =09=09kfree_skb(hu->tx_skb);
 =09=09hu->tx_skb =3D NULL;
 =09}
=20
-=09if (test_bit(HCI_UART_REGISTERED, &hu->flags))
-=09=09hci_unregister_dev(hdev);
+=09if (proto_ready)
+=09=09serdev_device_write_flush(hu->serdev);
=20
 =09/* Close the protocol before freeing hdev (intrinsically purges queues)=
.
 =09 * Some protocol close handlers (e.g. qca_close) may still access the
--=20
2.98.0


