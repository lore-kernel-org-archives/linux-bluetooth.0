Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272065;
	b=YdUK83Pynrc7FzvPXbTv0pDjHL6BXqdHEwiWjjNAOXniGS5bucg3E63DtN7fkdkafP18
	 gnUiJEGUaYdGA71ZZieFYQ4ODgBaK0lVaAeGziRJqXA9bVjyaFpZkUqrsQ0x79Xg95+NF
	 zn6mrSPWUxqlp6x8PF/kUUJ0hQGzs3tzh9I7erbIUiOYMErphqEuV3HynrzFXpm9cyuXq
	 34vv0Ma9tB00AcqoevW8aBJxLFxs3ETUdGV8zkjGPGwSlHbolIuugRNpSRzVrr0rq112c
	 l9EmULcsk8jAzAH6OxOUIrCpALhf97LG21osJ2iwG7OGGgoshAvMF5gyv6qzMzuRrng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=roagg0ZbPIPBsUZAq4ZBjWaRK8/Uub77uWXm3C82I/w=;
	b=dNGtsjtw41BqvPws78xZkmplQlHMVX/SK4cOD8/aAXW6wu2KqlN/EHSkH+o+xd0O4iBN
	 p3s/djTf0OxVt+hzD98NTTjjLc0G/N2ZadOmG+vePfSRiCYQIl1fSYhexo6w+CMOA07kC
	 lvNQBIY4vIBW4+L15p1H18w6/oqaOovrEzs6CTRx26AlekSJuS1JIiaq+4HYXJLSvaILS
	 kzc1u8vLM3haBlFJUjjoFJAbFrSfpxJJLxRI1CWeWuArAxp0dDIBtrqRWRv7VvFY0B8lL
	 mBEOCpu1Ua+zNHL5MIcBSMB195WEP8labAtzBP/0MiYb5qYkkGAEpmxjYQYAc0wD8iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZLG3loTC;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64CE3606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 18:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64CE3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZLG3loTC
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f02470d653so1087551e0c.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 10:14:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272064; x=1797876864; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=roagg0ZbPIPBsUZAq4ZBjWaRK8/Uub77uWXm3C82I/w=;
        b=ZLG3loTCIoBkhxOGCP/Z2bP445Y9xsWm7R9+gH4kAYLGyRjCiFU//YnO1CbefHHdTG
         D1m8TAKvrYqRHhMustGBkItCj99hjRMjFvYg9ki4w2/WjWsZBqM40bZYFsyIVwnon86c
         TsxBXXmKaVAwDfpKb4xlRiCpBoTogf1Wqnp9nNCfQtmCxSMxPEPIuFEf+/evYoRM91vL
         kFI5r+zCWBkP+Q7HgB/JLnykD06KpbOHVXMb9M/LhKfb0m0zEzfK2EfSyeuEPoJecwVa
         6JZUcL/wY+vXcJ2jFMNWaWsyY30Osn5NU+aUb/e3huA4pktN8SGUarS1gU4VEGTeEEP7
         tpnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272064; x=1797876864;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=roagg0ZbPIPBsUZAq4ZBjWaRK8/Uub77uWXm3C82I/w=;
        b=CoHFU60yvs2I2W5NzXkjkjBuyOSbsu9TlTEMPTxnzyqdepzE06+wkD3mzXcbQl4Orb
         8T8xp3D+ERWIsMEXxuBIaHPJsL6aYLDUEIOeRlc2sqaRzPuaL3WGm3oZrSoEbaxRoJbP
         kdrsyq1yGv823JycA56XSV65+VUjQZ6Umsv8p57OgX//k4wxlGxqiiR0G/o8fM3TtKLM
         hGbok14FkArFBiQqUSOpJMn2biftXT/LZXKQxtUGKRJsRxrVP8AynCiAKhnSPBjIt58U
         ptirojiTjvkaYPjmUtFCD4HiD63xjQEoIE0AsTewUj5IdsblqmRgVu7C4b26UjjO6Zeu
         R7Yw==
X-Gm-Message-State: AB4q+uEJZiV8KgXaQ/LEAHv9c5MaA+5VcS5LubULROeUg1ZcV3+/tBsw
	Bu8KTuuV3Fe2MUnOSUYKBWzh93lnknudUmrybjJGavgZlLGjO4Dp/oAczWTIRegB
X-Gm-Gg: AZFdTZdiy2R67v8fzi49v28O0HVIm9ktQ9Ma6AOaHfWAoaji+LgkPn1mYBInQQL9ya/
	auu5eSgzkCpGUjxEAEmDYQBF/oeDp5QnJ5rX9kqEtBY3QD13fHC9DEFlXP1tAzH7MgJMA/I05wF
	0vq4YjcKyyPD5OBsQaBA+VlmZkqNP3wFM7l50flQVYU7TFrszY3YCVHoi3oejuU4CRT35VxsC7G
	f80i+Wnvh/4oZrV/2b7BzX9puCxc1yMpA5P7cpm4mdUzgJbrXKEg7NEQ1yd6mDtxtcUx4FkGmm5
	yh/OIraaJExgYZ4lExR0Vljr20evzjMxXE93RROyUrHtpaXYp64MojMd1yDVoUAAnOspSU17Vec
	9y23+OddAJQrc/mWonmJWyUnJ/lWaq2GflZJ831oCTYH3syyYpHvGP24ec0W6xp1/tAgoKVmtye
	/jC+aQI/SSvOUd4vtMVswhVYyjKWXQgm7MKMbrAfxV6cf8XACyygVw7NsxIxuVD9q+ddGxCumio
	ssSmCUbhFE7woUojfUoULWspW4sfTxFh/Z2Z3se6oYPUEofEhNATZUp4ltrwpe/Z6c+LpjONhdk
	m5TKqCIXb9Wz5a3Qh9KF4GmTQ5O0XUpPeHjq6bzeq0pXb5ldpebi3xD9XarvbcsqlGE9dOhdWLa
	5f3+StEF/gHVI73Vr7jsz6Yg/Ax1CC8JO2zsIjzEIXZPT+frjRP8E0CeAXRzChBGKx2HsJ53VuG
	EH
X-Received: by 2002:a05:6122:8b14:b0:5f0:452a:7a1d with SMTP id 71dfb90a1353d-5f180228eccmr3323514e0c.14.1797272064307;
        Mon, 14 Dec 2026 10:14:24 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17de72640sm1918847e0c.2.2026.12.14.10.14.23
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:14:23 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v17 2/3] Bluetooth: btintel: Add TOP silent reset hooks
Date: Mon, 14 Dec 2026 13:14:12 -0500
Message-ID: <20261214181413.1116836-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214181413.1116836-1-luiz.dentz@gmail.com>
References: <20261214181413.1116836-1-luiz.dentz@gmail.com>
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
Changes in v17:
- No changes.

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

