Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980428;
	b=fJecAeG5ihlPk3c4Tp0cyFSN9hSttM3TQhEpB1Io7zQfr2c7P95OVvnvZmzqDE2Hte+U
	 HFJ3yfUthor0RFBuN7Uiv1qsedI2spVJ2exxeCNHIBX20BDHjzgaA08Mh0PchVjEr75Ib
	 1r3Oflm99TlSAJr8stjF9aR5KE3Td9Smle3qLBWi23j+v5Fz0bgqrCGe6ACoNJ4LCeseh
	 b+KChc/9GAmKQBUKOfmeAyqts2oEA38ps2gdKZ5WMzjZUdxsxjg6pi7xwa2/Gq9Z8598x
	 RLSwWZvt+c/C1TzRAp/gi5sAu3FzQDVJKhe3mM03fXXcsqL/eJU6OB2Y4jxVoDE2vVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Pn00ImoWrCe2Z/Wb8b6xdsothAoFjwRDJ1AsClwxLvs=;
	b=XgdnEU3Y8GJ+Bn7ajDkC69YrkN+vhMAyciIoBlYFg24EBbj5hvmtqPpZLtpSHw4isYii
	 EoD0/gAH8FmnN8IUCSLHAjVpb7xbpG1QDlO27J88ruNiZEusjP110di8eqPau/Mt/tI9h
	 u1n3nXxIRO3NgQSbfq9CSuXhSUZ+rUl5O6k/l278l8LIB6rc+9YybqUkSshMaGC+EN6Ip
	 TGnfbJY2MYiE3MyCU1lZhegsTkDAsoFdhqIsABRk7k7+D1eIibsu61z+MSNi0mmZoIBa2
	 mW1vKJ3Ci0AWxJjeEz2PrL7HAjyVsc3lCVCrgA+bkOmvGtO1/fZxDV9PiBtDlajLVBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFaET65S;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57150606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 09:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57150606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFaET65S
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386bd881d39so1272709eec.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 01:13:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980427; x=1797585227; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pn00ImoWrCe2Z/Wb8b6xdsothAoFjwRDJ1AsClwxLvs=;
        b=nFaET65SmXGWgNBCH9JOrXuRO+guUWxEILjMoeGqLGW+raj+CK09GHpEL6efS5KQC0
         3RkpZLIk9tffNdmrLGUrhhCOPN4aqxCJ5IuTrzk3qzp8Qd1caS5blUACQl3sjNoMiFZX
         tuvR1Sl5BqgH5cCPkgVuMB+T59kub1Wg9QOdbQx1YtksN0mTChul1TPDIu3Ydh+nF5wf
         6UCsSU8xN64MP+dsvYfMHoQjVG3KwVRDGQjBXv7IO1Hv6FBuCzoyqWzyTIbYmTEMQYNp
         RGsFnZsfGUAe87Fd/zyjmJxnyvtwltbZr1Uz1fOCwqNmNXvpC1weaRPBxdXyRnPBDiYj
         mgFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980427; x=1797585227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pn00ImoWrCe2Z/Wb8b6xdsothAoFjwRDJ1AsClwxLvs=;
        b=zEZ57/wK1bKYUJDth9nGt/6JbRih5j9UKJjUdDnilpY9nCisil+ZU5KogzzOJ4HDYQ
         /3BMd+1RIcrounhX94AeKw7yuwHfqxDLsq+VRUfj1AoA86Nf5S/yJCBUvjmhlcg1Ii4V
         iPMuvvwZyAd1+lDcQm421CoZj7FYjSRhvQHrT6PZvLzyjyKu6UrbStZiH55phg4wN2Cz
         7TFiCqRTaxS6CyFFePinIjQ46Wk5D3OaOUzTY3OFx2UI+XAk7mSTOQKSEatGMhgpHf7m
         kZxSVBD1QmeUBPGz8By0LB46wwtMvVt7fmLLQ+JWlB4Z5qVG9jYV7Bm2sb2wFMmskico
         sXDw==
X-Gm-Message-State: APuU4Z+PlqXPkddC8yLKKK5ZGcCv+i6b9RQCtQlOXQ2BMpDaM093uB4E
	imX3/jUtzxRu+m4bHpCdpj0sJspgCnW8GkeDaFHemUM1LnvNuWn5ppdz
X-Gm-Gg: AZFdTZetnTjm8BU53/GlAIw/MVwhwhXz6/tQpsrVRH974UiGbFfKKxxNHypmVvCGTTY
	/dY5Wfjeq5UDeZSOWhFauI902qaYEpCjKSUTmMUmakCL5WMc/hGHrxlHR/BrmEB7+zlopQMJoK4
	qXjL0xvm8NcoSWFoA6P5qUV2F/+O9vn/sZEOpfTYVrMrtbuiUz4aIEmJp7Nxa+ap1gu0Zb58kQB
	KO3vhKcZGpdBthHXBPMtKe5YKWkbLZZkU5Lto6ChlcVSHjW8Uel7ypGP5HnWuzJ4wkj5s9Rvb52
	pCqZ0IJ/pEsYqbxPa+S4preKti9cZITVsMjLdwhPKC/jM351InX88zm9qEI2jk18tlV1VldqJv1
	MgPKDu1wH5tqJMTF/JJAnGWDK5Qzy1sKrveYttpsVzT72o8iJrQoaq7i0LNZprE9cDfQDRmsuyI
	oSAln0qgFy3Tvkhv4PlS3YFM+NRSG9Eou5pvov6LZyZNHwNDxgvl1eKx20k6v/Rzhzoqg4qfYj2
	DuO6d/qh1HqFI4dTRJkHcJBiG/xud/w/nIwDjv5akUIoneqMEzoNtckvCkrz0bUlpUiH0W3TxiM
	wXTY3Zhe1Y47BP0BefPxIOkTb2qxfZFRp/PugXpGYXdQnKHm0ux+SzRM+tqaPAGc3bxr
X-Received: by 2002:a05:7300:510:b0:385:c28b:a4d5 with SMTP id 5a478bee46e88-389e35db517mr2241003eec.17.1796980427280;
        Fri, 11 Dec 2026 01:13:47 -0800 (PST)
Received: from penguine-hp-laptop15 ([157.15.88.34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460526sm6311264eec.2.2026.12.11.01.13.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:13:46 -0800 (PST)
From: Swapnil Shinde <shindeswapnil028@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Swapnil Shinde <shindeswapnil028@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bluetooth-next v4] Bluetooth: btusb: Fix RTL8723DE warm reboot
Date: Fri, 11 Dec 2026 14:43:24 +0530
Message-ID: <20261211091324.10309-1-shindeswapnil028@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203053310.7542-1-shindeswapnil028@gmail.com>
References: <20261203053310.7542-1-shindeswapnil028@gmail.com>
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
https://github.com/sudo-WearTherinG/linux-rtl8723de-driver-patch

diff --git i/drivers/bluetooth/btusb_main.c w/drivers/bluetooth/btusb_main.c
index 67b7271..4d4d668 100644
--- i/drivers/bluetooth/btusb_main.c
+++ w/drivers/bluetooth/btusb_main.c
@@ -997,6 +997,7 @@ struct btqca_data {
 #define BTUSB_HW_SSR_ACTIVE	17
 #define BTUSB_WAKEUP_BROKEN	18
 #define BTUSB_RESET		19
+#define BTUSB_NEEDS_SHUTDOWN_RESET	20
 
 struct btusb_data {
 	struct hci_dev       *hdev;
@@ -2057,6 +2058,7 @@ static int btusb_open(struct hci_dev *hdev)
 	}
 
 	data->intf->needs_remote_wakeup = 1;
+	set_bit(BTUSB_NEEDS_SHUTDOWN_RESET, &data->flags);
 
 	if (test_and_set_bit(BTUSB_INTR_RUNNING, &data->flags))
 		goto done;
@@ -4457,8 +4459,14 @@ static int btusb_probe(struct usb_interface *intf,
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
 
@@ -4546,7 +4554,9 @@ static int btusb_probe(struct usb_interface *intf,
 			data->diag = NULL;
 	}
 
-	if (enable_autosuspend)
+	if (enable_autosuspend &&
+	    !(le16_to_cpu(data->udev->descriptor.idVendor) == 0x0bda &&
+	      le16_to_cpu(data->udev->descriptor.idProduct) == 0xb009))
 		usb_enable_autosuspend(data->udev);
 
 	data->poll_sync = enable_poll_sync;
@@ -4824,10 +4834,41 @@ static void btusb_coredump(struct device *dev)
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
