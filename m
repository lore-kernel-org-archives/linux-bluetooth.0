Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284450;
	b=dswY9ea/WYouBlIezuFKwnCat0EqCsLkavzPIoXgcjGM81XPEeGBPCUwT9jNgyfOXcJZ
	 M6nfS2ttyJIvqS27qBhCMLRyTQVb8/+/EMJwZMNp38vOTvY63a8jhJIsEtSj6LyfbExSF
	 anAuGrLRhDficaAVOcwwkqaIBYQr3n4TngLerGqWYgw8w1tf9+PEGHUMyKXbjtaGw2HMr
	 btxcBJnAWQMCAKBT91Sz3RMI0o+Fyr4cxp/JwJoJw/HlEb/lHZ3Eexf8j1QVsw+ittKGG
	 +p/jmR1giCWTc/fkzVIQ/IOPt1To4dYdSUMndaSEBSJxbhf+UHpL8daFB46WBy4kxog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284450;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=E5a+hIB4K6Q2WNctwiT5t7Lp8Al8Zk8bsDFCN8y+MkY=;
	b=CnTSe7ZRA00THXWllWuGk1kfXM24t4Dhxr1iU1bBefexkcMmnmq+jIzk5nt4OZI9fe/8
	 uXA77gBTWtmkVi/1eiFqQBTnDyJ718zcadCcKCrnozRodJyaKJi0upxhmCs5tNV0CiLun
	 Frb+5vtIeiHHC/PIP6sKnMNPaVgnHc/Fs49NP0NKUGkRjhcYQMoamLEvv7YWbcP+LY/9b
	 39S3LoQvImhX6sYNCy5OsDx+xOfjIpNKI477A+NluE/phtQ7+sQcKYHITfwfXOa1qOV1g
	 y/tQUH44DSof72BgrTOPQKl87UETHgCmpmI8Shn8Xa928PtIh6Pp1P3YhkUNrWO97uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=R2PQNjdv;
	arc=none smtp.remote-ip=79.135.106.105
Received: from mail-106105.protonmail.ch (mail-106105.protonmail.ch [79.135.106.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877DE606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 11:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 877DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=R2PQNjdv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798284447; x=1798543647;
	bh=E5a+hIB4K6Q2WNctwiT5t7Lp8Al8Zk8bsDFCN8y+MkY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=R2PQNjdvcTgFlnxN0AWfRrGRKfQN0+3X4lQAsIft4m5JNqPfeRQzlAqB/ml3DO84p
	 e9nisPyRNl65mWVd7z5cMWvvKKuWs/fWXlNQWeEr3a/uidCltvc39qrtTxY9jcmMOM
	 +CzGiqCFq7pQ495JW16fWQ6qaa1XtmqzcBVlp6tzzXGrgADXZM/WPAlMwzbUglgr5X
	 tsvWiS3NKgoODZoESFgAUplyF0j0BZp6BKpvTuRBSpt3VgjZrJ57FwQQuYN4j0TFVs
	 qQmUTa7ZSgiL69/+BlO3Zzk6Rt8im1Jq2iDFaNm5wssLo8XydT/MJV9sEgzLr/3QT6
	 gkiP0tClalLXg==
Date: Sat, 26 Dec 2026 11:27:22 +0000
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
From: Yun Wang <arsenova@a7snv.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, Zhao Li <enderaoelyther@gmail.com>, Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: [PATCH 6.12.y v2 3/5] Bluetooth: hci_serdev: serialize flush with transmit work
Message-ID: <20261226112640.1319452-4-arsenova@a7snv.com>
In-Reply-To: <20261226112640.1319452-1-arsenova@a7snv.com>
References: <20261224174346.3616894-1-arsenova@a7snv.com> <2026-12-25-1-daily-reply-r2-0001@kernel.org> <20261226112640.1319452-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 46495f64038a123e196e003476ea5a621f819732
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

From: Zhao Li <enderaoelyther@gmail.com>

commit ee43bade37c4578b52a76cf0cdb199d3c0019506 upstream.

hci_uart_flush() runs on HCI close and reset and frees hu->tx_skb while
write_work may still be sending the same partial frame. The worker can
then resume with a freed skb, or both paths can free the frame.

The tty flush has stopped write_work before freeing the partial frame
since commit 1b0d946d6f08 ("Bluetooth: hci_uart: clear HCI_UART_SENDING
when write_work is canceled"). Do the same in the serdev flush: disable
and drain write_work before releasing the frame, and hold
HCI_UART_SENDING meanwhile so that hci_uart_tx_wakeup() only records
HCI_UART_TX_WAKEUP. Then re-enable the work, release SENDING and replay
a wakeup that arrived in between.

AI assistance was used.

Fixes: 82f5169bf3d3 ("Bluetooth: hci_uart: add serdev driver support librar=
y")
Cc: stable@vger.kernel.org # needs adjustments for <=3D 7.4
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Yun Wang <arsenova@a7snv.com>
---
 drivers/bluetooth/hci_serdev.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/bluetooth/hci_serdev.c b/drivers/bluetooth/hci_serdev.=
c
index c69c86584217..b58724baa825 100644
--- a/drivers/bluetooth/hci_serdev.c
+++ b/drivers/bluetooth/hci_serdev.c
@@ -97,17 +97,26 @@ static int hci_uart_flush(struct hci_dev *hdev)
=20
 =09BT_DBG("hdev %p serdev %p", hdev, hu->serdev);
=20
+=09/* Stop write_work and hold SENDING so wakeups only set TX_WAKEUP. */
+=09disable_work_sync(&hu->write_work);
+=09set_bit(HCI_UART_SENDING, &hu->tx_state);
+
 =09if (hu->tx_skb) {
 =09=09kfree_skb(hu->tx_skb); hu->tx_skb =3D NULL;
 =09}
=20
-=09if (!test_bit(HCI_UART_PROTO_READY, &hu->flags))
-=09=09return 0;
+=09if (test_bit(HCI_UART_PROTO_READY, &hu->flags)) {
+=09=09/* Flush any pending characters in the driver and discipline. */
+=09=09serdev_device_write_flush(hu->serdev);
=20
-=09/* Flush any pending characters in the driver and discipline. */
-=09serdev_device_write_flush(hu->serdev);
+=09=09hu->proto->flush(hu);
+=09}
=20
-=09hu->proto->flush(hu);
+=09/* Resume TX and replay a wakeup recorded while it was stopped. */
+=09enable_work(&hu->write_work);
+=09clear_bit(HCI_UART_SENDING, &hu->tx_state);
+=09if (test_bit(HCI_UART_TX_WAKEUP, &hu->tx_state))
+=09=09hci_uart_tx_wakeup(hu);
=20
 =09return 0;
 }
--=20
2.98.0


