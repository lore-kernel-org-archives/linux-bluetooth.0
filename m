Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264254;
	b=T0T4JOcuC07v0cAbwbLYdkeVWn+wTJel7+FqNrUSBTV3pOYPcVkce3e39KbgSRqhbnoY
	 ti5KAgzSQvl122SMYNlzT/BzwNYZwCES8lbchs0oAo/FKVw2dNJRvk6dWEDO9IK4zFNEO
	 /lQKdSOJLTBMgmh+XRK9cDbLCSwDnwUG5knf7hdviQnduudsrGqQEGg+SnUQ6oJYKAfTq
	 9NEbXFFN56Q4gMJw2ia85mvxWh9ZZXbsoYzI9Rz9P8sG8jfCjD6YZVvry2O9teWcsLJKa
	 r/WP30RvUaMn8BBc0pcYRC8AjX3ktirUCJ+toMAijj12VsgAoJe1IB2SkAzQPSQ0CTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lg6e3fBRndUPU91rGbkLEBfXGezOQ5F9ULY3D1BMSA0=;
	b=UvLhl6Di0IkCJ1qpOjMgvztOYqLjAz+i4mioXa0pBBguFhTilG2kgQ5qzwvyUwB3Xlzc
	 LMOfLH0oFOuXS+j3gTXGjKrgaBpnW7jjRWgLSnlalFv02Nr1KgemQucz+4cm4nabQTjd6
	 lv+zlrYw/IhtKTx1vowJepl5AqolDKcVHbtitBPFxJ8WsJUVmWjRXdWMPGREp611A2e+G
	 HNQsu9KefJm5nyRsXMwIvCdDJ4YDfR8mpProrVG44ioTmXz/moI0CsV+OAmOlGMmK+sFM
	 qH4mSPVW2D6plthnqpKVhwvSihLI7QYywMHg+JLfDpey//FtWmyhKiGacq0sHUTWD8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJiXef81;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDCE606A329
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 16:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABDCE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJiXef81
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f0339ec561so1120712e0c.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 08:04:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264253; x=1797869053; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Lg6e3fBRndUPU91rGbkLEBfXGezOQ5F9ULY3D1BMSA0=;
        b=BJiXef81HKTvUwJc775BWakHlB9rRWvQCp/ABHdp6g6YhxAW9s28lmJ57fIXfXIAmi
         S5g3yk1pOU/CIZlnrN6HqwYtQpdkFc172Y7LYtOylrTdh60SQN9pTerXpWA6lv7yqdd3
         m0QKjzMzwXL0mVL+T2gaSkUjmIlmWlDfRtb0XS1gOiMebvm3HvJhgqC4qNwUi2yEnDky
         QuHf+vC4/jPKijwaSMntHIxn+JDuQ5PvwNqQJAgVMtGQiyK4mKVJU6Ub7N9B/4t3K4UY
         AyrzInNddsa76NVIAkC/8acKivwvNqTJkUBwKx+24HNPEeI8iGe9pwEVx0TO270TIVks
         eQUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264253; x=1797869053;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Lg6e3fBRndUPU91rGbkLEBfXGezOQ5F9ULY3D1BMSA0=;
        b=mO/s6GmUDW5B3PBrpK7ejjmFW3fZ62k9VVCdHMLp3OR8eW9an9i9nr9b0ddMLqDrQy
         cVc92gay1dOfoKUsMSsTTb/jjYpCxTd4LNKWnG+pL4P0X2c1aNuQ3yMYx12i+J8QN4wH
         Zd3Ak1H1cRy4TOliPdHILaliZKD18TnILpWxjx0lqaZfuua22ym6/Dx/o1Nfz62iEvt2
         tRo1GotoPCxPnlOS9LR9EM7Tw2laqE36BIcqWM5A9mAt0eA4sy2G3KnajUMMmAv98oE2
         kvHqm2gzPlTkeWDb007FH2bHcubCq/2gr/kC04mWSHpJqpFKmPrKsUNEi9GpzaO5oxCi
         4t+w==
X-Gm-Message-State: AB4q+uFvoC+7SMfyLlmsw7nV82qBRrBXdiBrX8W4um6JvZ0gvjNCidMP
	6m06OuLqOYg/OSKle6tL1F5HYv6zdOidyM7qmqfVvdiQgE8/6FMaXVVzvVisdXJi
X-Gm-Gg: AZFdTZfdIGy13WduifMYd7zI9lZaAI6EUvTzR+F9dUy75t7J9M/1bOieQovMl6RlB+0
	nbcuD91xQ6lIMoSeAQRPxMU1qARp9uriUNwNsyZha5fOXBlcFraad8R2xVToh4A4OoAJYaeMroX
	0SDIzCMaV/A9KT6ymRdHDlBWV69j4+iYeaMyEgQ4QkmuqIcaW7CDIYSCaWPrzvSpH2gOBuadUoB
	LFSr5/06/4go6mHbsW+LtEZh2GmUpNZCJvn46gMCirUBofup27hptAE4ctHJlLeAsbrsHeqYC5p
	dAONo8BZX4OATulSAUV/AIas0v5HVBwBcHKTga10ECNIadNgzZrTbxFJg2H0ERbGK50d+Xwcmgf
	r2TegrXuMTv/llZEq2EnH/oBfj6/hbHpS/Vsv4c55FYXfmAhc0wJqj9YcXaSQa0iecq2LrPl4xk
	4j0qfMLP6SoghjuuQ02Z3reaXG03MyGukt58gHUxgGdGVdqmXdzDHDoEdtXr6g1MSCU7hTVQaEO
	Y0vrBJJeG92aFvDQoOZRuGlgNsHw0AsGhxUQQLUyb102sfPdX39mNFi2S+Rzr2QGJ9L0cKcUQDT
	/o3Mq+1VZC6/v5SZT7iTDCM3gc/9ZLlfht/lrmwmswXjxIk0wIm1dmHUSoK5fTEqDao0Y2uH2CY
	rkrcG92Top6XqMo8orKGeWeTYzslrYB9SiSRiQ6Ic/G2vm5V4KR9qPcg=
X-Received: by 2002:a05:6122:469a:b0:5f0:2081:696a with SMTP id 71dfb90a1353d-5f17eaba5femr3248797e0c.17.1797264252304;
        Mon, 14 Dec 2026 08:04:12 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17df55010sm2058662e0c.12.2026.12.14.08.04.11
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:04:11 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v15 2/3] Bluetooth: btintel: Add TOP silent reset hooks
Date: Mon, 14 Dec 2026 11:04:00 -0500
Message-ID: <20261214160401.927726-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214160401.927726-1-luiz.dentz@gmail.com>
References: <20261214160401.927726-1-luiz.dentz@gmail.com>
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
Changes in v15:
- No changes.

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
index ca98bd106b86..318354ff7342 100644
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
@@ -2150,6 +2158,17 @@ static int btintel_boot(struct hci_dev *hdev, u32 boot_addr)
 	ktime_t calltime;
 	int err;
 
+	/* Let the transport replace the Intel soft reset for a TOP reset */
+	if (hdev->bus == HCI_PCI &&
+	    btintel_test_flag(hdev, INTEL_TOP_RESET)) {
+		bt_dev_info(hdev, "TOP silent reset requested, skipping Intel soft reset");
+		/* The transport tells this stop from a cancelled command by
+		 * the flag being gone
+		 */
+		btintel_clear_flag(hdev, INTEL_TOP_RESET);
+		return -ECANCELED;
+	}
+
 	calltime = ktime_get();
 
 	btintel_set_flag(hdev, INTEL_BOOTING);
@@ -3949,6 +3968,7 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 	struct intel_version_tlv new_ver;
 	struct btintel_data *data = hci_get_priv(hdev);
 	u8 hw_variant = INTEL_HW_VARIANT(ver->cnvi_bt);
+	bool top_reset = btintel_test_flag(hdev, INTEL_TOP_RESET);
 
 	bt_dev_dbg(hdev, "");
 
@@ -3965,6 +3985,15 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 	for (int i = 0; i < __INTEL_NUM_FLAGS; i++)
 		btintel_clear_flag(hdev, i);
 
+	if (top_reset)
+		btintel_set_flag(hdev, INTEL_TOP_RESET);
+
+	if (top_reset && ver->img_type == BTINTEL_IMG_OP) {
+		bt_dev_warn(hdev,
+			    "TOP reset requested but the controller runs the operational firmware instead of the bootloader, falling back to PLDR");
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

