Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357508;
	b=DQHeHhBOrPotEOhnLaGAPhh1zltw+4skkVYq740neqaFdU7pSUJXUTRARHVr7jr5CgaP
	 oh+EtfRyWqVVm3hEd5lHFgGSLv7Zrf/8kHHgLNZYX5bxwgB8ugkY/wpcCSvR7UecRBpkE
	 W25x0q/CLPFHdNZlhKSI3Xb5rzN/ad4nhlKrBK07G1e5tcnZ9Ch9Dz6vdC2wxMBAKc2SP
	 D6E4wDXP/s8qFMeyU1wbIN+6MvunaBi7AMAokGbE8bgLEEk1huRPvyyxQtARsFUVP4TSW
	 1EKJGLceaKu4V1Pau+NlTT6z0CQpAgDuTQZDpgWHtnY+IPbIihvIjeblYLaiy62a02A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U9w+pT142uQdbyKqYDMxg1QNe3A/AWty8OVmqi0PqHY=;
	b=vosn7Tf2jADqnGJcrQxVy5g8WM7qXSGTJXF0uogLHM40y8SD6gTeMsc68w0XKHhtEU6h
	 L1hY8BgadBc37rKPqyOiSgi4Jeq8sHE6p09Mjb8YibR3QwQX9Z2FmWE5wQC5cJOb+9N3c
	 SugwlNqlxS6gxbr95EzlLnxLzF3jsfw+iCIeuoGkDjrdwapLy4aLOesz3IJ6VduLbYAsN
	 9aRr2fybs0OHYM5ucSn7DLPZt3XOvVaNGEXmF8IAVA63MbEpDd8usnx3SE7xz4oG4AchF
	 gYQyBGZpeL908JKDrBYth0jfJx66h7wNp4jfWTRFCGGvqTG/C1s/+XL0B+1ogryfPWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aI99OKye;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E39606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 17:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E39606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aI99OKye
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5ea969fafeeso435663e0c.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 09:58:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797357507; x=1797962307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=U9w+pT142uQdbyKqYDMxg1QNe3A/AWty8OVmqi0PqHY=;
        b=aI99OKyeRw3hK4AqJx9UoC+Own8mp9LV7E6mYriarrSqkOmKRuMaT6tGJTrSJ15FVR
         4g+15uzmUpk2mYZdaRJauWHV7PKV2Ntvg7P6/l55V9uZYANzVrvOea1l7bXMACQM02q9
         CmIPJxr4ui7JSuoDnznvfzxmMgS+lEVxR5fPiJqsu2M00aX4ju6VpKlfx7LaOM9ffHBf
         4z0a7cnhxeuyzNY8iFfAuxwmKmiVZBGq+HNTReJ2JT8bCLlCjoIGHRIWLhbi8obZwOLq
         YSm1i1n21lbs1i8n3xG4xKF1UalJfh4eyDucQwEool9+sx1TMElnal8cwNID2/87Qo4i
         U3jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797357507; x=1797962307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=U9w+pT142uQdbyKqYDMxg1QNe3A/AWty8OVmqi0PqHY=;
        b=r0SXZqRJJG5odF5HAdRghgHeKkO++64L0VpQEO6JaAOyoX4seHUxmbs1FSJfx0oXEv
         GkbJHCj3YqojnR9yhaMCesLSQ/ksKsUl9epZ5SJ7uXdhiZcICHnt+hHYq96d1xXlVu8F
         aYS9Amyog84mLGy10dn2OfvZyL2OI4cUU55RaGEWDwP31rqBUZCJsYzgSfTLKPxYAtDV
         EsAomKJEtdRNaVhlr6Lm6GxTpgZTPx9EQTVZ9QJHQbGu7hsXLTsXT/hcTDkUJIjhU2s5
         fdEYafRts0RNo9zhwzdbbo5pRgehlOrRPJ0IYoCIgAY45FzpuQzr6eygUzwTKSKbXacY
         OwhA==
X-Gm-Message-State: AB4q+uEOU8MHMjLGvwDkavllWIc5dHb/J02bRyMMOIbZW3OUs7QP7vHu
	TWzyFjVo497SJpdBKWKN6fDYwlM+oolB7s1OS9W3ygrnzItIAS6Q3RCNiuRJDd0tLqM=
X-Gm-Gg: AZFdTZfEpS5qQu5heGRV1iAwP+2NwG9oXe0/K0R4Jm7BV3nqX2JLJDlvdry/Plx9s+K
	nfHAck1LQXX+XTXIQLWN4TuguHJxBnvjYNCv8IrPqrYjCTcBCyxIDalMz5GyVs5SyIWR7kKhxv+
	6LQsaDL75H/8pN75/Qj/py8LJvmpbe5ef9cm2/jAObcnQDJzevRHvX3BrIoodqgp03U23iIEbn8
	NCOsqtpHmv0lcGGhag1AdHVnuqrPfUxXYkuG9M5ObkW56qOl+TTSo84N8YzL3Wr5A2JKOyZ3q8i
	zKffJmfPS6P4rxyWuGUeqLfLH96iivf73gLNJXk6y64Ck2/IgHpSWos0SVdYLr5h75CCBiKani2
	Duz3aQNADr+SYww6zMDRIj/4fAjdly5mCIXNr0VmOCSTyzzkX6vhMX3Gx9oIkGPxOdwuzlb21q7
	MUooXGKKEKMdkVgZ2FKc7UsoDr5aDu2feTafllgA9wXxMB+AofGdLBUJHktfbKA0qD4Be2U8pGW
	dbeCex+g+lCMSDkw/a1juiT9FaeWbAZGIQmaTwvnuJCaVCCXIRjyVlMT32N4z+eHpOSGO2QIlkK
	sfRI0QEA4cJSMoWmIKvHJTcFV+DLOqLBXBUz+zP4JCaHbYExkzndhINTcNtBfTRLuXsv1yY4ZgE
	DLx3KTElPYvEzeDlIQl8hs3K7BDrVLq/leUJWF+m9Y7Z2IxdJVS3Mod8=
X-Received: by 2002:a05:6122:4011:b0:5f0:460c:c4b4 with SMTP id 71dfb90a1353d-5f1ab6bd9a1mr362012e0c.15.1797357506945;
        Tue, 15 Dec 2026 09:58:26 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b3578esm760242e0c.16.2026.12.15.09.58.26
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:58:26 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v23 3/4] Bluetooth: btintel: Add TOP silent reset hooks
Date: Tue, 15 Dec 2026 12:58:11 -0500
Message-ID: <20261215175812.1677267-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215175812.1677267-1-luiz.dentz@gmail.com>
References: <20261215175812.1677267-1-luiz.dentz@gmail.com>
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
Changes in v23:
- No changes.

v22: https://lore.kernel.org/linux-bluetooth/20261215145826.1632858-1-luiz.dentz@gmail.com/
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

