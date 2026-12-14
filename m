Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280507;
	b=y6+MMBb5u8I4KbHiRdOIqortIHWATSVc2sNjQWy7MATCzeifUJy2x7kgCuKv3xcn3j8s
	 qelzjtcUxwuC+DWY8yGebj+VJd6W3mO4fndvpIWh/ym1/cEAIW7VfPbntbwH3d7xx+Nub
	 iJ8c9p+PLl5rASOztlo6IULQ6FSxFr18eSe/1Wju2G4Y9BKm6DI4kdsxhEmjq/HWaIClr
	 CVH5cGJQKKJ6vAvMxPuMdQQBw0A9z9iRFAbt+vuhgG2aErUtxEvhs46qb9mH6vt5q1sJe
	 HZUrZthX87qptxyoYy4ba1C3lzxHfOZSOV0YkNtwd0pW8QswounGTenGljGMeDO75uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XzWArYdjt2S2g6lBvHafPt0299m1u/OzDj/7iHYEQTs=;
	b=QsytfgOb5Ax1DMHDGtb0dRajAnBXE6eMOJSUSwZ5K50c+UVH0056+IIlWmkwDr0m1yjv
	 S84OCGiUQ9F+Tod5IFrZYDUiesahwOyeNbqWxTBmIshkBu3cJj5417bcLLsKNxZ6mdPUb
	 /JUR8PLtVIzMzy6BjQvGvwvXPlbE/49AeUcZ/2hyfJ1x0RIrSzxPbmXTXUeDhMt/ucULM
	 J8sdk3yh/xInfR/7zsCIewZ7D0wBp96mPRdtiAKdgDypDQMC2MMV1MH3S+D8Y97fI2Wjk
	 cN2L4MDgNxwxNarCmhpQIVD5GqB4Lldr1RsYO8XC0TO3RjEESm8bVp9KVugzDYqmKTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9xP87uF;
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C978C606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 20:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C978C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9xP87uF
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7db1113ab5eso2072436137.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 12:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797280506; x=1797885306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XzWArYdjt2S2g6lBvHafPt0299m1u/OzDj/7iHYEQTs=;
        b=U9xP87uF/aARdOoqOk+DB2yGnhPSgD0uTR9h10ZHJv55Ebzr2dgEqkt3p2aQWb1HaU
         NsD7AGy3idLDzzE0NSHsIzHJBAyuIWbsMSDg+VNGZ30+ce79IsiO4F+cuFagTj0LUlRj
         jgaVXIpAIIvZPTzKDrhgxEWIucZc5GQ7KVstvl86TI4kIp7fsCgx/kxxHwz7UZR2j5as
         mugnSqeWV1CUypXwbLWEA5N1EcivcKIb0+KVmTab3SV16DfQsz0F7MAeWlaAQ4abWl9D
         dTE6qFZOGA9CtrIhrxDYEr1lB7E+UjGgggkBhO87/C0K0r0ArYYKQ0RZVdF4nZCNblkE
         nPsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280506; x=1797885306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XzWArYdjt2S2g6lBvHafPt0299m1u/OzDj/7iHYEQTs=;
        b=O6RE/QaQHZxXU4EBYLTUDgPoOOr9XH3kxrcKeqMg/HWjvmERZK/+IdRr+FuqHqfQ9m
         dauK6Mje21K8wAPgREvvxMJFmTdEII2JCT/jl+3oNxJiCPwsD+8Li+rHzuDH/YB0KEIf
         wu7SW/1HizqPbWSze827wG1Td/14HWSibkf0LlYYCpnmq2trMsYz4LDZUjiWJ47xrYmF
         e5Sfz7indGd089JZppSncgR3XfwG48h0JikCNIB8RYXbtc5o9iRCA+yM+3BoVQmLPLe/
         KrvTyQpIE/qDgb/ZVSw0Wg8eLTay5VYNcmK15PDgrDzgEqNzBfxABvmtWB+PcS2mvJmA
         rLvg==
X-Gm-Message-State: AB4q+uGRMLOro81fruSKe3i+gtR3omII4gU129i6t0wW2CgvwbC7fjU2
	l9mfWqMWmQfdLEWJ0B3fyyRYHP/WOOE1uq7bdibE+4RfJhOlUcWu9N3cVgiJxZzL
X-Gm-Gg: AZFdTZcxJLkp0kejnZvEYWzSBEyLNnvibM70pAVUXrAbD4t1fv5sRjEH09m6QuPETzr
	Z9V0+uwTm2HqgH6n9TPbF/OCcE4gELtJdk1Bj1ZNkvjQsBw+WA5uWlTBFlt0DtWe1ofFoguewta
	f3c1u9HHLYPExY26BiiUBk56j98JAx/zJ05XqtZ0tZwJZDQhQGPN+gOWyk8cCF1VFy7vqkepQ85
	FsoeBvNrmktqBqN+Kdk31z64NwHAuAgmL8OgICKq3p9r/xMHNLe8axQMRyGXCucgROZN/ITJtpL
	Pj/T06vgaABlIjU/lSXnULcOPxruSOOK/CCKlq2Bji45IaKw+8CcBBioMU3pHA0OkHsimg1vIGo
	1+5+GRWMJQ8OEIy4Z9BuzXB30FJu1CJUTfYBiIaUpy4GTOhljQfbvkwIV2f7IKQPXcND0EXkCvL
	ldJR1/TkOg2BFSOSlJimwhpQLGk5wm3tO8PEdk7w/+xZ+KNlT7SZEyBk3bdiEVIfIYkdIOkUJld
	LFh65Mv2tc4yi5zqP/ncjRLqdMDpWERVse5gt9GVgBsg+6nnTB6pNVPr+4HGdy5KVkvAZj6i+yQ
	ff46piDOGr2fkLJbFCbhoU7xgO0X7CRyt9RaJllEpCETXmu8GGvjOxPoNYSdl1qz+0GqUDWk1YD
	D4G/lgYos8umCJ6xwtVyWeO6hclvRdwm6WJYlwEBXBnpRyhsiDEGxRPKUvh3E4FAZmCvBTfVwAB
	uX
X-Received: by 2002:a05:6102:6b03:b0:7d8:7198:9ff with SMTP id ada2fe7eead31-7db8dcd760dmr3962664137.5.1797280505793;
        Mon, 14 Dec 2026 12:35:05 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbbe167fcesm16554137.2.2026.12.14.12.35.04
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:35:05 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v20 2/3] Bluetooth: btintel: Add TOP silent reset hooks
Date: Mon, 14 Dec 2026 15:34:56 -0500
Message-ID: <20261214203457.1348942-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214203457.1348942-1-luiz.dentz@gmail.com>
References: <20261214203457.1348942-1-luiz.dentz@gmail.com>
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
Changes in v20:
- No changes.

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

