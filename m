Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284459;
	b=lx3zDPGVR/0eGp3MZ9x1MLFwBRjRLSviR9UyR+s8YOgIceQ4WR0Veib8mvRXiF7fcmRh
	 IdwGQmU6NV+AKL3uYRcYR1woFSXTb1/Ztsj1/nqgkYrgdGV+pnmBOHuHQmoK7Nk7Pwe6U
	 igV20Qoyo3eDdRoMYQEhLaPjbnrUmLnJOSXlHe0Jnn+O/WxiaCOYuP4+4XnUG+PcwkEpi
	 qnKvHTTZwMzOzBzhqhhiBByOFJkH3pFb3/0OiHOX66Flie9kTLK6bfZNlk+axQTF7vpLk
	 Oij2190VO96Fv/l1a6V/jwrIAzA5YUu6ANbaMQiS7KTvdD3el9TmpRcd207sRVoKM9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284459;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=TgFDBDYGXXC93ghEVfISm6Rcsask0P7F07UPIP+vu3w=;
	b=FUM1pnDTmJPZzQ5m1UMxMGbS9Wfh3iB1K0z0hpuWScd5ucIFaHln4TB/p3vHgcPCfCi9
	 7UuPsOGJutAOkfam1ylHXF3q+Qgnn/xQbJVJwqw73SD60DuAJWT1RSQYu8P5PQvowhYhc
	 LF27BhdwJf9wIqAuQQ6sFMDDILwspwkT4YjytO2hWERk1Jk2a8AK6tBtyuVz68n5AhboI
	 N4/4T5r1nSZWId4u2mown0z+Agu1/OtcWt4WILDVFUmpcMeGBWI6CKBM+PmteawP4bTSd
	 qxsGf1fsWPiY9uQjXkIBotKuzK2KtAU/iQGHWn5H5F0hF2uTUc19Nf6UMu7cutjMBdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=I9Dx7a9j;
	arc=none smtp.remote-ip=109.224.244.22
Received: from mail-24422.protonmail.ch (mail-24422.protonmail.ch [109.224.244.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D73606A31F;
	Sat, 26 Dec 2026 11:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26D73606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=I9Dx7a9j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798284457; x=1798543657;
	bh=TgFDBDYGXXC93ghEVfISm6Rcsask0P7F07UPIP+vu3w=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=I9Dx7a9jrgP5ODFugvs4NM0YPEcvycMaR4zeb2q2FAAJ1OzUPQDKu5QdZ6IYoJXuV
	 KpMcabPctePl2EQulQsNSRdiCyX8AveNbh5I6r6IFVywM5eQA7K6cNSQu/EXDErdGQ
	 D1hSylTdggG6hmJ+P8BIuiRjFT3sKaHX8hfC9j9eRc789UCK8lZTvx/zPBvtXt5C2G
	 oQlq5IWlBzGep+ni456L1CiJPmpGPRCmZqnVf7jpvq/bkTFFsVOVBLmGWLVy5yInLm
	 63my7nN72vl5nlTlbVkvyVI5/dy0J4XxY048fWm3W6uAIz5MpyVTuxqjlVJ69M84xd
	 VAgxw2l0D77Hw==
Date: Sat, 26 Dec 2026 11:27:32 +0000
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
From: Yun Wang <arsenova@a7snv.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, Zhao Li <enderaoelyther@gmail.com>, Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: [PATCH 6.12.y v2 4/5] Bluetooth: hci_serdev: stop write_work before closing the port
Message-ID: <20261226112640.1319452-5-arsenova@a7snv.com>
In-Reply-To: <20261226112640.1319452-1-arsenova@a7snv.com>
References: <20261224174346.3616894-1-arsenova@a7snv.com> <2026-12-25-1-daily-reply-r2-0001@kernel.org> <20261226112640.1319452-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 2180cbb316732e46c8b4ee3cda89bd0255ab105c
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

commit 62fd917f6d2df1a399a453138c2b7cbd563f8f95 upstream.

With HCI_QUIRK_NON_PERSISTENT_SETUP, hci_uart_close() closes the serdev
port without keeping write_work off. The hci_uart_flush() call right
before closing re-enables write_work and may replay a recorded wakeup,
and hci_uart_tx_wakeup() queues it from any caller that passed the
HCI_UART_PROTO_READY test, such as the serdev write_wakeup callback.
write_work can then call ttyport_write_buf() while ttyport_close()
releases the tty, so it writes through a released tty.

Move the flush into __hci_uart_flush() with a resume_tx argument.
hci_uart_close() passes false when it is about to close the port, so
write_work stays disabled and HCI_UART_SENDING stays set after the
flush. It then clears HCI_UART_PROTO_READY under percpu_down_write(),
which waits for any hci_uart_tx_wakeup() already past its
HCI_UART_PROTO_READY test, and closes the port. Only then does it clear
HCI_UART_TX_WAKEUP, re-enable write_work and clear HCI_UART_SENDING: the
next open reuses hu and does not reset tx_state, and a stale SENDING
would stop every later wakeup from queuing write_work.

Found by code review. Compile-tested with W=3D1.

Fixes: de8892df72be ("Bluetooth: hci_serdev: Close UART port if NON_PERSIST=
ENT_SETUP is set")
Suggested-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
[ Use test_bit() on hdev->quirks, hci_test_quirk() does not exist here. ]
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Yun Wang <arsenova@a7snv.com>
---
 drivers/bluetooth/hci_serdev.c | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/drivers/bluetooth/hci_serdev.c b/drivers/bluetooth/hci_serdev.=
c
index b58724baa825..1d859f6c8b7c 100644
--- a/drivers/bluetooth/hci_serdev.c
+++ b/drivers/bluetooth/hci_serdev.c
@@ -91,7 +91,7 @@ static void hci_uart_write_work(struct work_struct *work)
 /* ------- Interface to HCI layer ------ */
=20
 /* Reset device */
-static int hci_uart_flush(struct hci_dev *hdev)
+static void __hci_uart_flush(struct hci_dev *hdev, bool resume_tx)
 {
 =09struct hci_uart *hu  =3D hci_get_drvdata(hdev);
=20
@@ -112,11 +112,19 @@ static int hci_uart_flush(struct hci_dev *hdev)
 =09=09hu->proto->flush(hu);
 =09}
=20
+=09if (!resume_tx)
+=09=09return;
+
 =09/* Resume TX and replay a wakeup recorded while it was stopped. */
 =09enable_work(&hu->write_work);
 =09clear_bit(HCI_UART_SENDING, &hu->tx_state);
 =09if (test_bit(HCI_UART_TX_WAKEUP, &hu->tx_state))
 =09=09hci_uart_tx_wakeup(hu);
+}
+
+static int hci_uart_flush(struct hci_dev *hdev)
+{
+=09__hci_uart_flush(hdev, true);
=20
 =09return 0;
 }
@@ -150,22 +158,34 @@ static int hci_uart_open(struct hci_dev *hdev)
 static int hci_uart_close(struct hci_dev *hdev)
 {
 =09struct hci_uart *hu =3D hci_get_drvdata(hdev);
+=09bool close_port;
=20
 =09BT_DBG("hdev %p", hdev);
=20
 =09if (!test_bit(HCI_UART_PROTO_READY, &hu->flags))
 =09=09return 0;
=20
-=09hci_uart_flush(hdev);
+=09close_port =3D test_bit(HCI_QUIRK_NON_PERSISTENT_SETUP, &hdev->quirks);
+
+=09/* Keep write_work disabled until the port is closed. */
+=09__hci_uart_flush(hdev, !close_port);
 =09hdev->flush =3D NULL;
=20
 =09/* When QUIRK HCI_QUIRK_NON_PERSISTENT_SETUP is set by driver,
 =09 * BT SOC is completely powered OFF during BT OFF, holding port
 =09 * open may drain the battery.
 =09 */
-=09if (test_bit(HCI_QUIRK_NON_PERSISTENT_SETUP, &hdev->quirks)) {
+=09if (close_port) {
+=09=09/* Drain wakeups that passed the PROTO_READY test. */
+=09=09percpu_down_write(&hu->proto_lock);
 =09=09clear_bit(HCI_UART_PROTO_READY, &hu->flags);
+=09=09percpu_up_write(&hu->proto_lock);
+
 =09=09serdev_device_close(hu->serdev);
+
+=09=09clear_bit(HCI_UART_TX_WAKEUP, &hu->tx_state);
+=09=09enable_work(&hu->write_work);
+=09=09clear_bit(HCI_UART_SENDING, &hu->tx_state);
 =09}
=20
 =09return 0;
--=20
2.98.0


