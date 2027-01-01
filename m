Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798808981;
	b=oSn+vUH7K4ycDptRyWQo62/9ENCnnk/zAu86jOph4aNrIdaom+MVmg9tE9Xe+NMqO0Fm
	 9JvpBabk8xl7R/kxllaEos0Vvo2HsrB+K2Qm+zBpIKVQskox2fE0ecK7mLATi5UAVT0Y9
	 nvMjIp8WkIm8dS++/n834jaayhgOoEyvVgu6m66RozqzYuz2tr7+cVkhNdIId/N9VU+7B
	 yGuVVRykJiEPJ7NRIODqz0KOlm4u60Ro9mYeFza3uzq4XcLb63m5TGDswYCONc6hnaZbh
	 A2TWYxgyOYhacwG60lIj6Bsi6eHHhDOZmCbjuRJuWnq79gCbMBEnQwI2J0SsETBPHjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798808981;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=aZ5HuHLZDPRFGDoy2hIqvxRhFzJBUGPziW0f1STa9ck=;
	b=RRk79KjQXT5mTJz9XI2EPD8cvlfMlb9LiHfQVqg1alB7TeqPfDCrNzQy7z0U5eSGJ7Td
	 ZL0mF8RMOj1CEkEl3wKwhQ8LuMKpHw8GcAJKkJqs88Ia7uioFi29Rt+MELucHUoWmwJOC
	 Erh1/W/Y/qHLsRaWkusI8oU2BI7bYEXzeGxvBxwubqKzLNEO2DI4+wrGsHmiqsYPUEbrt
	 riPAzkZtdUo+cu07LSjcrL50tKTNsdvMH/IvHdo8FKZFzKtb+uWwSz1xccA+aoyRHu4hb
	 WH/hZENMuz3EGPpMQHNuo+LezZC4XRVlAJfaTOQKLgLpyX5Xfut9CvgVtGFGfrOp90Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=sczkZesn;
	arc=none smtp.remote-ip=79.135.106.27
Received: from mail-10627.protonmail.ch (mail-10627.protonmail.ch [79.135.106.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A34606A684;
	Fri,  1 Jan 2027 13:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A34606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=sczkZesn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798808978; x=1799068178;
	bh=aZ5HuHLZDPRFGDoy2hIqvxRhFzJBUGPziW0f1STa9ck=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=sczkZesn58FSANjjvN4qRp6HvbZJjbHuIdt3inqZvv9cp66S3ZAobsSqSqAfI7b/I
	 0TsJxUrq3TVNu1ZC0IsqZciag5dTm0X9aWwmFY85gFMvh8fNP8dK1Gego2dSXgpRDJ
	 1d4Snu8ZGiCeT7ZnrLz+T/C+4DWk2aDO9MgY+DjwLzVZA3FISx+JF+/n6nJyGAwBDT
	 4z50sIfxMfQ0AmwFybmw5DupOflTGRrezMdKP6HxYeXQE03NvWWOLiNQcNNCfv5uAg
	 Z34QMzbr9ZwlPkUFPng5IKSJIKS8aro/XFOTDLvQHdGE78OvqXMNByUcFy2RqGiB/F
	 +yYLMv/fE4amg==
Date: Fri, 01 Jan 2027 13:09:34 +0000
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
From: Yun Wang <arsenova@a7snv.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: [PATCH 6.1.y v3 1/3] Bluetooth: hci_qca: Do not write to the serial port after it is closed
Message-ID: <20270101130909.3415159-2-arsenova@a7snv.com>
In-Reply-To: <20270101130909.3415159-1-arsenova@a7snv.com>
References: <mjDo960Edrk-ApEpEpPDNxU3JgaJ6m3yYhLQxHYvi-ocfRrny8YvCImbSQCMkspnAcpGh3uTe5udsN76UBmzkQ2jEtJXWkYNHwMtOOFHK70=@a7snv.com> <2026-12-30-1-daily-reply-0001@kernel.org> <20270101130909.3415159-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 20ca8d0cbe38bc43f4ef11fcce1fc632fbfea585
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

From: Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>

commit 4e93c65f87825e1e012bce56615320aeb123815d upstream.

hci_uart_close() closes the serdev port if HCI_QUIRK_NON_PERSISTENT_SETUP
is set (for example, for the WCN399x family). A failed hci_dev_open_sync()
following a successful qca_setup() calls hdev->close() but not
hdev->shutdown(), so the port is closed while power->vregs_on is left true.
qca_serdev_remove() then passes its power->vregs_on test and calls
qca_power_off(), which writes to the closed port unconditionally.

Seen on a WCN3988 by unbinding the driver after a controller failure. The
trace below is from a 7.0.0 based kernel, where qca_power_off() was still
named qca_power_shutdown():

  Unable to handle kernel NULL pointer dereference at virtual address
  0000000000000038
  Call trace:
   tty_set_termios+0x50/0x238 (P)
   ttyport_set_baudrate+0x84/0xc0
   serdev_device_set_baudrate+0x24/0x40
   qca_power_shutdown+0x158/0x1fc [hci_uart]
   qca_serdev_remove+0x54/0x68 [hci_uart]
   serdev_drv_remove+0x1c/0x2c
   device_remove+0x4c/0x80
   device_release_driver_internal+0x1cc/0x224
   device_driver_detach+0x18/0x24
   unbind_store+0xb4/0xc0

Check HCI_UART_PROTO_READY, which hci_uart_close() clears in the same place
it closes the port, before writing to it. The regulator disable is left
unconditional so the controller is still powered down.

The dangling serport->tty that turns this into a use-after-free is
addressed in a separate patch.

Fixes: fa9ad876b8e0 ("Bluetooth: hci_qca: Add support for Qualcomm Bluetoot=
h chip wcn3990")
Signed-off-by: Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
[ Keep qca_power_shutdown() as it is here, where the serial writes and
  qca_regulator_disable() share one switch case. ]
Signed-off-by: Yun Wang <arsenova@a7snv.com>
---
 drivers/bluetooth/hci_qca.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index 5881ecd74d88..be3c6c37ac3b 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -2081,8 +2081,8 @@ static void qca_power_shutdown(struct hci_uart *hu)
 =09enum qca_btsoc_type soc_type =3D qca_soc_type(hu);
 =09bool sw_ctrl_state;
=20
-=09/* From this point we go into power off state. But serial port is
-=09 * still open, stop queueing the IBS data and flush all the buffered
+=09/* From this point we go into power off state. But serial port may
+=09 * still be open, stop queueing the IBS data and flush all the buffered
 =09 * data in skb's.
 =09 */
 =09spin_lock_irqsave(&qca->hci_ibs_lock, flags);
@@ -2103,8 +2103,14 @@ static void qca_power_shutdown(struct hci_uart *hu)
 =09case QCA_WCN3990:
 =09case QCA_WCN3991:
 =09case QCA_WCN3998:
-=09=09host_set_baudrate(hu, 2400);
-=09=09qca_send_power_pulse(hu, false);
+=09=09/* Both of these write to the serial port which may have
+=09=09 * already been closed by hci_uart_close(), which closes
+=09=09 * the port if HCI_QUIRK_NON_PERSISTENT_SETUP is set.
+=09=09 */
+=09=09if (test_bit(HCI_UART_PROTO_READY, &hu->flags)) {
+=09=09=09host_set_baudrate(hu, 2400);
+=09=09=09qca_send_power_pulse(hu, false);
+=09=09}
 =09=09qca_regulator_disable(qcadev);
 =09=09break;
=20
--=20
2.98.0


