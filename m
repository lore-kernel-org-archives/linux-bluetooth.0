Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364802;
	b=RXKWvreQ4oyoO0pJD4bREBlTUiWcaOQhHxyq+lJEv/wNvYybwBJkAUZCWh4dGhjMRpzl
	 GZ6fPaU2d2ws1TRAWj+DgXHio62emvIGhL+dMrHNHNoN9iUAR1WLlnfG9oGRF+ChbwXDo
	 3wVoRsQL41cPRIZcOIacPOZaDc6631FPnNRJtu8Fx6yxebqYQ0ruI3m/I1FK1peF93pcs
	 cFEQZs2Tscl3eN3YEgi7uqkj55ghk/9KHLnS1s2qbKKUPX7xAW9CuvcM795E+PtfATSQB
	 JOebzf3bufKdE0DjrwEGJpHbd4U/d/Ym1fW8j6CJxV9ALTqd1PJWHluUagyr29Vg3LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MnNfrFPpy4mON1forgRS5PwsMxoNxZCqASAgwD8xwKQ=;
	b=nmdgZ9czebiH0nhw+fWs6zq1XLWEGp185QUbpIJWV+OtN4IzcS6ASn8hizCNWt6DbnS2
	 jrmNAOeGQAGwZYrsseVI9zUqY3P/59VEVCX3IDRlduFitLhx1Lo7m2rXalPQzHcQwDEQq
	 4BGBaTqB85M9YHr53YI9TvwWIkyttej0lAzY7BoE7K+5ZhglE2k5nVDglP87PNC2Vfcc9
	 3wFWdB2CObTfbGyUyGLLkOq2F6CNz+dz53IPWfPIckcrHwe4g5D22XGO9Tg2il4+Z8BVf
	 hFLhr8Dk6NRbA9lU1U+uTWoxkBPzu/xIp+b6LuuaZI3TIb1Ss9sac6+zIYtFIqsisyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I5zmIAR+;
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508E3606A33A
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 20:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 508E3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I5zmIAR+
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-99e81f5ec91so469045241.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 12:00:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797364801; x=1797969601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MnNfrFPpy4mON1forgRS5PwsMxoNxZCqASAgwD8xwKQ=;
        b=I5zmIAR+OkTVpalZmrAXrhXfEx2dTqxEcf8oSYOGptiGOD/OwP6MaDxnyHEJF70AiM
         YPqngb6XmcLZVx3Ac8vFtwAyqX3Jdda1L6fv/LwZll26hmbxlv/m22DE+rlbEFYQOAER
         u+4eAz58q64AQ75pdzumHPR5mtkKmpkN9c6x1m1S7RiQHq8dXuLPIKiv++dwXGpYdQh1
         XETHYWl8441SbzfnpHOiWwLKEuCO0Y5pQ+2c8IHERNWXtPARTUU5yKBelZaiPdlmvfgk
         TcMFlU2UsmakL6wiKtYgUxCfAQG03JbyVuKy6uB9C8e2t1C1DsaL/Dk2YnZb8hO92SoK
         Tb3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797364801; x=1797969601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MnNfrFPpy4mON1forgRS5PwsMxoNxZCqASAgwD8xwKQ=;
        b=epMgDjzo5z5A2zYPzAjqE5qZGqv6BCqRCDpQ2YGm/VsFHVWFAoW2ss2s16b5ar/Mhm
         pI6oOEgiTQSiMZx/ypQi21guHL3BGUQzlSEOsebjyrPiPjYU0J6R4HjUnr5PfFjD5VIk
         6n0Md2rXgQJqlTjetkkvGmoLJ8glThsYIYOaZID8uOeZkZdN0cf7k52Bx+7jeURnEV33
         OpDTrO5jC42S9iKA0TjlQOVW4zQ4ymzXv+FCMk0CRAHB1uLZ1BXj1JryMANrc4e8ZoiT
         NZt7Ts0us1inGQ75ZpOGGFD57iT9+H9hd2Pw/IsmR19N7YePMA+iXpz1O3H5HUX+fLx0
         f/PA==
X-Gm-Message-State: AB4q+uEOeRW8eiSzWYIPWEkroCd48+JTu9lwiM9Xfm9PHHSLUNijPfeN
	kApCi4Gri+8/EofbiTm4+D4lxNii969vNJ4gsSiBRLhhH3/GQlY0m0/4TgI/iGmMzUU=
X-Gm-Gg: AZFdTZdluObs3DME1vYup8gqBaaRVwSET3ROdGzvFU71yE7VSKayRu0IKS67Y+74y6F
	2ZtJh0eaudhz10tWwS7b/9Q+lmyzCTkWphjoTA4LwL+56ssDXxVovYyUFm7gyIN1JyBmMIxdejK
	33WTci4VCw35mBSTrKz6OQNq07u5MLoDFfFoXg186NO1Y6g8NyR7tKhkM3cGjRO5n40nrep5ghw
	pzCefzry/Ccdk7Mrrpn/06A62xeOJqduuEIGWdn7mN1UjwRfQq1jwZAualsLS/NV3Fh6PN8PK8X
	S8iV2kjfMU2KZT1mqsnMVJYXv5X6i+d5ayZP5c/KEnHNA3ClZxOzki5U6QbIC0xEA6jy1dMJn69
	OB8qdK5/1ZMIuhgf+Nqy8UTrJXeIWinQM/NrkIDxs8ygfizkcALrJYSY1Pw1tl/qD6gd/oqXov6
	awBjh92HNWa/lqzjNukg30kl7xnT6/i2aYNDuNe5Zyg36L3Zxso17SvTwGKmC0Nm2ObA/VN19Y6
	ORlBQFMAI7EnNheBHsy640PMQAZkt+7TAG7o3MAWnZ9IWE3i2yZBsa1mp26ykGrYy8Avi6padoO
	UR6LHbGTTsPgHJG6NLFSsNl+mHn6oiszgfOP/DUB4Kb9U0cn80A93iu8xLLkZB3t/HmE9YctaZu
	R8lfI59SihTzycYfG89jDfcZeb3iGk25rNe0KhizXfyCSYvxcgXBqgr4=
X-Received: by 2002:a05:6102:3c91:b0:7db:2005:4c17 with SMTP id ada2fe7eead31-7dbd2647285mr16926137.31.1797364801264;
        Tue, 15 Dec 2026 12:00:01 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1701adaf4sm1043958241.5.2026.12.15.12.00.00
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:00:00 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v25 3/4] Bluetooth: btintel: Add TOP silent reset hooks
Date: Tue, 15 Dec 2026 14:59:50 -0500
Message-ID: <20261215195951.1784582-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215195951.1784582-1-luiz.dentz@gmail.com>
References: <20261215195951.1784582-1-luiz.dentz@gmail.com>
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
Changes in v25:
- No changes.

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

