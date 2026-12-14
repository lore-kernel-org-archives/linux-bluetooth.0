Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277659;
	b=k44biUJreYYNEAZ5qQ8souVmzC+vd8ldQnjo01zMWHHmA0niKKYE2vLD7A8mlzPPyenS
	 X8MQrLMJlRXOmIjuo5LfIyRLa4pRtRHzlkTtg1LRWNbu7OcDoPLyg3VyI/CGhxxmWMGJi
	 0Kh0MsQ1z81Xg/kVG/HJtnA/EGdxFPgy7EvoJWK/xQAWlWZvlCAYBY9JZvhyhB3LsfPg3
	 kPLuw9C9Achw7fBYAM1RXpN9el8NWJYCXW7WJb4Rrf+QH+CZtSaYZ0RjwV63UNrko1xhS
	 6Hh30jSH/oMNa64kNFO04vXc/cjw+WdFiAtdiZHXk8ydpUE0bHW6XtsMu55dbu9QHSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QBFlkWDnm05v0XLpJRWuB6aSL8vq1ahc0TdEpr6uHTE=;
	b=EjaTi1WmrAmEYKGcKjTcXgL0LJB/A2DVaq5fGSLsi+fK/tePfnpblKoz/rqwhQ8dvs/b
	 JVL3+8vlt7Kjbm8x94ZDhlv4xbFUCmSySNM0kkRI9ET83AWYUD9tul4PnLg9vmRrTsf7y
	 9INpdnGP+EPJQ9tCtMMK9XAMmg5OKTCfKYCW1DRkVX3F4/pVD9y/REwWw2kafAUDZtDBk
	 ViNXZvDOssxqKDKss9Izz2SqCvxHj7lZH8wDCGXVhQMLNKQMBV1KtDDSykzalWfIUp4/V
	 awnW1WgQykFNRmihVaR5rCItqZguaMoZNBbc0yv5HFXf5hprxHyk866kE7pQ9/WwCzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6ZpYIUb;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82346606A327
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 19:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82346606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6ZpYIUb
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f01ca4b3d9so1295072e0c.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797277658; x=1797882458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QBFlkWDnm05v0XLpJRWuB6aSL8vq1ahc0TdEpr6uHTE=;
        b=S6ZpYIUbJCWIPKL6D6K62T4hrqvo+kEJckINDS43Q4zoRgJWJ1OX/wHnAmGZVq7/+8
         zksfMgqnAYpSg3YgYAfRiZMY/EeMOyZjaBqlf1OSzMZMpeffHLxtuFrR4oEA5AIBcMs9
         qpN0wP6H+Gs8aOOQXMK+Nxsw0/PO+KuEmT5aKhl5wfbWcuiLSQTXrnOftDQB+cAoD5xU
         9+H80ZKmbSPp02Qgymf1hGlMMLQ6igGmoPgfkYr0UsuSW9MlQDrT0ABSzqTBuY+KO7BS
         v39s0cyUaWqok7M6lvL9bVaLaPJ0tiNKkCjS/HOSl9rttnpX3KNVcyYM5eax5ePR/mQg
         uOwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277658; x=1797882458;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QBFlkWDnm05v0XLpJRWuB6aSL8vq1ahc0TdEpr6uHTE=;
        b=NdJAm5TG/K9nwpl/L9wIcI12EqkAfZ1xcs874irYC3oCYqObBpaOTCzRVk9z7Bz/EN
         rpFqXncgE7p1FS+V+USenQFlLNOzhvEhQNHFwZE7rMC/f0t4hKrm9U6pqnsV1Sy2xu36
         U6V28LBT51ZqTTqaBHAvYBTXGmzVKKsfS9umfiksazP6g/JDO/CI7DCV4pbh/uJ924Jc
         nMwt//NGaz9GNNmwdmrq55BZnFzd2zFKI3Be24xJcPtvrtJqkuCZdigOPDntlJB505v7
         XQS1TQRxtEGwE3Tuk3YO07ZSVzSiKxGuGxqHVH4+B4TE9uLRjPCIS/U4LlKrLEdcUXAo
         ePIA==
X-Gm-Message-State: AB4q+uHmmzB27FEl763DKeIU56T48EEAqNa/6iT+NW4cDaBzg3PKWTPM
	LZlTCIERZ+hwi8v6SkW26OW0tJY9uvCAy9eolJUlB64iKR+K35fKy5xFP8YJ5YZc
X-Gm-Gg: AZFdTZfJSjbsLMimLV7lQZMUk4IiempkZ+YsfFHorYSuT4lLW9ncrBzPazGGK5pxJRz
	vhasx4fPtYTWf+PCVFmamwAr/XKrWmkoUjzju9nG6gb59JbyGt4i//Ezcnduf+tiOnbxedvpnLA
	1JWAiTxJhlhNzJP+H5sjqwhH2tA5jQjkW1Obhjf50WupZRjXSihyqEWX32QDslXfRDUTOMRPhnD
	YsGgjSryv8Y/RizdbM6y8rEv2HQBJei830tf+NQHMeKvjQ467VhQW36ykXhapbFcdubFEc0xmo3
	EDYw5ONe8Wn0iMUXksm/lfcXnv3zSGxHvKn7v8OD+zR5XgHDtJ5lVi0dBLlLzyiGZQFSFQmXcyD
	nQn/jssoiNYe2di4RH4GeSGBct6c5o/3gpBj0whnyv0s85Ydwu7mJre4LTOhCzYuvPweQ5gQuyh
	+xSx/9H0JycaCGtA+R1jwoHIRKWuM6sOriSVyrcSKVkYkx1ycmqCLePeT0RSXAKQiho16dNBlLs
	baA51C4stZrV/cq5+iIHxUuNZq+a2SOVODCDvLwPc+1SHdnftHszcXbazG+RfbeNly17BIJE0ks
	caE2hQqr0fWsaoyxiW8/WmkRyTS5gQRRw8XIRgXUXacx18FYGrAl4gQrrB/UgbJQXaOK31ouk81
	V2TF63rGIWqKgsZM+RgKwHQXyHm6DceeSPw3XL4mwO06a7bunbch2Mc8=
X-Received: by 2002:a05:6122:c99:b0:5f0:d45:476 with SMTP id 71dfb90a1353d-5f1800a7daamr3300220e0c.1.1797277658426;
        Mon, 14 Dec 2026 11:47:38 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2276501241.9.2026.12.14.11.47.37
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:47:38 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v19 2/3] Bluetooth: btintel: Add TOP silent reset hooks
Date: Mon, 14 Dec 2026 14:47:27 -0500
Message-ID: <20261214194728.1197352-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214194728.1197352-1-luiz.dentz@gmail.com>
References: <20261214194728.1197352-1-luiz.dentz@gmail.com>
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
Changes in v19:
- No changes.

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

