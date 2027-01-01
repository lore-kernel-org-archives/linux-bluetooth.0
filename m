Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807875;
	b=OEvPPoH+tVWJFF5Eyi4jFgllMiiXuNKeVjCK96aRI+ooJo+9QLMxMqzdD/xLbexGfN6C
	 efSW5HLuQtN8D+14W5ZP+XSEmujvspzcPOhQyXDaC0IeUSHy4vTmM8W8SrjkWrgmjvtIZ
	 QwQRWIOhUuw90+Z1Y2BLx/9+gzt8fp0Bk1NbIwzZjmjjmXfve87HqOU0ykf8XFOyNupzq
	 yd9beowXctzmbciFwuFoQiYiGoeov69mvStzL1HSHOR+1LNCyTuf28kBzfJo6dyIYCzCY
	 GtJpJwHxCVnzGh4aHyDKaVn1ttgQA4KhQ5qtANSe8Yaavggidp9/yBuCYGwgk1pmzNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807875;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=hMHhM01S3TIj0L4UCacLpjpB8AK05wG2tEvY+BJ/3JE=;
	b=VEwwvk8cxNMrAPFsrWbbox5SfPQjV6myr/TLRFKe4spOmiyHuc3+Eed257yXQWxsK4Ww
	 6LqsawfDfW+tXabIcF52N00fZA7FeYEcY2q68iUf3cgauC/vTwtij/aBaIqJPWbDuA14Z
	 vmOAUPmKVz1Y9dm/C0dZjrkTlwUAiejPpMOUPemSCP20RhGy40XHdwsPm49nEUyNED0a3
	 0+RDsCWWH8MkUuEFML/b+eODSGA51LbEeOHW6nAtq2BBTkBZ7lLoyxnk8dNTi+s8/dvn8
	 uNHTtPx1i3r88s7GCEkEKBqW42Adek3IKmrlIlXQHb2HEs5YGoP2kidENzjrS/+oZbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=Yo8Liff0;
	arc=none smtp.remote-ip=185.70.43.23
Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93982606A31F;
	Fri,  1 Jan 2027 12:51:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93982606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=Yo8Liff0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798807872; x=1799067072;
	bh=hMHhM01S3TIj0L4UCacLpjpB8AK05wG2tEvY+BJ/3JE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Yo8Liff0uw7nWxjr3IGKGI4bNTMBzzF47kZzn8CNjGJD3sanofEewfwI1FfDs3GGo
	 PHbNJkrjFmJxR47NAuQWCmlmiFOZ307vL/Tu5M+EvSD70OZkb8rZVkM2z4qbXtpldV
	 ob2tqyoG703gHMDF1HWlIW80+VuUtW2EMgLp09jgkgTrE3MjwNBwU5px+g9W09Ar/p
	 dJkCv8VbC4/0DDuu3/BP85b1bZgOlKCzewEh9DkHeSdidy2H90HmUiP//KgJ4jA3E5
	 Qa9q+ana6jPIFz06cGTN9lgn2/11eOBFItBVYBRYj+cerCgU8S+gzBFlDQjJxJWqCK
	 O1yeKsPf0plog==
Date: Fri, 01 Jan 2027 12:51:08 +0000
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
From: Yun Wang <arsenova@a7snv.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: [PATCH 6.6.y v3 3/3] Bluetooth: hci_serdev: Unregister HCI before freeing the TX buffer
Message-ID: <20270101125030.3405472-4-arsenova@a7snv.com>
In-Reply-To: <20270101125030.3405472-1-arsenova@a7snv.com>
References: <mjDo960Edrk-ApEpEpPDNxU3JgaJ6m3yYhLQxHYvi-ocfRrny8YvCImbSQCMkspnAcpGh3uTe5udsN76UBmzkQ2jEtJXWkYNHwMtOOFHK70=@a7snv.com> <2026-12-30-1-daily-reply-0001@kernel.org> <20270101125030.3405472-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 2802e81a13c668e7ada8981fd81028693c8dfd1d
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
  disable_work(). Split __hci_uart_flush() out of hci_uart_flush(), as
  62fd917f6d2d does, so that hci_uart_close() checks HCI_UNREGISTER only
  once and never closes the port without flushing it. ]
Signed-off-by: Yun Wang <arsenova@a7snv.com>
---
 drivers/bluetooth/hci_serdev.c | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/drivers/bluetooth/hci_serdev.c b/drivers/bluetooth/hci_serdev.=
c
index 57836a3e4ad1..16316d569a5a 100644
--- a/drivers/bluetooth/hci_serdev.c
+++ b/drivers/bluetooth/hci_serdev.c
@@ -91,7 +91,7 @@ static void hci_uart_write_work(struct work_struct *work)
 /* ------- Interface to HCI layer ------ */
=20
 /* Reset device */
-static int hci_uart_flush(struct hci_dev *hdev)
+static void __hci_uart_flush(struct hci_dev *hdev)
 {
 =09struct hci_uart *hu  =3D hci_get_drvdata(hdev);
=20
@@ -102,12 +102,20 @@ static int hci_uart_flush(struct hci_dev *hdev)
 =09}
=20
 =09if (!test_bit(HCI_UART_PROTO_READY, &hu->flags))
-=09=09return 0;
+=09=09return;
=20
 =09/* Flush any pending characters in the driver and discipline. */
 =09serdev_device_write_flush(hu->serdev);
=20
 =09hu->proto->flush(hu);
+}
+
+static int hci_uart_flush(struct hci_dev *hdev)
+{
+=09if (hci_dev_test_flag(hdev, HCI_UNREGISTER))
+=09=09return 0;
+
+=09__hci_uart_flush(hdev);
=20
 =09return 0;
 }
@@ -144,10 +152,13 @@ static int hci_uart_close(struct hci_dev *hdev)
=20
 =09BT_DBG("hdev %p", hdev);
=20
+=09if (hci_dev_test_flag(hdev, HCI_UNREGISTER))
+=09=09return 0;
+
 =09if (!test_bit(HCI_UART_PROTO_READY, &hu->flags))
 =09=09return 0;
=20
-=09hci_uart_flush(hdev);
+=09__hci_uart_flush(hdev);
 =09hdev->flush =3D NULL;
=20
 =09/* When QUIRK HCI_QUIRK_NON_PERSISTENT_SETUP is set by driver,
@@ -402,6 +413,10 @@ void hci_uart_unregister_device(struct hci_uart *hu)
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
@@ -423,16 +438,16 @@ void hci_uart_unregister_device(struct hci_uart *hu)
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


