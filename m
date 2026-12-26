Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284472;
	b=xN4zoVor67AIwm1Mf9eT8NlP5IVtut6YjupSMn0iwXWwcwqIbgWYAXZGb1g/WVkrRdm3
	 /tP0P2o9fXRhZpg87Bmeifxw6FGFVlkokipDLCICjXtcZQUc3C9XX0BIOefLrwJqbPnXt
	 TVi4H/29nZV5f1EPIcodtdOaF7iE3s8U8ZUkpX1sGYbEnrHR6ijqwMbmBj74WOrMEQ7tQ
	 LvFvSHrjAYWC6uN9DMyPFgHq0gXs2NmQd1HPHf0BtBoWyZ7S3xaXo0e6AI4M2MpWnqqxR
	 So1y7YZsKxH8BfxubdziGKBzwKI0oG37naUVWkEX4SgoQI6lemcPlCSJSn9sbqO6I7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284472;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=FVOcyk5IdK1zV98XQAHdAb7jQXmRUJccPof1kSnNPlc=;
	b=mj1MbqLFn6pmFEZJ4ttiHaPpKctkdvWL/S8+kh0eIj6Y25XyzEmI+r6s/f8l75IKSVvb
	 UdnrSy3oPSI//4vmYp/4SbS068w6B4FUAHbp+H0eT5eipXvdLvnEwxSRlGsIz0KgCH9W+
	 47iyvhjy0UkpJJiun9Ru3kY/oXj0FgSjdA3jJbpmR+NvV0/em2Ai7/cvgYoQrxAOL35CC
	 3HIhtrQZr0mtNxxjUCBSPdUkgjjmEke5WDyFQw9D/WRyqyw2McjEpWFOfL/89qblv0qAf
	 kVzsoGuq4bQZ4M0x023VNJi7cbKDEABbsYvvTwz5vtbPLisL6xSiqrOKZbVjXvcOq+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=EMLezxxR;
	arc=none smtp.remote-ip=109.224.244.20
Received: from mail-24420.protonmail.ch (mail-24420.protonmail.ch [109.224.244.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA4D606A322
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 11:27:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FA4D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=EMLezxxR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798284469; x=1798543669;
	bh=FVOcyk5IdK1zV98XQAHdAb7jQXmRUJccPof1kSnNPlc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=EMLezxxRW0Z2QaGthv1JDHUBtMjUJ+I/uURin71aDQMowyy4F/FaWuhoAcO9aR1PN
	 TOsJ1BQTWbpuVn9Qu/NzmbNfy/8L1pUnK58Ta509X2ECSMH0rRUEIJgeOj9/sNgk0B
	 57oeBMO88+dMmkZD47mCVnTCOJ+KJtOVA5Kzr1EyaE5dPaCZaGASh30kzXa2pqMjrR
	 qCG0Lx/RJztrqurjvCN456aknFxZAm5rdcgsxacGsZNFW+SyQXMIlD/Q52SkKpSeRU
	 UXFa5dkoIraUSUpHxRhRZr19IDQ80WXHi/W7ikR6nUTb4ql5lskfLawjaBp0WId7wE
	 11JIAYFLV7H4A==
Date: Sat, 26 Dec 2026 11:27:44 +0000
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
From: Yun Wang <arsenova@a7snv.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, Zhao Li <enderaoelyther@gmail.com>, Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: [PATCH 6.12.y v2 5/5] Bluetooth: hci_serdev: Unregister HCI before freeing the TX buffer
Message-ID: <20261226112640.1319452-6-arsenova@a7snv.com>
In-Reply-To: <20261226112640.1319452-1-arsenova@a7snv.com>
References: <20261224174346.3616894-1-arsenova@a7snv.com> <2026-12-25-1-daily-reply-r2-0001@kernel.org> <20261226112640.1319452-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: c0c965990418934f744ec44f5e15752c9c3fb5de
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
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Yun Wang <arsenova@a7snv.com>
---
 drivers/bluetooth/hci_serdev.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/bluetooth/hci_serdev.c b/drivers/bluetooth/hci_serdev.=
c
index 1d859f6c8b7c..752704d1073b 100644
--- a/drivers/bluetooth/hci_serdev.c
+++ b/drivers/bluetooth/hci_serdev.c
@@ -124,6 +124,9 @@ static void __hci_uart_flush(struct hci_dev *hdev, bool=
 resume_tx)
=20
 static int hci_uart_flush(struct hci_dev *hdev)
 {
+=09if (hci_dev_test_flag(hdev, HCI_UNREGISTER))
+=09=09return 0;
+
 =09__hci_uart_flush(hdev, true);
=20
 =09return 0;
@@ -162,6 +165,9 @@ static int hci_uart_close(struct hci_dev *hdev)
=20
 =09BT_DBG("hdev %p", hdev);
=20
+=09if (hci_dev_test_flag(hdev, HCI_UNREGISTER))
+=09=09return 0;
+
 =09if (!test_bit(HCI_UART_PROTO_READY, &hu->flags))
 =09=09return 0;
=20
@@ -431,6 +437,10 @@ void hci_uart_unregister_device(struct hci_uart *hu)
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
@@ -452,16 +462,16 @@ void hci_uart_unregister_device(struct hci_uart *hu)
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


