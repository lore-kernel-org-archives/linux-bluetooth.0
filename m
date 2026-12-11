Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016544;
	b=27OYKEUtcBUqgmb2EbHYXvpZLUApPOzRDAm82RmMPlgfnHcl4ovocLyu0yE6apfA2A5F
	 nqoLGqo6jxeYcoGXeB7tuVwvscPcCDLS8pFSS6467NGMOyU1/qKjIFieZTV0FbEKCTWgC
	 FtmGOL0AJZv/dvVH/AVMrQ3OTvsddwKhzuMhLtdfc+IFTAS7QPWhG+E3xbQKw6fjLLcr8
	 6zgmO6MkPjVjdMYO9fc06KD1xGeW35UOPOT/lsaiBDh1H4CVIlgLxNzx/o/I1Ka5jleAt
	 w7YgFmhEBYy4HOpWe8ltptlmgxat95COS35JrThn+KTxO21DkYdQYABgvJVnY36y98g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YHV3s+T+S+VShxXOrrNIeSyM4S1AfmZM4ayMPooM5B4=;
	b=oV2YWNXdvXkQgT2PNcrwdX4l0mBFBcxoNC7Kzw+rVnEzM49ExLtqOdcM017ZDXYblj1r
	 li9hjhxO6uVrXYOExzoTNsHV66khHTNFI0jC8ouHfhoenFoRtfC9tlZnloRnQvR8ezaJy
	 z2GUMC3pM7Yc56KtnyOEe+t3CEpSzbSBs+unCoF6E7uscDM6SiQMQR6rWDA7qC0HCEoda
	 4a7OAgWldwkojeAjPZX+3wbxcPXaj+FjBJMDyU0tY7POZPwTdGTfrgeCpjAQbHMcST5c4
	 2G7LrtIoVpuRudyk1/djiA+MnowEq107gXTpcWsOI8zUCPHDvlb/hYi6jU5IIvCmoqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOANsGJF;
	arc=none smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B05606A31D
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 19:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31B05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOANsGJF
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f0394b923aso721697e0c.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 11:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797016543; x=1797621343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YHV3s+T+S+VShxXOrrNIeSyM4S1AfmZM4ayMPooM5B4=;
        b=nOANsGJFmh03wPYqckQMgv5WNWJzPMs8e1ogrWFJaZPD5VJ9qRE1QnG1oJ0mM4RpN0
         Y6w299usL5D+LQCmYW0KRQ6zdmDBjSXVQbUzyjHhm807ICcINPpiKorfOklvZv9NDHk/
         c2BXAJfrvrs79w0AVG4TeW5okQf0n4cWipuAC0R+rhcZrmYx/+qkdKRCpUk8dd700akN
         ktapFW7EMZhyZTfE7FMzJyvwqwrqONOAlGHtajCx/OBIEczbWW/+lB03UYrkjTUA+ecx
         UVmpCJxLhDljg24dDBMtJfoUCsoEh5YaBQCVBWcF3SA9q7OIHSLLmdd4+GUQidP47D7Y
         eRyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016543; x=1797621343;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YHV3s+T+S+VShxXOrrNIeSyM4S1AfmZM4ayMPooM5B4=;
        b=JTNZIdrcDLBXBOGqpczogoY8/1QbJ/ck15RR01oyQvIDk8Tf/Ay6avUNEMSVw85rjj
         eTJknt5bc2KMd2nYlP0gxPREgKBAkl4uUnP3KxAkAuN/J6TQ+ZC+v/dkIfjwgzHIe16L
         xP4CuthEMNuglKgMQjDLRHKjouaDPm7WJ4HYG1LEY+6N7r8krvw3xEsglqtfrswtOybB
         IK4XJg5oowH1AEmFohdZeW6Ib/1zbNHVrl5K9B1XKhP5GtEdhd0Qqm3T1kTW7KC8+XQU
         y/vth6cFisiAV2CH/K8G4FWS5CrRaSXQlukwzsNR+xs0Og15t51gzCsm5lqE3L27iM3S
         J9GA==
X-Gm-Message-State: AB4q+uHhGEBDM9TKZDVj3fe60iK9MGyR1ZACfugROEWBlA6gu2hUo1eX
	RlhcqMxZ2BzcjrAXufJOykOZ2/nkeMWceaB2vNjwkLxcb8oqL80jZY7JTTUCgQEF
X-Gm-Gg: AZFdTZctL7kVXLTLlI0IpuWxqmkSiMGguH56CPxWd6FUb5CUNHLRYFpMjJDem+OawHF
	suRAotBCuIjsQfY1FcKhMRwgOiM/PlJqpvZdW00+ZjA5GHpcVrmzTJuOlUO9/JW4h62FciGP2Cp
	XhEZ+lU6kUoeEYtLWEzXYcTSZbFODxi70Ml1VvBILpOA6soyAo16fg2vKDtQtCNDN9NEwNVf3eO
	EcxPC+EOHmiCAkQ4+TQnAwC7PjEbI3dULiyB9K17S2dJXSUM8NCP7GcTaghO9BPLf3bhc30PMMZ
	DAUqk4gIK2A/4iVNiciA0Zfp6wdYshKPqoP8bBMp+28BF/J7Fgg171hf1Xdz/UjrCFLv9Pmhaze
	5U3dH1OwLtooBtgDBCtEnIwfrqEV60Cwta9cP8J1KgtTzmvPEn1e17WsRwPglrzsywe4qa1K4LB
	+8Akxc3fUhFxhWrnjdk0XoKSBoNel1Vf4L/Ssrio0pLvM3I3mDrDfHsrvIy8DCbWoPIHSX13HbZ
	DxozsOIvA7vfQVvYNjsXjPKR859TofoC52ypB0n8s4RyZkANu9Hs4BIL6CO0F4CeKo9IVvpwqpS
	Qwb4EjIwyADWUQ6wg6dUbJ8bpCdVv7NI+q1lNS9Jl7aumfxB3aSmCugFvRJsw3yUhvfFTZ85eOn
	QJWTB1N1rhVaQjTGRoMyFUGYA9LsR290jVWPx/LuiMSMWFVh+nbhQ+U31au/u8fEMpTb0m56zCk
	zw
X-Received: by 2002:a05:6122:2219:b0:5ea:d03c:f0cb with SMTP id 71dfb90a1353d-5f06734320bmr3450084e0c.0.1797016542954;
        Fri, 11 Dec 2026 11:15:42 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17c4cc38csm69054e0c.6.2026.12.11.11.15.42
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:15:42 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v12 2/3] Bluetooth: btintel: Add TOP silent reset hooks
Date: Fri, 11 Dec 2026 14:15:32 -0500
Message-ID: <20261211191533.14764-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211191533.14764-1-luiz.dentz@gmail.com>
References: <20261211191533.14764-1-luiz.dentz@gmail.com>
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
---
Changes in v12:
- No changes.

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

