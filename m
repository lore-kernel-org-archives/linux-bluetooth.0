Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796197389;
	b=amwaOYywMaYmLZDK/Yz/kGZfqgy6pIoGfhVt123prGR3LvnI4MZU7Z6jhNlZ60wpgMxE
	 T4sK8osMgrlDylqrxpgunZa9GpVuI6R3D50FXmLtmcQIj/XUJikA8wsAj6/yquthU45bC
	 j9J5sZyo+Jl2/7NmGQVLsEcW1L3XMCVxW0t8oR+dGjtyqQZNf0sGeCilI962fa2RiRQga
	 5zz5Xz4P0NdilKZUktBUFT29hCcDKV7rk5RQMH8lRNY3rJsUNfX3/7PcOKtVwyRXCj1E+
	 HPnX0XkfWtT+8pozYgvIqYu0HMp4128DDIzG1MNGUkTT86sLRkGeo+4OduHTWtGK5rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TEIKZv6g28dSnp8Fg40HDc6dJtoJufgPFL29utLDhjQ=;
	b=15/01CEH9l/Nrpa/bv46CbqrhVQsSNBA4KfwiWD9FU95B/XDz5uW5EzzrmpqUDgtvTE5
	 G6dLdiY8izWdOrprRPkHP6QR8kYYZStI7G/G9dkU8oQDeAeJot7YjZusbvTBEJaEKOxi0
	 kMzJzhubSDCpk/fYntTQvB6imZ3j64bQflpXRkduXWnfUzX6CCspdqjIf2isYTx5i/l4G
	 JBrTf8Uh6zTjRKdZLcsxRzKP0YK8Ud8TvbHgGf5fp59tw8Wmuhhg5dG4N7U6v5kVJQZys
	 XbhVd0io3Zo9XBY4RteUM5UIx5PJfJLASQgxPY4QQREn/g9aEqvXpXQKMHPOUxniTzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEaRitva;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FEE606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 07:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7FEE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEaRitva
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1aefd1bf74aso8123609c88.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 23:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796197388; x=1796802188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TEIKZv6g28dSnp8Fg40HDc6dJtoJufgPFL29utLDhjQ=;
        b=lEaRitva6HeXzLAXiJska0jzNuDj+vl4J4Dr+JBYI31REe+XEt0iE7yrjA9e7w5IEs
         PRoyysi1VyZRj+/czq8tInNKFwybyCDxifX+/bro/eGZmT6HBA8RkZoG+f2Ind8uKjB2
         LJrWKgCTwx4raYYz/15CXQMeXyCVbNJPfk1n/e6NfR+e2R+gEjRjHGha0rclrXRtIPEn
         POIwNf9MjPZV+Jdf9KocWUsXOfO7stSPqjlI0wSVxIH9McdEAdypJNzjNHCGXslrtD/5
         j/3NmUEwnUubhDsMDGv2UgzVQZ2qC3VX400Vg0MXHxX4ErLq2x1pBw9cYnITndgYI8q7
         rtGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796197388; x=1796802188;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TEIKZv6g28dSnp8Fg40HDc6dJtoJufgPFL29utLDhjQ=;
        b=YH6MW+J0C1FT6QYiN756qjrzc2aRhAb6wah7YeCRiKYCAtC7lIdrawNsenTMUIe1AS
         HcDLPmwvsAcrTLCduu82/fsDrgtLjpI8q3KhWAdgTzQqZRvmDTAXmffZuHGPEyQDldIx
         Mn3VED5aNV4R080aEJ5j83E6a4JzQUVv5dvxrduVnijdqlW6h6onlm4KIjbeEDNsWyon
         BqYgXPGe3YQbLebAts6wXGAgizaSphdZQ9GGLbSX/O6kjlVpU1QVQi0o8NYcgxlUSfcY
         YkAeE68wihzZF0lntJ415l7GoEJgejvIUTA6flpXTxPkx/AUqQ6ksckIKqeamHqwlQ1c
         85WQ==
X-Gm-Message-State: APuU4Z9xtYZ+yKeLy9XLPSdId/BXxoCS7cqOXEUz7Pvulw4zEcdV2vOK
	8e2GiFutSqjAGeRUvYcPluWdIM/yH/vmrkuTeGV+nHpAzf9GSbkaCpPm
X-Gm-Gg: AZFdTZecmkg12EVWML6vnK/p25YRL6pgHGhccyaaQV7xRWTavIiZA+xYrGCWznRs0a7
	cb4L4GTIcsNKjZwHdK9oLoDOwYyKTlSudNA4X7MSkpQjK2ZhcBTZGRkbfmOgsuCYoYNz+/OeiEd
	95Otp9/puJptfefLLBIjhnMc6G2mUjKsGkWSG4xHvXSp1M+D+oKzDyaOr6ujBAv14V6SVGprWd2
	IOq3NvMZt5egQAmp+I/1BS7cRXyhI6o4ibpbMqlnIGkNzFiAcbcCO1GAm3x6Jl07aqpw0vsaOur
	aqnStWfGhQHwVQ+o8AwLExyxkz6nmVNn7EY9eEf6QPVwtXwaLe15/ApbH1Y3C30zeuMpv0s6LXS
	HLRkBtY0EU7tAZNFUYOOnvVAVIwT8oAteco+h5GH0LKyHSKloffjLAMYeS84s+S6E/tUzhP1MbQ
	JB0k+cts7qHFivPermUBfBSfQiIx+teHc/BCRNCr9c8bowj1liQhAn2s4s4otNu7/6SnTMYw8Ml
	6pd8XvJBhOE8q5wr9q73v8hBdcKvSfPjLYa7GhU6b0csOhcwRVSYg/GJVLiZsGQm10j//yHjozH
	+fIWeuBJVx+3fs8D8lUE8hSQfSX7NuE=
X-Received: by 2002:a05:7022:1114:b0:190:716:4822 with SMTP id a92af1059eb24-1b5568c17fdmr34258225c88.8.1796197387723;
        Tue, 01 Dec 2026 23:43:07 -0800 (PST)
Received: from penguine ([157.15.89.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm91223922c88.8.2026.12.01.23.43.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:43:07 -0800 (PST)
From: Swapnil Shinde <shindeswapnil028@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Swapnil Shinde <shindeswapnil028@gmail.com>
Subject: [PATCH bluetooth-next v2] Bluetooth: btusb: Disable autosuspend and add shutdown reset for RTL8723DE
Date: Wed,  2 Dec 2026 13:13:00 +0530
Message-ID: <20261202074300.8745-1-shindeswapnil028@gmail.com>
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

---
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

Signed-off-by: Swapnil Shinde <shindeswapnil028@gmail.com>
---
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

