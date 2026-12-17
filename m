Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474816;
	b=yejWqP1E289c7E+adH3e3HJf+X02rFuuHzGvNOgKUat5puzeLGrSNukearaZ2GYx8Glg
	 VZRcQ9ZrB1btXeiede2cYP4S8Y+gk3Lki2XSrQ0jK8097RS4g2JU6cCbBX5Sc0+vdCieA
	 qe6Hcd4XiSo6M9RMNOIJaCSDDl/DegD6brrBBM+AKU3p+Ae0lZsS5wENYnDLilkS7hBt1
	 I84N4ooJzEAzrzozVXIRRAzI/GPWBu7J4fbpa9JNf2syvcYrNUFADnpWZivub0Jr7KAAO
	 Ga6z9OcosXIVl/8LjISfM0OiqDALuahcksb3dMmwYv2XCiaUh98/A2w/fAeqbqNnD7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0fS6xtyRJijp95m05z5D6NLX8hMjX3PyKFWdmMKuokY=;
	b=luH2WnnclIyT26vybA7/oXard34QTeyNTk9iB5HbzzOFvS84Iaj0C/FImphBM6k8IhZD
	 Hgr5sdnaLI1WMg8a8Wn/xWAa+BpuJKV++GLn6cUsz8W95MYcE4bX+FOSOdS1GCfggSX0/
	 aP0wCHAXT1zSACOIsljmGpP0LtyigOq4j/07lpJBLYlROOnktZxBLdtF5qcbm7Y8XZFDu
	 zIZc/SD8QAFwmI2R9XynPuX/Ohj1JVgUu9el78818hkbQueIQEB56DeYeRgehin03ALuT
	 RP2yUEtEPtQgNCj2BQCbbMlm4bxXyXVgWsLk8nf9O7gumUNVkDcyi+NGf7DK2FI4qYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gPnYpWTf;
	arc=none smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7226F606A327
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 02:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7226F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gPnYpWTf
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-99ac154431bso21628241.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 18:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474815; x=1798079615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0fS6xtyRJijp95m05z5D6NLX8hMjX3PyKFWdmMKuokY=;
        b=gPnYpWTfItUb3De5fyO/cb6DUORcYItBe4y/4hhCyN7/3VbFlETFZFvJEmtBX55M9e
         ps4jrE+ls4PWu7AFTNeUt8ByCN5ixziR+VQ+Q7tqoT2UZ378F6w06bdZ7jqjQHrG8F4I
         lqbmWjn6ZTu0JQr0fpeKbEqQ7UKpY9/stKrlSIdAr37CKlke5H9D+Vt/7W43+z2gtchg
         gaL0m+0JDIcrPZOHDreu/pCAUgokhc/PPCOdOcjzFAAco9XtRBV95sIun9BJUtztHu0w
         L8DnyfeonmAN6SZcpVVub3aD8l8o0usrnVFPQOxajTNZhNHDf+RUkw5gIp7phgXYsjnE
         AKrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474815; x=1798079615;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0fS6xtyRJijp95m05z5D6NLX8hMjX3PyKFWdmMKuokY=;
        b=o5+D+ihAMJgHMnBDhkAnFJ3AAVKUXJgfstwZCD33ixLUu5YNddnktu49cC3+5eSUtO
         d/sUFCUs73yI2SIR+RbtJSoqDZ5Ox9Ix+kmvYQrmFH7HrxJauqX1j750oryjCP49cwGr
         3IM4igvGqV52/gBRDslUDtgj8Omp57ChFLfLTCbauJmzqY00Ulphcs8on0v0n/fjV4bE
         rOza84qU1hWLEKcXP7JTGpebA2yLBlOBfl/24Dp3lgttjWGRtAaLIbkWFV0tPRNJo/fM
         tsTDucd8bj+dvgNZEXVLrQ0vMCK6zs4FtldY4G4veRx88g4LX1s2z1UXrGqhrW7pv/H5
         bGtg==
X-Gm-Message-State: AB4q+uFm801v8QpJ2hlc/NvhIbUtF2gSZkF52dvd0gFJfUas8lTYYFfa
	xms6IaRfIzGkIwJgi0sGkST0irEQqvjz1kNxJoT9Eg33QhSxqIx8sGMe2wXGWJ1+kjg=
X-Gm-Gg: AZFdTZffAxs4SEb5utJaDhSdC81f5GjWmwBLZsmFAi10bFP1eqlfpjBEcSTbGDrD/NM
	gob51QpilmsPJK77y65RIqbwfhNMSwD+7/M5Eo1Dyfg1XkxjKPC6C3l6/SiGxQV8KGwZ0QxByRv
	3Yo3tMX9TAqQCr6TD95g4Nv6gZ0SdqBt6fqs/VShtFBRz7ZcNAp7CRg9SwRiwcMEgKduAFkrJtO
	YYKqoX/OUl/yXWrqWdeskbVO1W9y3hYizN9wvRrQAV2V2FZRV4XTmkGq4FGrVXbLOO8e1T4Yh7q
	bi4qlym4pr4HjItGhR2h8fT/beJuQP3Dgt0yhy1xXuFL0coEGK9nj6RPWus/76Q6fYSBXxswFb5
	RWwFXap4nDqzNXKBxNKdkESlJVUXBG8ayHGqDhhqJX7nc8vsyv2rE612v5dKoTa5QXBQ276YUu/
	m+9vwYh82XyhFxwulxEoENPvEFx+9zzZhL1NCXmwrIDk6/gL3ccJ9QXlxOsx2p6RGZUGAC5BLkO
	nIwwGy3eQcmKGciLf65vBWkzsrfIC7MRtp7lF/TNLBPrbCkzCQ7qQXosKnivCrkDpdiWKLj6FqA
	rX0PjnodcdNRPrxZF68vFs2mSL3nHqowH4CCDtRn0yHBH2bjiA02543tt6AZFcUkD6tU4buBUpw
	sY8rxm27FDqK6sVNVVq6/JF+5vcxQ20JYYsS/Twmif9s4flncSqUXylisbfGt8Qud+oqgnRnaG8
	5X
X-Received: by 2002:a05:6102:5605:b0:7d6:864a:5523 with SMTP id ada2fe7eead31-7dd6c358cb7mr115213137.27.1797474815302;
        Wed, 16 Dec 2026 18:33:35 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc052e12dsm2242395137.2.2026.12.16.18.33.34
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:33:34 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v2 2/5] Bluetooth: btintel: Add TOP silent reset hooks
Date: Wed, 16 Dec 2026 21:33:18 -0500
Message-ID: <20261217023321.504760-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217023321.504760-1-luiz.dentz@gmail.com>
References: <20261217023321.504760-1-luiz.dentz@gmail.com>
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
Changes in v2:
- No code changes.

v1: https://lore.kernel.org/linux-bluetooth/20261216201026.345685-1-luiz.dentz@gmail.com/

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

