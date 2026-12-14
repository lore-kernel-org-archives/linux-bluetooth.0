Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275242;
	b=RsUc6o83J6qphFV4WLA4f/wKMKASUMrzoJZ11Z948SerixKlTP53WxxhiRQycxcOcqeF
	 E7jGbzFxZ5359Jcm3u9VGRZCt8pvQ9VDTtsLkqzjOo29oXWboltf4vpns0mYcJZFlsq7T
	 DYER2DqUh83VdJcQLp12XcvuJu19tKQ6T7XvfqEiPFYtIMJPwZs9VtC3J0IC+vw0mlSN7
	 vzcZDr7NlHoLvzF/UVx/gMDzLuRWbfY7k+V19xTgho9+peZkX6MZ8cGKUWWFJtEvvx+bj
	 nTrNhb8PFS91Cx2EdTIFRv1k7b5DYkDVVR0F3vhayPvcE5wyXuCNS9tgQ65WC8vXSwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cJvydkpRjUuymo/pZ7Tu3vvbEwyzeG3fDVDr3VBWcq4=;
	b=ZaaQJPFS0E4d2p4jCvGATaTnw7AIpmAcGx2TaECO2h+bS8/U0pVGgZ/Y28A09x3+na5n
	 FStEycWZh0xz2+pmdYmYVYcLrAqWrAMBTKHXXMYTCuYccNgZwwETR59YdqJ/o80VSfSTD
	 ZidqXgucP4GijczXHT+6Y4MvJsbrm1mTil9Os+5Jq2bdlwGwcDhmm7RYKM2ywxfqpPEAT
	 1F4z47mStiZabz0axQ24IQ78txFo7a/RnT+uC9JTzHyYlI9cyz0v0/m+3cPsaZyK2/XY+
	 6PrWhOlR/JkgTMUDaYG7MyTbHWSc6ELO3idB7YfomDV6AihrTEXEUv6FUaVfsX8Cejg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RdF3/S4k";
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29644606A32C
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 19:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29644606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RdF3/S4k
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f16faa8f51so1489482e0c.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275241; x=1797880041; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cJvydkpRjUuymo/pZ7Tu3vvbEwyzeG3fDVDr3VBWcq4=;
        b=RdF3/S4k+HTDNMebI1U/bg4EZUMoSs5KXvQ9Me+m5QYbuc5csu/aYTfNhgbmqEY4ZH
         fe9SScqTBQXskQ2dqP7+4m5XiUaaixQb7OI46Zusf874QQge9dujWU9XG6lWx63iaXlZ
         XJireZIwY71+7iNaKoQGEq/RrHbmLQsw25QKMCMYEbQwa703RyKR0BR4Hut/cHb08wAU
         18ZwVC/giodqF8F8Nftc0yEdwj07uXphrCBdIcKAMziDF5JPjFtxUaEqKbwXiIQ7HW6A
         CBeAA3x2OkTIJu4l8lWQxJI9R8gnv+lhZgByUH/RVGAz/dPwY/FN5k3PcWc9dxj9ZKTq
         eyDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275241; x=1797880041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cJvydkpRjUuymo/pZ7Tu3vvbEwyzeG3fDVDr3VBWcq4=;
        b=o0sBLPz1EL14ehrGiHv1QknIns8xCWOBL7aiA1YQOwJ/El80Gu2sBRdzxQTszh1LUO
         hTxVt8xm0QB6GyFm/+4gtSjBSqYakGiSDVTUaeoDxRbUNSij/JX6nfp+WyCStmSJSAfN
         6VMipQTqm5U2YEwRLX/gMPh2mtrl4T7yJmCn/Oqt3GK16Q3ygb0dVMRMha5gARNZGOqT
         mWufOqW4lYRprEmsuwGR7v6jCV2jxp5DGVXJG9ubqg4dV7xW/N//35jvgvB2zAaOMsbz
         VQa+ErjWMiVuxrBZy9ZEPnsPdx9fLWyrA6jxcnpHA+52+WlAmEExG3IjirtrXA/wTg3S
         lFMg==
X-Gm-Message-State: AB4q+uEOOn/AlBmJcO2sOGthIkNaeYam1gyb0P9+7foydDM55DDjpLvP
	iVL0zik+sbvpVrRqpyOPS7kroYEJ4fI4ARzpJ2QQyxKwuK5Hx5DW8k2gNPbXg+Yg
X-Gm-Gg: AZFdTZfECxmSHVewhNLuQI9zwVB4XXLoY1pXHhio/FKpwtOfPuUsdFWqUSZngxkTeXp
	+/fSM3R3HNoiroAKfjIPr4fHDQW3gw1KmKqEoRQXa482xiQw1xshcL27vEuK9wSR7WOSncZUS1S
	BIkLXhwcv8XOXx6VrN/4u4QK7Enxy56jAOxLAf4xE0T/4knVBq1MY6I/Jpwm1LQd/lnDXSMqTdW
	UBotFJds/emrRCsNWsx2GFM6Gb4Kr0N0tWZZGK41jdrOB90MB8bvixqafqsBCEgfdt3Pk9rBstP
	iszzGc8j4Khh3L+CpGEOn93yMXplEOPpTOOs0WJz7RFdpDZ8Df36vNkQGYnG4OGbGjY7xu64QSp
	OiOH76YDXUEwNj4jilCzaD7E50JBiWVWEHBgcBKvgX28D0nrpU3KQtff59ThEkrEFNctnPgF34Y
	8JoxdZDLRZgdR50I08BYCkuIbPQ0M+Bs+igzQyIGdnmB+TxbThBgDQDEEequVTqI8EvGIHfoqIo
	pLxyTbOaE4fN9mX26KNH2v21GbI/0epm220QVcB7CWTs6ZiQZEuFeR6mVlJvc0oA/CvECjVgNp1
	qsI75xqRjSkKDbKKqiSRJnP2FmszTN1YoRiWMu0w2/ResFfD/g2Fv4OSSRaeFKSHDq5Vhe5aBDr
	E0/NAE5czYrZO4hOmGU3Pf2OrwCcnUZELZQAfZL/5PhHZfXwRRZt0GEU=
X-Received: by 2002:a05:6122:8c8a:b0:5f0:4697:f503 with SMTP id 71dfb90a1353d-5f17eac30bfmr4647789e0c.19.1797275239566;
        Mon, 14 Dec 2026 11:07:19 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17de72651sm1940496e0c.1.2026.12.14.11.07.19
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:07:19 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v18 2/3] Bluetooth: btintel: Add TOP silent reset hooks
Date: Mon, 14 Dec 2026 14:07:09 -0500
Message-ID: <20261214190710.1154296-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214190710.1154296-1-luiz.dentz@gmail.com>
References: <20261214190710.1154296-1-luiz.dentz@gmail.com>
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
Changes in v18:
- Require the bootloader for TOP reset. Fall back to PLDR for IML,
  operational firmware and unknown image types.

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

