Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268032;
	b=JCI0nVM6TWVmi5IkGrasZa/jzlKIQfTt9DNztDBAsyH4toOnjWdlBLREQx1liBdJISbB
	 KNHzYFJwEi97bvbUtcByiJp4B53rbRfFsZtmUmKccwacw87b3PQ+XcDDhILK8SsV0Ko/8
	 tdcJkJQGuEOwDNVhGOqpYhe0txib1MLpYzVLNEZ33Y+Djp1XQs37cTpsE7QaabEgTJs8g
	 A/Ct0mgCnMFRhVTR0qz9XFQDpJ+A6g2XIcio0pjGQ5DCQiq5C8o5/0TTmjL6Gd9PVoAsc
	 EQdF+kS2g8q5QNlQdBLYjcgzLF6iyONpB9S/RA2oRgsaCGxbDoSQoVjHuhaim4V6Ggw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6Ncnq1RgzegpeVX37t+44Lx1mBXsfgcmx9SmhO4G6zE=;
	b=uGgu8FvmqWIWn6mTjnDK/nDI21OuL+6Nm2LT7CjSKniI6thDQhtKThI2mRG5OSMSr8zV
	 qssshg5EFzzVGQaq+d3fl4NQ9e56LukqPU6N+1SosKb00PZLb9/rIBOrUA1xflzBJyhy9
	 oTJOstPBSWZQivBuiKuUVEi+AtsHpmmUlK7QqQGP+ofL3ONHQKbS74Yjpp8kHR9Wjlq+8
	 e4OUVK0pHasXfLDeiYPvBfU2/A/EJyxbDFEa9xNMAUGBKUIVgAHRGYSzzPeCmTYaxDLa5
	 3BXrBfj8cBBVhAnhwIfd/ogEKqRyJtkLjjv0p2UV8p9xMbrBOHpwGUJAA+b/4H6y3Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ILJvpCzs;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 460D7606A68E
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 460D7606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ILJvpCzs
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f01b0434c0so1175706e0c.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797268029; x=1797872829; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6Ncnq1RgzegpeVX37t+44Lx1mBXsfgcmx9SmhO4G6zE=;
        b=ILJvpCzs6alcz/qZhlHyZ8IOMImN+DuIEhALzpllibh6dCQweeZ1mkbTmfZxmCibJV
         pTZ45ydxPdd2xV/1HUgzvXe+eT4oOBM68/+sTbFbApejT0u92ZETSRoassbQGokdo9mn
         5hnv7kCks4sMaWGzk6LfxyAs+L82rNNLAERA97g8NwofTE4LmzF8yRNqxUCLqfOhbSeK
         CFySpluzHhNxrE30HscRtT/YwOuXvRR4AXH5Ggl5wCjh51eN+nxj2a/rVTaP48b9Y5Rv
         9W2Zdnz4zSwhQ2Z5ymXCHe4J1mwtG2HnKhkI0pAMGOAtg3s9XDka6Erv6bl1ZZ664qj7
         8pag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268029; x=1797872829;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6Ncnq1RgzegpeVX37t+44Lx1mBXsfgcmx9SmhO4G6zE=;
        b=mTgiCKAzLlMDt/3b3bvVI+x4otL2TSv17SXjqcQo5CP+7HKxsLdXo5sAmMy+w8TvCl
         c4KrtoAtaE6OI7mBTEThhAW1UdFXP8c+E8CeXZ9cmKXfd8266tKkunxj3B0MfiwfyxpK
         IdekvpqoWKy3IHUV7DOGG5jz2yHiyS5VNX8JHVEhGtAsLMnuUZWqOTqB+b7+gty44CQX
         CaDMZRr4ze2ApfZQDOIEv1hyB6mB9PHQnyH2JWOv2VvZZFvZHVW/bcU/PpiAhYAXaLrP
         jnABdmVRJLzv5uBw+8e6fvV1NJvWuyndztzoYiiFRvSNfNojVYml0B/x8JRsn0ptp5en
         /gOg==
X-Gm-Message-State: AB4q+uH+WXEk+DyU5BBAAurbWYAaI6ilxtJz+sbcX2C+QU+hEmzs2LXb
	IXpfsDwpRHdOQMp6iKEHzZpqx1SQhMEOM6RVMiKt9wEKcxhn0DC4rFHDfm1qIRh0
X-Gm-Gg: AZFdTZfBDDCcihQLu8iXyzzAiYdAow1EmlEMq2viYzPrCkrbjj2Ove2b0KHoUynbDHK
	ZTXznwuYCTIFRJfXokw1TF32iArq02yUMs+j5zdTRLCkpDw6j1IMjox+DMTZCJEM7SJb1+tME/E
	x2a1Ra/NAJ12Ywa/UUHoabbtjOT601DweFpCTZcRxa4SEv2Txoqsk1hruKGskZH2saOEyPqkpP+
	kHnXeRQXIlVZaTw6yUFTP6nWzQOvS1ud7Mgm5vtFPddJbX0oCTpIeoJjjx2bPkDwhUkpGLezbtX
	U9JBnffPfYk4f4XWcJCojZUkuVnPmT+YTZhvfhG7cIgkcVLbY2k8yYLZNa+lyRdp4sGdHi7GmFH
	MxgHMa2C3l2D+TbIddCSSVcZDdNnPsHhul0HVfMQLmcSJHPU1w7QGA6Nw+avLW4hDF0WrNmO6Tn
	lYNqcCGZzk8qcLTODTgTtVxLMo7cNUpaWtYhFq3kTAvxwzIvIzj0P148ZJ/gtmuK3hAk0kBFzCm
	VVH1JQK8I177+SLeG6wJEawDuSQR1A4SBqg14bqJtP0GBioAC4jlqYbBwauZpzDJl9eNn19Neg1
	6JD4efD7I1uwPF+U49KKnGKxtzvkGnJ62AcY/rrYpKdKJHY3avSeNy51rcbET/sLxDms7GeExsB
	gtF6AGjRhyQB3JWmKxqWG9sRbNDMezePcuqz5mnEWrqVKidWZ4p5txVw=
X-Received: by 2002:a05:6122:e169:b0:5f0:4b92:93ff with SMTP id 71dfb90a1353d-5f17eabca86mr3443150e0c.20.1797268029056;
        Mon, 14 Dec 2026 09:07:09 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17df326eesm1855807e0c.4.2026.12.14.09.07.08
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:07:08 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v16 2/3] Bluetooth: btintel: Add TOP silent reset hooks
Date: Mon, 14 Dec 2026 12:06:56 -0500
Message-ID: <20261214170657.1024896-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214170657.1024896-1-luiz.dentz@gmail.com>
References: <20261214170657.1024896-1-luiz.dentz@gmail.com>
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
If the controller runs the operational firmware, return -EALREADY so the
transport can fall back to PLDR.

No change until a transport sets INTEL_TOP_RESET.

Signed-off-by: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
Changes in v16:
- Keep the new lines within 80 columns, shortening two log messages.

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

 drivers/bluetooth/btintel.c | 32 ++++++++++++++++++++++++++++++++
 drivers/bluetooth/btintel.h |  2 ++
 2 files changed, 34 insertions(+)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index ca98bd106b86..e981bae664ae 100644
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
 
@@ -3965,6 +3986,17 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 	for (int i = 0; i < __INTEL_NUM_FLAGS; i++)
 		btintel_clear_flag(hdev, i);
 
+	if (top_reset)
+		btintel_set_flag(hdev, INTEL_TOP_RESET);
+
+	if (top_reset && ver->img_type == BTINTEL_IMG_OP) {
+		/* The controller runs the operational firmware instead of
+		 * the bootloader, so the transport falls back to PLDR
+		 */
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

