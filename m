Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284978;
	b=E+3vulIUzHsDxg7qIt0/RURbXfka09Tt8adphx1WFQy0VOWO1cT8fxKkU9mMJl6PV1T0
	 xjuiEof3RoCdA5C+bbx/HZxPS8UIcC2ZxYr4RS+k5rcs6co8Pddq5nwml2sIDO+DiihAv
	 ZowR9DllKiKeETs2y0VqjCuvb9W6fVbdC0byMc4NwstFrnwPFLom9By2WVF73juel4k7h
	 N1L5ofLEfo+i8XcG45h5dK91Thx0BIbyL1CGXem6StxaCWbsouKwAU7ya41vcyU7nQf6M
	 nej912MLW5N7oRkt1TC9rKPe6O/J0DHrDi8vcpgg5+ObYFpQiGR63jxu2eYcw8fNORQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284978;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=C+FiqydzcUYHcs6zjPERkn0j3Ddge03bbVyqKGf3TsU=;
	b=pK1L/LFWcGnhlD5T3QjtHfexC2bi8jbEOV4U6RjVPGuBL0rkd5bzc9GGBcdH2jrAnYLL
	 pS2WI8tY53tE3xbNd+P0QvhJlS+Dntum6zLYS17rznScAQF7wNgBrQNYE/09dTBhxHgCU
	 xSOVDI3o5eEbJ5cb1h565rr0ulouL6tRdim/ani/qvegebPFEBElW1+8UU4fM4mXMGoM8
	 mNSlF8CWDqu3k9Ud0V4SHwh2vP5xsWpsjSFJBtTf1zGqiPKVJOly9HhY4mpIosjVRv8w0
	 no0jEK99GFP4pla6DhrMgflAzGbHkVhQZ7snXIvqz2/TibLybZSEUywNu9R+/74j6iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=RFlsTWuy;
	arc=none smtp.remote-ip=185.70.43.23
Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41474606A320;
	Sat, 26 Dec 2026 11:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41474606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=RFlsTWuy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798284976; x=1798544176;
	bh=C+FiqydzcUYHcs6zjPERkn0j3Ddge03bbVyqKGf3TsU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=RFlsTWuyOek7N1UhHAT11KCe5tJNI1Nb2jlPilrP4tMbRbMSezhC+gcTa+5zV+hgA
	 +hYHNvNTPyTyiDlP0mPiItq4zqh1PxuPBhV7NgGI/cw9WQ85zx15xp0QdzBLBqe07c
	 +oq/wqQ0xbhT8X8vlEmDLT9A/wwShj78VXuJDtb7dRfQ0IU4uCaCsM5OAM3iajtaaF
	 367YVsG+068Y6LkV4ZURA7XgB5+hvwbM/7kpGcicP5v154ULwybCBhOm45ZO6yD9u2
	 a+oBsXLVu3DLJISrY2jr/3dtFdmWaj2XnjHmmVJNKWY3fHqqpuW6UEhvXxzCROpO5W
	 9f8VckQvtbOQQ==
Date: Sat, 26 Dec 2026 11:36:08 +0000
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
From: Yun Wang <arsenova@a7snv.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: [PATCH 6.1.y v2 1/3] Bluetooth: hci_qca: Do not write to the serial port after it is closed
Message-ID: <20261226113552.1325999-2-arsenova@a7snv.com>
In-Reply-To: <20261226113552.1325999-1-arsenova@a7snv.com>
References: <20261224174346.3616894-1-arsenova@a7snv.com> <2026-12-25-1-daily-reply-r2-0001@kernel.org> <20261226113552.1325999-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: d335ce6b5fa2eb064721e1497fa05e1bfee57c9b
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
Assisted-by: Claude:claude-opus-5-6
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


