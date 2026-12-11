Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014230;
	b=1RVS9azs6L2yVETjQRmR1+R5clsRi5mjw5k2rZir2j02/h/gCIR/7cFM7CeujfPp8KCr
	 p1wj+Ry4iw1+xuu/nsRfhXhbt3hYHSREUhpw8gO5AS8rTohGTDSVNzWXajfzm9w41XpRp
	 3gQ1rEgbYQ8+hlAwrTigb1UoycAiz0VDFbyx23PeNNdiQcqHPjNeecneQdt7c3YOTVXPo
	 UUJz9TFPQXCrzxHKou52G0GBACY9aUXQvSe70NHvnD07zWDD4T/2Qn/1X2wzLXUyRVzTy
	 i/oxn5xs+VCJiBpgN+omFaZ+txTprMiQN8a3gyNiKymP7ahqMYLdGa8YTsYtrzgl0IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F/CcHd9vOp+kq60H3/0B0Aan5XkbchXfDufxwPuUJSs=;
	b=eWGGRkzWTRQjwrKbV+0r+BlTJzf5K2F2JqyHlI1ShYr6yEmWTuAYbQkOxrXNrDpqiMSK
	 sRe0cNMIVHX8O4o6OQVLODtz6l9v290ps6P7Qf9F9TsQ/ekc+KIHk1meeGn2G62Ck1TLm
	 f9VtGE0JCu+sIuu+wNpXKpt4vEls7WYLO5Bqxr4N2r1swovrWA229rtRnWBoEX49YxULQ
	 Ifc5jXdT3NA7WQ4AIem+sDuur9cZ/oKzZr4U+EWyvK1yarrHLF17xogfS7FMLtUFQnhDc
	 V8xPJd/wzDApTvLP9Q0fTV1NAmN2N7ZGwCYUaDgWOfH0p524h162v8lewqTTltZwgcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMHqtuL+;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C99606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 18:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83C99606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMHqtuL+
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f1a4443407so5618875ad.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 10:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014229; x=1797619029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/CcHd9vOp+kq60H3/0B0Aan5XkbchXfDufxwPuUJSs=;
        b=dMHqtuL+nt0MWwZelkm6W5fQiJ7SqpleFIj9x+511QkQggftbxMQld4Sp0G4nPWtZV
         USP7VBzlTT00cOkSnSVmPWiFMaKJuNN7SIzcHzbp5GpSXh9UGCZ+SIj4ufgPpUXCaGgx
         6zO4Rvw97fxo2rTmdW4HHuDEH8TUKhWgMqr3a1ZKAfCVNZewsc/jbxu/FROfOSREcOGR
         ORt18VaEx8kgSsV+2Y1VjF+JsdZdxwbyjyJtSUPr2C0yaEQ+4UE24Gmb8pnJzPccx9iD
         dESPqoYHhasoFmXJpDCLSUqX6k6W2/7VtgEwicL0Ty0/qiKu9H2CWBNpALL6f4g4ect8
         PTpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014229; x=1797619029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F/CcHd9vOp+kq60H3/0B0Aan5XkbchXfDufxwPuUJSs=;
        b=WD0X+pUWnuD5ArvD05BCO2IB1KeNHWJIW+2ts1TvUe1h5jetlSEKwLUcZXS7g4bdTV
         TFq6utJzGrekK09BdzXgqOhJAyud5qhiX4Wsb3IIWXJ4nN/6ES5aSWZhRKVDvfDw7pX4
         JMckjuNCaEKSmRdtSa0qW3REx0ygq7vCLlUNDJq3pzyOeHDruJ75Mv0FsDfGKOQQNSky
         CxiySF69NS1CuL104Esoe3cf5fWNnZg7x3hwIEwBLtAVlwk5JEsG9Y57B+ygaPU8uO/p
         aWlH7Gm1GugmdAqc4Ts2wSYOEccqmLV4tZFNgGB4YB9zWWfkmi5Axw9o9YIywEBDU3A/
         3diA==
X-Gm-Message-State: AB4q+uFlGLfgrxelcr8rh20e98i9/ANdOMacLx5QGYaRHqoxl2tkVlN2
	EvXcno30ex9Dn0pGuv76elDeQ0XYxO/mgStnRPNkz+5JvjaFaZAiluuv
X-Gm-Gg: AZFdTZd6tzTKQJyAauSvlIqh4BdiikluItBlfvs6wyq2wbCRl52KS/gKlVU71pIFeXq
	QlMZXi7cf0wOcEzOd/9PXVN0fXmUyEKRfSs4mMmQlMj1MCMy7bWmzq2gxHiFvhyn0xN9TcISOJ5
	LCkzxqxKqv9AyIU65jN6WWJORmD1Ermcics3qUftIHklD6OaU9FMILoKX8usTSqxuEBjPfFD/Ts
	c+dorEybeHAsFhd+THyk3ZjsjJcu37XhjtadrTn+0XC+zp6TS4rN2Rf5lmo1p7e92ekCuA7NYJ7
	qeo6p07UJ/JSzNOP0ga24R7iTTAR6yCle9BJZ0DcGX4s/HDKMBSlRuvXcQdP8tLnWq811gecyaL
	QswUCGUfogG1KB/Wsyn5eyVfWDiYqBqTdWELpvOZxMg0RU4wwZI1assFA7dpaK5HeHLBLteBXye
	sO4+D45xq07wcBA1dPv8GsFmQDTKFVTzkevgLTCt+77+e3vwnXgVsVB1RXGCoPtcA82w02i2qKa
	Yj+gUAfL1vDIm/l7ANBaH/SxI1SsbqddxUSOfGEUO1Raq6ROsd/jyVIvcUkdde+RUx3QkVw+ZwE
	gaFyOXCX7tOXFrvI3n0CG49AOXCU0DxQWwogpUnIux9LcqA=
X-Received: by 2002:a17:903:190:b0:2f0:30ad:b9e4 with SMTP id d9443c01a7336-2f47bb09c77mr41603735ad.53.1797014228705;
        Fri, 11 Dec 2026 10:37:08 -0800 (PST)
Received: from penguine-hp-laptop15 ([157.15.88.34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm23910895ad.49.2026.12.11.10.37.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:37:08 -0800 (PST)
From: Swapnil Shinde <shindeswapnil028@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Swapnil Shinde <shindeswapnil028@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bluetooth-next v5] Bluetooth: btusb: Fix RTL8723DE warm reboot
Date: Sat, 12 Dec 2026 00:06:46 +0530
Message-ID: <20261211183646.15826-1-shindeswapnil028@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211091324.10309-1-shindeswapnil028@gmail.com>
References: <20261211091324.10309-1-shindeswapnil028@gmail.com>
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
firmware active across kernel_restart().

Disable USB autosuspend per-device for 0x0bda:0xb009 during probe (and
skip the generic enable_autosuspend call at the end of probe), set
HCI_QUIRK_NON_PERSISTENT_SETUP so turning Bluetooth off and back on
mid-session reloads firmware cleanly, and add a .shutdown callback for
0x0bda:0xb009 to clear remote wakeup, reset the controller, and stop
USB URBs cleanly on reboot.

Cc: stable@vger.kernel.org
Signed-off-by: Swapnil Shinde <shindeswapnil028@gmail.com>
---
Changes in v5:
- Rebase onto current bluetooth-next master.

Changes in v4:
- Scope btusb_shutdown() to 0x0bda:0xb009 so Intel, MediaTek, QCA, and
  Broadcom controllers are unaffected; leave untested 2ff8:b011 unchanged.
- Skip usb_enable_autosuspend() at the end of btusb_probe() for
  0x0bda:0xb009 so probe does not undo usb_disable_autosuspend().
- Drop usb_enable_autosuspend() from btusb_disconnect() so unbinding
  does not switch the device into runtime "auto" mode.
- Drop udev->do_remote_wakeup = 0 from btusb_shutdown() to avoid
  unlocked bitfield writes and USB-core wakeup bookkeeping drift.
- Keep calling hdev->shutdown() via BTUSB_NEEDS_SHUTDOWN_RESET even after
  userspace closes hci0: gating on HCI_UP or omitting the late reset
  reproduced the -71 / -EBUSY warm-reboot failure on 0x0bda:0xb009.
- Verified system suspend/resume (S3/s2idle) alongside cold boots and
  consecutive warm reboots on 7.3.6.
- Add Cc: stable@vger.kernel.org.

Changes in v3:
- Shorten commit title to satisfy the 80-character gitlint limit.

Changes in v2:
- Use per-device usb_disable_autosuspend() in btusb_probe() instead of
  mutating module-global enable_autosuspend.
- Set HCI_QUIRK_NON_PERSISTENT_SETUP for 0x0bda:0xb009 so firmware is
  reloaded cleanly across userspace Bluetooth off -> on toggles.
- Guard hdev->shutdown() with if (!err) after usb_autopm_get_interface()
  in btusb_shutdown().
- Confirmed across cold boots, consecutive warm reboots, and runtime
  radio toggles on RTL8723DE with stock rtw88 (no rtw88 changes needed).

Full dmesg logs and reboot state test matrix:
https://github.com

diff --git i/drivers/bluetooth/btusb_main.c w/drivers/bluetooth/btusb_main.c
index c18844e..8275e59 100644
--- i/drivers/bluetooth/btusb_main.c
+++ w/drivers/bluetooth/btusb_main.c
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
@@ -4740,8 +4742,14 @@ static int btusb_probe(struct usb_interface *intf,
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
 
@@ -4829,7 +4837,9 @@ static int btusb_probe(struct usb_interface *intf,
 			data->diag = NULL;
 	}
 
-	if (enable_autosuspend)
+	if (enable_autosuspend &&
+	    !(le16_to_cpu(data->udev->descriptor.idVendor) == 0x0bda &&
+	      le16_to_cpu(data->udev->descriptor.idProduct) == 0xb009))
 		usb_enable_autosuspend(data->udev);
 
 	if (data->proto == BTUSB_PROTO_LEGACY)
@@ -5110,10 +5120,41 @@ static void btusb_coredump(struct device *dev)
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
+	if (le16_to_cpu(data->udev->descriptor.idVendor) != 0x0bda ||
+	    le16_to_cpu(data->udev->descriptor.idProduct) != 0xb009)
+		return;
+
+	hdev = data->hdev;
+	data->intf->needs_remote_wakeup = 0;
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
