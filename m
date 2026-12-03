Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275999;
	b=PCUi30FZOOl6ow1NiWubRP36EgCjFOKvCpx5UO2cf1+sUBNOytRQXpcdzO3KFoc7cLqo
	 XV8wE675ZTZDSlXFdlm47gYo+fVrUaQDYhTjW8XlccmkeX3qvLWAnCT6CJ3aVXd6zHFFY
	 jPq7JAi8Yh7RQ9IRYFkNCXifGmHN0vJNdhp8qKP3+6i+reOYnO59NFido7hsV/nelQs21
	 5TKuWyFVL8J0EN8ViHxuYVgYmQBY4Hp1VrEio2dJRJgpkonQ4CIIJ+2M8eSQFgkSXWRFl
	 1KG7TWajF00qWmdXZT08sM1RAqDWduVGJueIsV+0IqFKrWw8XfTZLRGpsBDDlKpBfDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pFcyskzrwzAD2Sn9LqUTCzZ4cDg8afGKLxPky0fxFbM=;
	b=WsDxbQNEuSwifk8Orwd7Ptkq/rhn9nNdyyUDZY9rMUZ5neoIzcL3MWdoPyqdckujmd2d
	 NSwT0PvMOHu1hOnlFEvCLbzCfFopDbwVqAF7U075x4Tl7KlMpwhYHtq/6gAwrcNfeMIIP
	 yDQ+eKBpgQOhcQIutcSPtXhSM4Ho1xpymFlQPTC2fGjkWPlwppt7o5+1GSf2/OQe3ewU2
	 f3prBetNWrTYx8tE5wUMLvEMqZcYmvcKYjEzS1vecYpSAIBojDaI383PpE07VhvMEKHas
	 5jWI1larJGWMVdBLwHFJHYHerIlqnH4LnbMXNB6x3jx4mFEKJ67i+drJFdFta/WHXQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=insCfDZ7;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31607606A322
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 05:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31607606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=insCfDZ7
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a2af4c8d00so4756912c88.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 21:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796275998; x=1796880798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pFcyskzrwzAD2Sn9LqUTCzZ4cDg8afGKLxPky0fxFbM=;
        b=insCfDZ76POfmb8zETwQxBrkd1nB2tVDy0HQD48bFmOVkRRZ532bcR2wEEohhGc8Aq
         CND8L1OuKC8WC0YdDaxfXHLwv7QBxadluWhRDXzflHhati3YSRY5tVnQ6DlyXArM6OeF
         E6WUXoTOLAD7cAkqs5XF99JOUQWvCLzFemzAxuqGn4iNeIb1VTzw1pUa8siYeEklvO00
         SPNqwAd1MGsgQJynqquqztLu9Fuyk1Gk3cIx08r+ARP62KJLmpsoj39HjeVi573P4xh2
         fgjOzQSVJYCrqMFwdeByjKVyWiD67HY3BScxamP5TJo7mIbuDSMPL1oQV9k9KCUIMWSX
         9uPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796275998; x=1796880798;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pFcyskzrwzAD2Sn9LqUTCzZ4cDg8afGKLxPky0fxFbM=;
        b=Izuy/ovC9o1Myp0IqYvdlZEhth2dNeUab/67+I9SfAxCdXx08TyrpJVtdrurLTe98Y
         00miAvycVgojhsFI1OcWK/0FfKAWOrVoAyiSwJJVTPVDEfJ9UuUiz2E9zCXo0H9mTVmH
         srk1IWADuB4l2syWOdLkcUnltaA8IBGw2GdBG4WcwzQpGlwm0uO9VPc6Sc4YATwrjgDK
         ZjLT7zsOk8rq86MxxkdFrFuXkhchwAm80gzdEeT+1eTsPCBhEmeU8h20Q1jSEhT6tkXz
         C3wE4xTPiUV/zREE+3D4f+y3hfUhKslrngtBpHNQOoe1meBEKEGXEc6wDXl9n6KZVKL2
         Z+sA==
X-Gm-Message-State: APuU4Z8yTn4rOI/xTphh3FjYyj3Ca2blRhS68fPMLIJwVh02CB5o2U3m
	Vy+U03mD2AVphQ9qkEbJphVKjctOGTfNgGNNISvvCY97+vvjSvHKGfvR
X-Gm-Gg: AZFdTZfQhnMpvMoU40GZq5306JvWQUwRZhw3pESnDbzhXmODvwu9Wxf9/V4CtnlMxPd
	zqTugOgoLbbFxLKAx0VG+PS9L21ai49B40fRWuC7fRqz9W7+gtlUjCi/8Et//WGNCjA3RvEqF4B
	vZU6rIdkR0if/kFlD6RDm7jG8zQxGEFMmYn5vMgj/sGZkHpra78CNLuYG3Ol8mXNnKOKEQS/5K7
	sF53aUv7atSRF2lIS0xLCRHGyHrkc6Mv/AZkCtb6vc8MTzDBA9PUgk31yHOzzjI78u1n84teTFU
	EJ5JTuAT3jKraieY05CJhBCJ7wGb8RvAdWy3uhh9xDpzwwF/7vvRdCoeHnhvW9rZX1xt1oj7wJS
	UAzOXzHj21mf7+hdWl7DRNmaUCsI5Ef6WmCjfiPeUrnIxra9Far/YdK2pGdP6Sf1ardIj349ut0
	8JGXHlDtJafY7MEB3pAjGY/qTnDq0rJ3pMjbi2vMqTf99up0eaDVacJKei48ZKxeWmCvCB0btaP
	gkvafXppSRb+2RmfkwfPfRm+VMhEWJ9NgTjaTQrvHwu38JlluSMh/za4ZOlJbjs8kTE2adFLhq8
	nCDHJFv1azMLZByOr8SPI9fnAoSfhWI=
X-Received: by 2002:a05:7022:ea54:b0:193:9aa3:474c with SMTP id a92af1059eb24-1b56d7cf637mr33588410c88.21.1796275998121;
        Wed, 02 Dec 2026 21:33:18 -0800 (PST)
Received: from penguine ([157.15.89.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38747a7067asm572502eec.12.2026.12.02.21.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:33:17 -0800 (PST)
From: Swapnil Shinde <shindeswapnil028@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Swapnil Shinde <shindeswapnil028@gmail.com>
Subject: [PATCH bluetooth-next v3] Bluetooth: btusb: Fix RTL8723DE warm reboot
Date: Thu,  3 Dec 2026 11:03:10 +0530
Message-ID: <20261203053310.7542-1-shindeswapnil028@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Realtek RTL8723DE combo adapters (0bda:b009 / 10ec:d723), enabling
USB runtime autosuspend puts the USB Bluetooth interface into L2/D2
suspend while the PCIe Wi-Fi MAC remains active, wedging the shared
power rail across a warm reboot when Bluetooth is toggled off mid-session.
Additionally, btusb_driver omits a .shutdown callback, leaving Realtek
firmware active across kernel_restart() when Bluetooth remains active.

Disable USB autosuspend per-device for 0x0bda:0xb009 during probe (and
re-enable it on disconnect), set HCI_QUIRK_NON_PERSISTENT_SETUP so
turning Bluetooth off and back on mid-session reloads firmware cleanly,
and add a .shutdown callback to clear remote wakeup, reset active
controllers, and stop USB URBs cleanly on reboot.

Signed-off-by: Swapnil Shinde <shindeswapnil028@gmail.com>
---
Changes in v3:
- Shorten commit title to satisfy the 80-character gitlint limit.

Changes in v2:
- Use per-device usb_disable_autosuspend() in btusb_probe() paired with
  usb_enable_autosuspend() in btusb_disconnect() instead of mutating
  module-global enable_autosuspend.
- Set HCI_QUIRK_NON_PERSISTENT_SETUP for 0x0bda:0xb009 so firmware is
  reloaded cleanly across userspace Bluetooth off -> on toggles.
- Guard hdev->shutdown() with if (!err) after usb_autopm_get_interface()
  in btusb_shutdown().
- Confirmed across cold boots, consecutive warm reboots, and runtime
  radio toggles on RTL8723DE with stock rtw88 (no rtw88 changes needed).

Full dmesg logs and reboot state test matrix:
https://github.com/sudo-WearTherinG/linux-rtl8723de-driver-patch

 drivers/bluetooth/btusb_main.c | 44 ++++++++++++++++++++++++++++++++--
 1 file changed, 42 insertions(+), 2 deletions(-)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 7d510c3..6be87d2 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -1018,6 +1018,7 @@ struct btqca_data {
 #define BTUSB_HW_SSR_ACTIVE	17
 #define BTUSB_WAKEUP_BROKEN	18
 #define BTUSB_RESET		19
+#define BTUSB_NEEDS_SHUTDOWN_RESET	20
 
 #define BTUSB_PROTO_LEGACY	0x00
 #define BTUSB_PROTO_H4		0x01
@@ -2157,6 +2158,7 @@ static int btusb_open(struct hci_dev *hdev)
 	}
 
 	data->intf->needs_remote_wakeup = 1;
+	set_bit(BTUSB_NEEDS_SHUTDOWN_RESET, &data->flags);
 
 	if (data->proto == BTUSB_PROTO_LEGACY) {
 		if (test_and_set_bit(BTUSB_INTR_RUNNING, &data->flags))
@@ -4735,8 +4737,14 @@ static int btusb_probe(struct usb_interface *intf,
 		hdev->reset = btusb_rtl_reset;
 		hdev->hw_error = btusb_rtl_hw_error;
 
-		/* Realtek devices need to set remote wakeup on auto-suspend */
-		set_bit(BTUSB_WAKEUP_AUTOSUSPEND, &data->flags);
+		if (le16_to_cpu(data->udev->descriptor.idVendor) == 0x0bda &&
+		    le16_to_cpu(data->udev->descriptor.idProduct) == 0xb009) {
+			usb_disable_autosuspend(data->udev);
+			hci_set_quirk(hdev, HCI_QUIRK_NON_PERSISTENT_SETUP);
+		} else {
+			/* Realtek devices need to set remote wakeup on auto-suspend */
+			set_bit(BTUSB_WAKEUP_AUTOSUSPEND, &data->flags);
+		}
 		set_bit(BTUSB_USE_ALT3_FOR_WBS, &data->flags);
 	}
 
@@ -4879,6 +4887,10 @@ static void btusb_disconnect(struct usb_interface *intf)
 	if (!data)
 		return;
 
+	if (le16_to_cpu(data->udev->descriptor.idVendor) == 0x0bda &&
+	    le16_to_cpu(data->udev->descriptor.idProduct) == 0xb009)
+		usb_enable_autosuspend(data->udev);
+
 	debugfs_remove(data->force_poll_sync_dentry);
 	data->force_poll_sync_dentry = NULL;
 
@@ -5105,10 +5117,38 @@ static void btusb_coredump(struct device *dev)
 }
 #endif
 
+static void btusb_shutdown(struct usb_interface *intf)
+{
+	struct btusb_data *data = usb_get_intfdata(intf);
+	struct hci_dev *hdev;
+	int err = -1;
+
+	if (!data || intf != data->intf)
+		return;
+
+	hdev = data->hdev;
+	data->intf->needs_remote_wakeup = 0;
+	data->udev->do_remote_wakeup = 0;
+
+	if (test_and_clear_bit(BTUSB_NEEDS_SHUTDOWN_RESET, &data->flags) &&
+	    hdev->shutdown) {
+		err = usb_autopm_get_interface(data->intf);
+		if (!err)
+			hdev->shutdown(hdev);
+	}
+
+	btusb_stop_traffic(data);
+	usb_kill_anchored_urbs(&data->tx_anchor);
+
+	if (!err)
+		usb_autopm_put_interface(data->intf);
+}
+
 static struct usb_driver btusb_driver = {
 	.name		= "btusb",
 	.probe		= btusb_probe,
 	.disconnect	= btusb_disconnect,
+	.shutdown	= btusb_shutdown,
 	.suspend	= pm_ptr(btusb_suspend),
 	.resume		= pm_ptr(btusb_resume),
 	.id_table	= btusb_table,
-- 
2.56.0

