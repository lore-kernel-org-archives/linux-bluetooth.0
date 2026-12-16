Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430956;
	b=ZBkVmJ8NYM7H+VHBUxA0JEjmh3ctSHoEWvIYn0odDCoa3pS5wCwEkhIMOfamb1JX48Zn
	 n66gvxZ5SPdOPpXf//V2igiV4f2sdGRGd0tCyr3BRYnSaiGPuJLK8liOleIm5ymiZW6PI
	 Bic5+A1UqVKp+euNj996+knE7Uh5ybayVhSgVwI4TNnKKUzgx4XI+bidmfaqkSj7gT2BT
	 2pqPVLOCjFOWNfRjNqyKmh/+tq/RFPbUhITQ1RqN7uMIVpu1ORqJ4IhEnIfTXZQgIwTSz
	 KrCZIHnYp2S7f/u1M++GNiEKVjOHgnGOa4wN40W5nUgcimDZAD/Vfsx8XACSjEQxFoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dfPrYOPVEPLcTaFERmhmP1EVtjFqSJBEydq6J7Qco+E=;
	b=Z1IZIiSxWJ/3SkaYJAmPqiGgjM9pyczaVsE51p1iRsqMKL4pj0oCgdWkgBiQPUezge9m
	 vSN1D4OGCboKwUAp3Es1mIhzLNnUdYdzQzZ2TdQQ6M5siriHh/P5Vh5Jlz0z0+SoSAFpU
	 9IMRfBfHZtr48uvVFQRFqVnT9VBTt6UdU2P6UWneg/flWMQONjs93QTA10G0WIXwfIaq7
	 RMJOPjidWms1SHlA8BlrC9mXWRlWXUxrsWceKll7y6n29rB9FtZWlm9lrHzUbRlgQSSoL
	 7DXQgwyFGIBSa2E9/0eKk0w7KLcTypdv0V09SV2DLvxxQVf1SdhaLyny/as9fYBtoHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kDSx3/f1";
	arc=none smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 150DD606A32D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 14:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 150DD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDSx3/f1
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f16faa8f51so974173e0c.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 06:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430955; x=1798035755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dfPrYOPVEPLcTaFERmhmP1EVtjFqSJBEydq6J7Qco+E=;
        b=kDSx3/f1CplI7kCAXt7UNrnH8fb3yTulwGU/JXmeswpvy4LpfRmlubG+kTLAvyIwKx
         5zknvB67b6tDK0SSKzkBCcf+lopKdMWvn13y2zIo4GnlnF7gy5dzDSKX5+nw54bWgsCU
         HnQiadJCD1raFVMfaX39nazEZSE3RjZ6cqe61WTqIlq9t9wY+5cGi4ukb9W4zybWh/1P
         mc/PpjnpLEjOiiIyQ/fRyBfSPKEtOwNW4j/7m8obLYR7dEVJry66JQYFZpalXYCW/hA4
         Kq43iyzidfVu22jYcA9ScuPYe5658Au73rHm5abZU7s5bcv0/Tkej867YwWpOlUAQ2i7
         mpIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430955; x=1798035755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dfPrYOPVEPLcTaFERmhmP1EVtjFqSJBEydq6J7Qco+E=;
        b=05jKS5HxLXf4C4+JZasPwa0uICgyVW04AULLBeXccWVBFzZoAXQub4+9NLCGg/o+Jl
         Uv99Xg2yy6Bep05hZsja5GJoENrFXsc2NyLcXHiqP2MI/zlu9sAsGNFdEWuS3VSt85nK
         /DXSIwHaiU0z1vHUskil3chETjFcW5+TIkwmJTqv+3Ulc4C98RkDUnViQBynJb4ZFsbt
         kkJp3XNMa6UAaHXumZUNJ3rO/fxvfSSx5qL3byCnqi0nq5fiDTnN2qbqs9qfXNNzTqxo
         nAKUCvZmSA4iFr45AMY3mmoPS11lMVoHTKpk1xU2vioCpd5UNAcRPn8Ih/2v0OSvvcIL
         nopg==
X-Gm-Message-State: AB4q+uFfSAf/GVc1n4CzqTTHu7crmB385Up6qPKmQpER8LfjpjLn48+F
	WppH/gBbdJfufhR8V+BzYZsRf2Q3RaZSCCA2b4hK7BBg0fmUt1xmC4ntmx0ziCSA
X-Gm-Gg: AZFdTZcYQbSHsP3+ok4cEXV+NQJwc+aIjlt3qzeLdF89U2++tLRKQihNIvu6ETv5PTn
	L2E9UM/sxiQ6YoQ3B+BKgCJsWcS+KtvtsMHQEBOaUGZGPnC8PLs3iYOuA+IFPLP9QRl91/Nb4Bz
	0QEtwD7YzzXG59WK9/Vf5WYt5HagRQXjMd9z2C2xk9GZQNA5Aa6qfevwG0lnSEAoD3Ltu2vfU/L
	H2THdYGSlxP2+7IQw+0HfAE40ppzxbHxR9/UApkew004irhXaizgmIJMqBU+qNETmfF2v/j66rz
	Ny3Xn5IbLTHtXXJHasgh8h/ivjAiN+2p4dTxq0G+M0Qbvwe7LhT1fBjeSpdx+tAMHNef1yMtwzP
	fLn4C3MOlvQwOOrjev4xztoBqTliUcvA9y8gTVrvxqHhTZZITXmF7L3TvCxIfYse/zuE5iiQP4f
	mJj5+IFVbdi5X7Jo+Q42aEHpLownuqQ+xBaIzss5nx2wt3LJqBHNDCL23FYNO/yOh3CZCLEViyl
	5fq2drWSHKxEJSBjYtCL8iekBeG1RbpvhnSGMF/04fiw9ci66o09HlNddJayR4nq7Nsm17KwY7Z
	jq7rFm3oXTbMBTlngsLC/E/nYSWd0K8gDdpVFLwj2MWFtEQPJV45oYu87towybxx+k0NM5EUSQF
	V6euIg1kx4plc/FVf+gm9yRNrZG22DWbhqfXSsyBlz9BNMM+E4BGtIZcI3d+ZiCOo/F/XISt80K
	k24A==
X-Received: by 2002:a05:6122:1829:b0:5f1:9cbd:b79a with SMTP id 71dfb90a1353d-5f1ab6c8d92mr1665509e0c.20.1797430954943;
        Wed, 16 Dec 2026 06:22:34 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1701e8c71sm1718303241.11.2026.12.16.06.22.34
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:22:34 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v26 3/4] Bluetooth: btintel: Add TOP silent reset hooks
Date: Wed, 16 Dec 2026 09:22:25 -0500
Message-ID: <20261216142226.12473-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216142226.12473-1-luiz.dentz@gmail.com>
References: <20261216142226.12473-1-luiz.dentz@gmail.com>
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
Changes in v26:
- No changes.

v25: https://lore.kernel.org/linux-bluetooth/20261215195951.1784582-1-luiz.dentz@gmail.com/
v24: https://lore.kernel.org/linux-bluetooth/20261215182458.1743156-1-luiz.dentz@gmail.com/
v23: https://lore.kernel.org/linux-bluetooth/20261215175812.1677267-1-luiz.dentz@gmail.com/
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

