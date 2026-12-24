Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798134278;
	b=rmAkpG2p6maXHCBi7HYLw7+LMFyzuXLxII4mMnmpKqxEwxde262zjxtDY8PaE6lBSXoZ
	 SKee/sVcwg/55E2tEbfhElheFpD3M1RmZ7ou6JwXahJG4Znyetx5mUh7hlzAuEjnOKNJj
	 SNerfnXmScDYzDD9f4CWfyd/uJSgWfkI8C9bvHQcjYU/4bRAN71zKLzUML7IscFplLApk
	 sqG0NEHlF61XmMCVewL55gnDhjWMoZlEDB4Cd85C73ai3KFHXwfQjJ9vwiFKr5+HGTnQL
	 xUMiLKDnU9EcYK2jORxWRIuxgmA/+pMNs1dspShL3LshEZzhExJuMWkiMiYouCbWEJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798134278;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=FVOcyk5IdK1zV98XQAHdAb7jQXmRUJccPof1kSnNPlc=;
	b=w53ikxh7uFRbPZr9rkyztwkroISZdv0FKU2FOK4Q7W3h2M8sZV2NMEXzYFfy+TcrkWUz
	 gNG18MgEZRkwQ7ZbQBYBi+NUGDEmxnrsu6W0xJk8m8nTlchB062h50kt36ypMU4DbroHT
	 7u1VE6mNqZZeL/iIW5AsUeb9lSYVXEOSs6DTUHvq0JqyX9NFBIX/qusRG6ogJbUZSxun0
	 62FKEOMOLR/KalmAZVpUerfmOrYgA5hqJG4VeKRD0IZldjvkOuG6EFIbEOmT/vjqOnhp2
	 z0K7ftArGLzjEkbnQCB1aoTJegM0XWQ7VfwblBqybmOYuaMj0LN1/X9csjae9a4T+0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=MLeRVHoQ;
	arc=none smtp.remote-ip=79.135.106.117
Received: from mail-106117.protonmail.ch (mail-106117.protonmail.ch [79.135.106.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A4E1606A324
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 17:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A4E1606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=MLeRVHoQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798134273; x=1798393473;
	bh=FVOcyk5IdK1zV98XQAHdAb7jQXmRUJccPof1kSnNPlc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=MLeRVHoQOr+6WNzJy8qLYthapK95P1upcu8fKg7HwQfxlIl+JJucjoD4Dz/7i7cBX
	 6md25+WTgvC05qUMxdMgyfgrLfsccPRYun0pyWXx9WKtj8MVpZ5DibUHtJ3OuON1qi
	 Pzw9cKL6r3a8abF0dRb4GZZqb0sUXZz0qfxG2n8Mm96s+EwGXO1CHg52wuUHOSQiUM
	 kPlzhx7qHkY5LDqHcrh+i5w+E+ropdRIJT4jQrAyZhO+X2Bq0CdFlKGD0kp2WIOZfK
	 gvhv46PuEJ7Jyz63dx+mCJwGG1SRXkWeKcNPgacOKwNiYyqO4Wsm4dwkIfv8QrYnqy
	 z8J2gAOa67lEg==
Date: Thu, 24 Dec 2026 17:44:27 +0000
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
From: Yun Wang <arsenova@a7snv.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, Zhao Li <enderaoelyther@gmail.com>
Subject: [PATCH 6.12.y 4/4] Bluetooth: hci_serdev: Unregister HCI before freeing the TX buffer
Message-ID: <20261224174346.3616894-5-arsenova@a7snv.com>
In-Reply-To: <20261224174346.3616894-1-arsenova@a7snv.com>
References: <20261215115054.4052254-1-arsenova@a7snv.com> <2026-12-23-1-daily-reply-0005@kernel.org> <20261224174346.3616894-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 6b4b1e702070320cb5472e39081494fffae4b71d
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


