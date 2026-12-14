Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283364;
	b=iu1qTRjyzYa6fGe8rON2CeKO647UOa0H1/k9EY346M//lFSFMJZZDqTMIH3IX97F0YLt
	 rPonaicjAnkfLs2h1yBIMBi6TuIUN6PIl/1Dkrow3tH0GQ9w1G5hAebbHZxDOrsyL0Pje
	 8OGIM2Q3C4rLI9R8Bp3UwWt3Uu7mRBSXsG78KpF6/r327jA308ubsIEoWQdgY/BD0x7Fz
	 ycBrsJymvFmbDekww1T9vBlV9WXYMTOTvURd09oDzdBikvWniWP3+foYh00QuN9qzVeTn
	 GrGEMKxfDC68tBHoclm++GRc4SPZiiAxu9kmJit3ZnuFTEUS+qzmuNogR/gZNXjGZWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EJ6zOJlUmlyfEFmd8hZM+GHZfZCdF5Ld+WbcPtRu74k=;
	b=hxG6l+yOryo8TSPJ3Sw4Ge/QPp7wwZ6B5FOT2A8kPXlBUnSiW5NS1JudPyct9u5N6loy
	 p0DUZgkKz1D+euY4Qn7IAcETNohp0eLnUKXRwfbrA5fc2/g8BsI1U7YTrTM9HpRnawKXG
	 Pvwn9dkGnxLHdgQOqRtYx55BuqJMgDjUNTbIZCgHMQ81hVhyHilcRQl10+Ozo0+apDb1q
	 U+PvM+DhA934EE0LCxg9ucdcQ+9Pkjqwj50AEeeVMQ0HIMnQXW1tKHIYMrUkw/A/yITRI
	 xcAHHALcp6xZxvCczmlCXUglkWxVDVxrfb4SJz5lSUFHYDD9ZWh8iyQtzWVAX4UuOmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gwhwAxVG;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C345B606A327
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 21:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C345B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gwhwAxVG
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-99e1408dc59so1942376241.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 13:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283363; x=1797888163; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EJ6zOJlUmlyfEFmd8hZM+GHZfZCdF5Ld+WbcPtRu74k=;
        b=gwhwAxVG3y0yiQSseb/IaEYL6QDzZnAwq8JsnDPArdqdRLwcOHvigsmNERPSIZIiyn
         1SERwoaX6rcEjb4Zu/89mOO5l5tBTROSUIPR59VpTAIhPzxgIjgl+3Y34Tu/fHnQtDhN
         IxWu2rUWCDr8hQbWreqoF/4kSohRciO/+nG787T/m74nPW99xgr8qNcLS6nN+sIYDpQt
         5j5dhk/xWHNhGmBtc+BfMx+o8YRmbdO/SN/nKhqaxBLMLfOu8znW8UPyMAoT/VY55zkp
         4X/dOtESR7FpAF3orVm03KLmGtCmdaTDEDIz2/eSQvyHqw3TsNLwxacFF+w5RF6J0CJQ
         YTwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283363; x=1797888163;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=EJ6zOJlUmlyfEFmd8hZM+GHZfZCdF5Ld+WbcPtRu74k=;
        b=axflR1bMJzOEZqMN2hJPnbN+CV681CQtg/7KEcl4ffj7HNqggdNSiUUJPUV3SfKV6g
         DeVj9kdM2yLc3pNEDQJODi4mU1+DoyzZivMrHsKkPkSKZ6bO5xfmrwde0rqtVGoAS0gZ
         fabAOrPWjfNdHXDa9wYsKTwQntZCmEM3s8aTPcoWO/cDJgzHmhrC0C/D47LfTJLG5kOS
         6sCGcWqG2eMJzZI3ontX6gw5NuMobOF0JYuzPX9/FJgFATnXjYC01XmvIQ+pcuV0vNb4
         +8iqEPG6j0AwdTPYFMVCzN17fMc9EIr9v4h8GIy5DO7Uq/XUiPgHCZSuX/Sr4F8VnvAA
         oEOQ==
X-Gm-Message-State: AB4q+uFiSc5mUB+KcQZDPWQQZ5oPW4ooraSu0tUbn4ushJpwzsSiSYzu
	zwTvAEVDGE1Fvwo8qPAxZ2o4iqkqq8whUac1LYuuUyOm0VtphUN0leUnek6jKRPl
X-Gm-Gg: AZFdTZdii4PIhe7PJy52wB1KRhi6aIZ7mkYXakladGGCjlol7mYU+8QXqXlMTAaQYfw
	38FglEdZ9AbjjDF4nYw4mE5F2mqF2JU16gpm8cET5THko59GMZ3PXM9Yp00MJi5VHAYAQByDKA3
	kN2aEBkwgXcBenoSWXApks8J5bGq2H19YbtK5RO7XeGJIS0XvfipDPFKUDfAaVgDf9R661ibi27
	rcHc18G6pyqiNnASPqYPXe4etLm9akF1KUtWhygGOMN8C3WqzkGG1lmTCGprwu4QRqFwxh+7vR2
	7H46rSdRSfTSAk932zP6+Bce+v8oMXVHW6pZn7QZ/AQKeUYLtBdH++0SPb/JgCUZuNr1iVyOa3L
	zcOQP9yC2JsKf7IUhSVmlxKSOwfQcnp3XeBwzp4sK7wtSO30SIdp4Z+CTLH6wpjjOA2m6Lh7U7Q
	IBL1ig4U6djUtRpSe0d/crUNYq49SoHffGxw/p1XEmgCssJxT+xdcvfF4D2DrqblRu9QhwFswDd
	Yh/7VxZ9Aotqlv3e2Nx0ZgB+4VkxLoMhE0iSZBNlqIFDisQ48O/XHlTv4mp+VT7eyCScLFlIsa6
	9wMj+n0376RyaV6sW71ETd2as/ElhU4ouVtuJOXZZEzxZecBWL2P7CRmIdUm/IxRFYnL3JnHPb7
	nYOypy3E7sC8ts2vt/miiHFTYzsd8XAZMDkANWaJX+rH6up7kHaovfwA=
X-Received: by 2002:a67:e705:0:b0:7ce:62a0:6a14 with SMTP id ada2fe7eead31-7dbbf2f0badmr2422137.9.1797283362632;
        Mon, 14 Dec 2026 13:22:42 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbbeb00a04sm52889137.11.2026.12.14.13.22.42
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:22:42 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v21 3/4] Bluetooth: btintel: Add TOP silent reset hooks
Date: Mon, 14 Dec 2026 16:22:30 -0500
Message-ID: <20261214212231.1399584-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214212231.1399584-1-luiz.dentz@gmail.com>
References: <20261214212231.1399584-1-luiz.dentz@gmail.com>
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

From: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>

Add an INTEL_TOP_RESET flag so that btintel_boot() returns -ECANCELED
before the Intel soft reset and the transport can run a TOP silent reset
instead. btintel_boot() clears the flag when it stops. Cache boot_addr
in struct btintel_data so the transport can replay the soft reset.

btintel_bootloader_setup_tlv() keeps the flag across its flag clearing.
Return -EALREADY unless the controller is in the bootloader so the
transport falls back to PLDR for IML, operational or unknown images.

No change until a transport sets INTEL_TOP_RESET.

Signed-off-by: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
Changes in v21:
- No changes.

v20: https://lore.kernel.org/linux-bluetooth/20261214203457.1348942-1-luiz.dentz@gmail.com/
v19: https://lore.kernel.org/linux-bluetooth/20261214194728.1197352-1-luiz.dentz@gmail.com/
v18: https://lore.kernel.org/linux-bluetooth/20261214190710.1154296-1-luiz.dentz@gmail.com/
v17: https://lore.kernel.org/linux-bluetooth/20261214181413.1116836-1-luiz.dentz@gmail.com/
v16: https://lore.kernel.org/linux-bluetooth/20261214170657.1024896-1-luiz.dentz@gmail.com/
v15: https://lore.kernel.org/linux-bluetooth/20261214160401.927726-1-luiz.dentz@gmail.com/
v14: https://lore.kernel.org/linux-bluetooth/20261214151932.893281-1-luiz.dentz@gmail.com/
v13: https://lore.kernel.org/linux-bluetooth/20261211202238.46312-1-luiz.dentz@gmail.com/
v12: https://lore.kernel.org/linux-bluetooth/20261211191533.14764-1-luiz.dentz@gmail.com/
v11: https://lore.kernel.org/linux-bluetooth/20261211153355.4081218-1-luiz.dentz@gmail.com/
v10: https://lore.kernel.org/linux-bluetooth/20261210194453.3777417-1-luiz.dentz@gmail.com/
v9: https://lore.kernel.org/linux-bluetooth/20261210163235.4149575-1-chandrashekar.devegowda@intel.com/
v8: https://lore.kernel.org/linux-bluetooth/20261207143213.3804076-1-chandrashekar.devegowda@intel.com/
v7: https://lore.kernel.org/linux-bluetooth/20261119174014.3355314-1-chandrashekar.devegowda@intel.com/
v6: https://lore.kernel.org/linux-bluetooth/20261113052538.3030771-1-chandrashekar.devegowda@intel.com/
v5: https://lore.kernel.org/linux-bluetooth/20261111193103.2992252-1-chandrashekar.devegowda@intel.com/
v4: https://lore.kernel.org/linux-bluetooth/20261027151930.386971-1-chandrashekar.devegowda@intel.com/
v3: https://lore.kernel.org/linux-bluetooth/20261027054408.318002-1-chandrashekar.devegowda@intel.com/
v2: https://lore.kernel.org/linux-bluetooth/20261023094033.212251-1-chandrashekar.devegowda@intel.com/
v1: https://lore.kernel.org/linux-bluetooth/20261014114752.174669-1-chandrashekar.devegowda@intel.com/

 drivers/bluetooth/btintel.c | 29 +++++++++++++++++++++++++++++
 drivers/bluetooth/btintel.h |  2 ++
 2 files changed, 31 insertions(+)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index ca98bd106b86..fc147773c201 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -1323,8 +1323,13 @@ static bool btintel_firmware_version(struct hci_dev *hdev,
 				     const struct firmware *fw,
 				     u32 *boot_addr)
 {
+	struct btintel_data *data = hci_get_priv(hdev);
 	const u8 *fw_ptr;
 
+	/* Invalidate the cache, a different image is about to be parsed */
+	if (hdev->bus == HCI_PCI)
+		data->boot_addr = 0;
+
 	fw_ptr = fw->data;
 
 	while (fw_ptr - fw->data < fw->size) {
@@ -1342,6 +1347,9 @@ static bool btintel_firmware_version(struct hci_dev *hdev,
 
 			*boot_addr = le32_to_cpu(params->boot_addr);
 
+			if (hdev->bus == HCI_PCI)
+				data->boot_addr = *boot_addr;
+
 			bt_dev_info(hdev, "Boot Address: 0x%x", *boot_addr);
 
 			bt_dev_info(hdev, "Firmware Version: %u-%u.%u",
@@ -2150,6 +2158,18 @@ static int btintel_boot(struct hci_dev *hdev, u32 boot_addr)
 	ktime_t calltime;
 	int err;
 
+	/* Let the transport replace the Intel soft reset for a TOP reset */
+	if (hdev->bus == HCI_PCI &&
+	    btintel_test_flag(hdev, INTEL_TOP_RESET)) {
+		bt_dev_info(hdev,
+			    "TOP silent reset, skipping Intel soft reset");
+		/* The transport tells this stop from a cancelled command by
+		 * the flag being gone
+		 */
+		btintel_clear_flag(hdev, INTEL_TOP_RESET);
+		return -ECANCELED;
+	}
+
 	calltime = ktime_get();
 
 	btintel_set_flag(hdev, INTEL_BOOTING);
@@ -3949,6 +3969,7 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 	struct intel_version_tlv new_ver;
 	struct btintel_data *data = hci_get_priv(hdev);
 	u8 hw_variant = INTEL_HW_VARIANT(ver->cnvi_bt);
+	bool top_reset = btintel_test_flag(hdev, INTEL_TOP_RESET);
 
 	bt_dev_dbg(hdev, "");
 
@@ -3965,6 +3986,14 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 	for (int i = 0; i < __INTEL_NUM_FLAGS; i++)
 		btintel_clear_flag(hdev, i);
 
+	if (top_reset)
+		btintel_set_flag(hdev, INTEL_TOP_RESET);
+
+	if (top_reset && ver->img_type != BTINTEL_IMG_BOOTLOADER) {
+		bt_dev_warn(hdev, "TOP reset needs the bootloader, doing PLDR");
+		return -EALREADY;
+	}
+
 	btintel_set_flag(hdev, INTEL_BOOTLOADER);
 
 	data->unlocker = false;
diff --git a/drivers/bluetooth/btintel.h b/drivers/bluetooth/btintel.h
index 71d91e2e3dcc..750b563d1a7c 100644
--- a/drivers/bluetooth/btintel.h
+++ b/drivers/bluetooth/btintel.h
@@ -267,6 +267,7 @@ enum {
 	INTEL_ACPI_RESET_ACTIVE,
 	INTEL_WAIT_FOR_D0,
 	INTEL_UNLOCKER_LOADED,
+	INTEL_TOP_RESET,
 
 	__INTEL_NUM_FLAGS,
 };
@@ -276,6 +277,7 @@ struct btintel_data {
 	int (*acpi_reset_method)(struct hci_dev *hdev);
 	u32 cnvi_bt;
 	u8	guid_lock_status;
+	u32 boot_addr;	/* PCIe only; 0 if the firmware has no BOOT_ADDR */
 	bool	unlocker;
 };
 
-- 
2.56.1

