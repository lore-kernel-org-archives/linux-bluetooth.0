Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798801365;
	b=is7ZBqyKfYLD67NlzlnwgnCebET6p4h51cT7rCF7Z5RgpknLE+wZDS+Wf42NnYRn2M8p
	 v1RHPlgauXgqcbIquk8B2tZTPd2vaq7/9EoGAX+JcVCrW7FEM8HiD8yT9yvv16Vcv8mhH
	 8+EdrkftaZf4GyDQQjf3qUHtBkR2Ro7M7Esn1PViFdfi5B/9qJXXqxPkOphC9j0vWXt/i
	 IWlwgyrOF8kfdly4+DghFCj/7twiSB+wBtDazH747SgAkVFQ2tljUgbYmj/xOwBOrln8Y
	 zoKJ/iboJS94RJPdanG/5YZS8ZsFcUmIz6W6e0RlaRcO2nfQX3L6tnoO2/PCOzZv/sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798801365;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oSgM10UY6HhMMqOdbx/Ap21e3gb8awot31x93ML26vU=;
	b=pBawwbjCB6Wma4MovX5UzZrFcgDhAIqajBZG5cKfLoHfiq5+Ry8B25hi7+NN7mHbcJq/
	 1nCyXF8jcFl2yS8kGneRf9qVRZ13j9Kc1OJwpiazlmXmP9YBYRos7hSoQkPGtM8v01pnR
	 ptzeaSV/LVR3daL3hrUGtMflzN20acgn334suGfkLMIGU7hv9T+smaPHwJQ3jBltZQkWe
	 fAkljSiuOE2xcnUz7IEivo3aQa7B/SdWvV7CTYsE7FDI731h0oK/j5XB6kWybWgz2tbSr
	 Fm12mpc8ad9gO0cuuB4fHgKg0h+WIpo3VOg1XXZP7qTSNYujC33RukPVdnPuB8iPR9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=rSmmitKC;
	arc=none smtp.remote-ip=109.224.244.20
Received: from mail-24420.protonmail.ch (mail-24420.protonmail.ch [109.224.244.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2B3606A683
	for <linux-bluetooth@vger.kernel.org>; Fri,  1 Jan 2027 11:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C2B3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=rSmmitKC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798801359; x=1799060559;
	bh=oSgM10UY6HhMMqOdbx/Ap21e3gb8awot31x93ML26vU=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=rSmmitKCVIjNTKUKmsQWxKupI1mQdoWasnv3ru2hXsRoCfirwamo1biEOqN2LtnPo
	 Ppqd9Gk2YYQSktn4aQW/jHh/96N9G0KnvFfr9THBtvWiUbySLErFYMxBb9BALtl2kX
	 //ro163wH11qTwhpTRoxkuPc7PGtMegTTspL3/JDBX1tu6B/FIQQM4XdimQz7p7VDa
	 Jiyn2zFhaEzPHVEtHCUQI+MYqztkBOq3PuStQoWa5B99z7EXf2JaTpYhRT50Grv2WP
	 w7YSLfnQgmkLzkCyHmY/zJsiwYX3JNIdJyd4wNCFc8oZY9DWIpuBEcWB+jJixE+0Q0
	 StSDPwlmkOYZw==
Date: Fri, 01 Jan 2027 11:02:32 +0000
To: Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>
From: Yun Wang <arsenova@a7snv.com>
Cc: linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, Sasha Levin <sashal@kernel.org>, Sebastian Reichel <sre@kernel.org>, Zhao Li <enderaoelyther@gmail.com>
Subject: [PATCH] Bluetooth: hci_nokia: Limit the wait for the UART to drain
Message-ID: <20270101110226.3329362-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 2513b5b3efb2a6fe6bdc03809eaf987476c169e5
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

nokia_dequeue() waits without a deadline until the UART has sent all
data. When the controller stops taking data, write_work never finishes.

Since commit ee43bade37c4 ("Bluetooth: hci_serdev: serialize flush with
transmit work"), close and reset wait for write_work, so they hang too.
Unbinding the driver hangs with or without that commit.

Wait for 0.5 seconds at most. If data is left after that, return NULL
without putting the controller to sleep or turning flow control off, so
that no data is lost. The controller then stays awake until the next
transmission.

After a time-out the controller is still awake in nokia_close(), so drop
the runtime PM reference there. Turn flow control off as well, otherwise
closing the port would wait for 30 seconds.

Sasha Levin found this by reading the code. I reproduced it in QEMU with
an emulated Nokia controller that stops taking data, not on real
hardware.

On an unmodified kernel, close, reset and unbind hang in all 3 boots
each. With this change they return after at most about 1, 3.5 and 0.7
seconds, and the adapter works again after unbind and bind.

If the controller only turns CTS off for 5 seconds, no data is lost. For
this test I added a switch to the 8250 driver, which is not part of this
patch.

Fixes: 7bb318680e86 ("Bluetooth: add nokia driver")
Fixes: ee43bade37c4 ("Bluetooth: hci_serdev: serialize flush with transmit =
work")
Reported-by: Sasha Levin <sashal@kernel.org>
Closes: https://lore.kernel.org/all/2026-12-26-1-daily-reply-0001@kernel.or=
g/
Cc: stable@vger.kernel.org
Signed-off-by: Yun Wang <arsenova@a7snv.com>
---

Notes:
    Sasha is holding ee43bade37c4 back from 6.12.y until this is fixed:
    https://lore.kernel.org/all/2026-12-30-1-daily-reply-0001@kernel.org/

 drivers/bluetooth/hci_nokia.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/bluetooth/hci_nokia.c b/drivers/bluetooth/hci_nokia.c
index 2866d4b54a53..405ed04140d5 100644
--- a/drivers/bluetooth/hci_nokia.c
+++ b/drivers/bluetooth/hci_nokia.c
@@ -116,6 +116,9 @@ struct hci_nokia_neg_evt {
 #define SETUP_BAUD_RATE=09=09921600
 #define INIT_BAUD_RATE=09=09120000
=20
+/* At MAX_BAUD_RATE a full tty buffer (4 KiB) is sent in about 11 ms */
+#define NOKIA_TX_TIMEOUT=09msecs_to_jiffies(500)
+
 struct nokia_bt_dev {
 =09struct hci_uart hu;
 =09struct serdev_device *serdev;
@@ -516,7 +519,14 @@ static int nokia_close(struct hci_uart *hu)
 =09gpiod_set_value(btdev->reset, 1);
 =09gpiod_set_value(btdev->wakeup_bt, 0);
=20
-=09pm_runtime_disable(&btdev->serdev->dev);
+=09if (btdev->tx_enabled) {
+=09=09btdev->tx_enabled =3D false;
+=09=09pm_runtime_put_noidle(dev);
+=09}
+=09pm_runtime_disable(dev);
+
+=09/* With flow control on, closing the port waits up to 30 seconds */
+=09nokia_flow_control(btdev->serdev, false);
=20
 =09return 0;
 }
@@ -669,7 +679,15 @@ static struct sk_buff *nokia_dequeue(struct hci_uart *=
hu)
 =09=09pm_runtime_get_sync(dev);
 =09=09gpiod_set_value_cansleep(btdev->wakeup_bt, 1);
 =09} else {
-=09=09serdev_device_wait_until_sent(btdev->serdev, 0);
+=09=09unsigned long timeout =3D jiffies + NOKIA_TX_TIMEOUT;
+
+=09=09/* Close, reset and unbind wait for this work, so set a limit */
+=09=09serdev_device_wait_until_sent(btdev->serdev, NOKIA_TX_TIMEOUT);
+
+=09=09/* Data may be left: turning flow control off would lose it */
+=09=09if (time_after_eq(jiffies, timeout))
+=09=09=09return NULL;
+
 =09=09gpiod_set_value_cansleep(btdev->wakeup_bt, 0);
 =09=09pm_runtime_put(dev);
 =09}

base-commit: 480c38b8e2c8cd8ea46fd741cab0ec0ab3df684d
--=20
2.98.0


