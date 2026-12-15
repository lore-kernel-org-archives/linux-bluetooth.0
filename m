Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346718;
	b=1cz3LQLw2FGHdHBRHofFOS6GVeqrgQ1x3WJbKer186BnXAlIzFkn402X+1/Olr0HV8Q9
	 Nj/gmafocIhq8scSeP0lMZAzHt4nLLqkWwxX92iP/5d83Hf7K3yK0cjRsbfsdxaoSSPvC
	 H3We8A8pc1uPWlxfK/iV1tMABxp0EmSQqG94q6Yg1Z+THN3liAIljg38ASiCdqFHq0aLy
	 gasjrQKQEcQnEJ8ljtQZWqC7M8ftzoPnBPZE59SOcB0f16HgSWLz3ECK4UvH8OZgvl+3t
	 9pJ4Rk/XRA5WmWfp9pJHYzStIOldeByY053ewnGIz3+t3zNzxfSnwiip9rlZ2xxWNfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lzDoRZqwni+fdL142zMjn/ZDRjmWffNsn69KhwdzcEY=;
	b=pk4wF+YrHs92h4PD6UxP+QinG51gT5EvUBvnKA4pdAy3U5Wej53BUtBedP3Ld0QFu7Su
	 IoZQJAvrXm42ZoLNRme7luIwkzLzuuleiC2KH6qdc+oxYKvwrUq64nudroKEAjHGOIK1n
	 24ihGt6ujHkUqLR2jBL98IS6Q3UdxRkLtcNP3wMtOwnlDdcPYuviHiCHMbTzhlekxHRqw
	 dQzyqmR6c/TLBlDr0/dpCeijcCRwH3VSuwGDRJFghV82KNQaxq+K7QnD8QPZlb7iBQxM1
	 Vr6/i8llpeFC/zZPYx/rrqKhi6r1XBNONNVR1oZ7kKmbk7R1Fd6tnZqp3xdpr9bA61Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T86FZg5A;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E98606A324
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 14:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E98606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T86FZg5A
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f01b0434c0so299376e0c.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 06:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797346717; x=1797951517; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lzDoRZqwni+fdL142zMjn/ZDRjmWffNsn69KhwdzcEY=;
        b=T86FZg5A50N1O78qHPl2mCzn1AkThm3JU1Dp/12zl6ACwA3DfjDnucrY75jx0BaISi
         UcavmsdCBNZDsexIQuwViOeOGlJz414LbTnR8poBdKwoMHYP3BmXRHG1feMgpgA+wstB
         uhwwt55IKqN4lQUVpBh/E1JjBtAzMEm72dDCpyiN0XBMOSPMtNqu8m8+MnYsuWtlL/O3
         e9hc4SxjMqGbP4sQ4peiE3N3539hZialgOYQ4yQfVAsYFlftM2HYkPSWt81+7YJuNbXf
         o37cH4fBHuduysYeS43SYpYkKah2Vf5NU6ySzddWvZ4qaW2PfQNBQhGa512rwizILHk+
         R88w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346717; x=1797951517;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lzDoRZqwni+fdL142zMjn/ZDRjmWffNsn69KhwdzcEY=;
        b=Oa17zjL2UN4ncBxoZSVIvz8R+p2jd/hrJsFRR6ajfgRZPrIp6KoafE59ossocF8krm
         n5FTtsx2NyBUkU/CT+zH9Z2eHjKY5WD/Ll6k4kqAx+yPKQN6isbc+fWFGAVg/NIhH6/W
         WWluP+DvGnFnjkCNnYpw2LDRGSi/iAOQCgLkOzaHLovGeHE07HbNMOrvGI0yWlAty/0i
         ItmoBDTKnBq4JITl2sVBUlo63mxqqSY0+bLBQcr696vnXEL3TDVvCvRNosp+dQPrLETx
         GTbTyAeDnUupUxQJlNyJrFoSNPwAulL4xs325XEvYCr6XD2MB2XKXCtPV261V0F/MIHw
         qcxA==
X-Gm-Message-State: AB4q+uFUzvattHV6tmvOjjebVXvIZyipI51QTN7umEbxe+oGshbaQgyR
	p/8AC3RZUPhHHC+BMkqNqxvnT6OSsGcPY2Cq76xcvkP+AoGolo9zX2LdYddk62sqH2g=
X-Gm-Gg: AZFdTZcQdbE7tjhHn4UpZ8g022NMV9K+/J9Y5qBfbgcPKHBulUGapkSOkODoonPQHZ9
	SagY39ReWIMoy04okk5zTpGalI00j6RdqhXVz6qjbgfyC21Ify4x0FGPVfB6Su9LMQ9YRSU1TWN
	IZTqixQObCotvsgsKQ/WyzB1R4m865hMosRkmjA4jFSOW0ChuXDkM19zl+TikgqIf6B7MqRT/Mm
	2NWLD1wXJ3lnkpEq/BGnvJAl0LNeC1Ja5Fn048W4MvR1LUe7uNvLzuVF4IqjXrlrxu+m229kv1m
	Anhaq+Jkxl6ngXB/wNyPG93AhOgCPA6fQJFCE6ecHGdnOFkKQ1TASsEqtk0CQnEngabJQFBPfRe
	z+n/4ox64AXUya4x55/w9reFu8OLiu1P4q+NhUitxPntTUpvoLPUMMVcdNS2VsQEj6ArF2z7+36
	jkVa6inQHDNUyBmd+zwl7ftA3kFow1c4vAiGKbBbcbENDjoeGZbF/ZsOP3bvT3r7vyFpvntPHmv
	Yp4G36yurVL7LHa2gZsK0zJJp4oaCrbpHa5GZtIGNkdv8nPVF0yrD0RHPyjBQhqu4yT1VOhqLLz
	X/o2on6LNok4j6bsI1jXekNsB5zne4KZTo2tQH3vzrakvXxrz6zFNpd2byAhCvdhhuNlQeyZQrk
	zhr9oUOCBBsrFEjGo2e7d7KJN2aLg6UnPzqnzHU1VqPtGH7gRCXxCiMc=
X-Received: by 2002:a05:6123:2c9:b0:5f0:42e1:d0b3 with SMTP id 71dfb90a1353d-5f1a17cb5bcmr999356e0c.11.1797346716930;
        Tue, 15 Dec 2026 06:58:36 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b357c2sm537245e0c.17.2026.12.15.06.58.36
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:58:36 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v22 3/4] Bluetooth: btintel: Add TOP silent reset hooks
Date: Tue, 15 Dec 2026 09:58:25 -0500
Message-ID: <20261215145826.1632858-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215145826.1632858-1-luiz.dentz@gmail.com>
References: <20261215145826.1632858-1-luiz.dentz@gmail.com>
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
Changes in v22:
- No changes.

v21: https://lore.kernel.org/linux-bluetooth/20261214212231.1399584-1-luiz.dentz@gmail.com/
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

