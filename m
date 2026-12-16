Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451842;
	b=gnSaXpraIvPJKCZ3kjSFF9vpN49VOvppz9232Qfyos25DqzNHArmbrtvMTpWrAIYFplC
	 8Gmbf6OGrV3bJPeYYT2ic+RxvnJvSUx7HV3QIVXOv3Za2ED+IJncDFkFFady2jFQ8D/B4
	 Xvtb2XT1NXk2KzjPSqGDgQJAEa7MahHePNWOlC2auDrjZfvu2emyXZr3P1Bo/4M29BViJ
	 ghJZqsN6ACsmBTRtPlLzSAie/866k8/vnBhYinVVc0uEYcItzVKzZEqMzk4NVVVdLDEIo
	 WvK9g0kwowsBCxof/1ejQC88vTBPAjfy3+UkcpEOFE1IkKgv1lU3grvRQRyo/r7o22g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e97Z5+VWC+uaOv0/p8aIfoFbVyMbyBeyiWE9FSthPIk=;
	b=P2bNK9fBv/Zmm6zzsc1Qr7NF5EmN+50IvmXtYrzTA0811IMIcmXxks7hSuN01Fy44wih
	 s4+lTqd2Zxp8FQQr61G2oKFsuFVDnVD94qWSS0reumpfWi5OeuJEWaDjYl7EBzPJKYhdA
	 IEy/G4PeVi9IWxzRwGRqR3USPjP3nBe4P+AJWW5eeGQlKxuHpfqqSHvDSzAPlDk2d0SIh
	 vZM0QZ1U/GFq40RkqLXoMKCERVOyNb0WQpOeiSqtGHzAWk2VYDJSCnz3vIluunwTn8Sal
	 sp5W7r1u4Xh5dPcW+HJOETNoGf/A5oPG6izf3Xe+MOLwkgP0Qv01g+T7OBC/0q+4DZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCg4PhuJ;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8A8606A691
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 20:10:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD8A8606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCg4PhuJ
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f0253fb411so845638e0c.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 12:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451838; x=1798056638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=e97Z5+VWC+uaOv0/p8aIfoFbVyMbyBeyiWE9FSthPIk=;
        b=JCg4PhuJACK9YW/BuMJwoKUbpZ8ciL+Du8/DTexiV0AmyJEKX69VewArIJu7HaaGde
         +KNQ5gqVRLuestS33ZRRDbl6iMNTzeipINZ+lCiESxEm+0fnRApsThxBr3YiIby/qNFZ
         Bic9uw37uOS3UnR4PyLGKOF1DTlJDysQD0O5rAG1GLOVybRUCJswW3Wt0wTKiNjzle4T
         rcwUM6psd1NuGTBFSimugdnxq6Da4/YcgBm2+jZrDEdVyFEioN92JSSloNtX4XSqMpGV
         Q6s64NG0n29NguIn6ZF6hlm1Oe7w4/14b3aU3H6XJeSZop1Zk+UGCJ2v5utkdDgbwy68
         kqSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451838; x=1798056638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=e97Z5+VWC+uaOv0/p8aIfoFbVyMbyBeyiWE9FSthPIk=;
        b=fDKjPvX2UBok5tjxURo5hyeH9dRkjfZ7UIFHEGCyiKF0Jn2WRdFUeLIenN8VlsGZM6
         xWzFYG5MfP36Kvj1/t3ggVywC3j5x9NvND1RUriQLWb/UlQMo4Q6IyC9ZcqaENAiN1ik
         YlA+vXGE6cmVyikAbG4lS1mQ/9+2Cwlb+qUsRvyS537TJXldWZXn1eG1zvTRB5tm1XNG
         He6PwxtxZbxxJgmD7QAHDXS1K5PX8yU/twUNG7+V1k5Zr1HPCHwMOulsIu0bNizidHv7
         O6oPMqW6Hq+N+L/qYKQw7KZQPtBC/KS+hqfDM3jP56D5SP9Rpr4n/oZbyJRSOGD5S00R
         bz7A==
X-Gm-Message-State: AB4q+uGBAmzWmZE9bI7d8+yGepFh5W97doelmg7gNqYwIpyv3qJ+NWCx
	AhLynTZ6fiNyapxjZ67n8U/fR+lEh4c4IfB0bOWrQYad1i3LL7itzvw3GPOQbob2
X-Gm-Gg: AZFdTZcHJOSrk903UaBJqFWzjYi65j0UQIuAqqOuffVvDBkv+n95CUjSzCtcYdVgMdB
	tDymX7e6zi6w7BLwa6yI86YzD+5iwLVsmSGlXP68+WxgEvIdSVE1vX04q6xu64r1d+AfYuJ9amg
	MvGZ1lgwm5Gf/YvcSWHTlZbU0zVu84FTsYMeCiPqDcoA7+rNU30RExAvDktojiGVPbVLemOq/8K
	gkAqdbuziByLcQusZdC9b6e49T8zKQNByLKKfTmPDpbuYDlPlpnP4uONPyauB6qc9dfQy+Ix9ju
	Ps1Cj/bfrnOlq0n65txMB4jVWsM8L3RRGQIblPP/qUMwjrAD4OBBwYxMmW47aCsPAP1L7FCYbio
	rb5oRK7wpNtS0MapVs3o9qs/ksmSpkq7LPpnbYJen1ZBEH5XXBL9dO19b5O+jqTv0I0gYQ2RU1z
	A/JLjsot88PFyKTN0EwnBl42hL8HOzDlrECd8/DqYKYQmV/mAbJDFPaQjnBvcB7sP1vzfSltD1t
	WMu5Dy6o2wDZT0G8hMuZ02MYb7xklw2xwpSGN3Hc4fPJoNopc7BS/rSj3zUm27JiyrhpD7T7nDo
	IbhdBZraXyUIWUZ1MTWkxeMWWTxtMP9WtPqGqlGaQp6Gzu5D1HQZfEP9maVW5E+crMDbgzT5ems
	/iGqWppWBoLrd6EZVJac6ZCsDmE8m4k7PgySkCCtx+bWoHSd+kQf+V3dlK8w45tlGUkzHBq/Ok1
	Zwfg==
X-Received: by 2002:a05:6123:59c:20b0:5f1:b302:2712 with SMTP id 71dfb90a1353d-5f1b30227f8mr851847e0c.23.1797451837851;
        Wed, 16 Dec 2026 12:10:37 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1b4ca7bbasm626841e0c.9.2026.12.16.12.10.36
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:10:37 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v1 3/6] Bluetooth: btintel: Add TOP silent reset hooks
Date: Wed, 16 Dec 2026 15:10:23 -0500
Message-ID: <20261216201026.345685-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216201026.345685-1-luiz.dentz@gmail.com>
References: <20261216201026.345685-1-luiz.dentz@gmail.com>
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

