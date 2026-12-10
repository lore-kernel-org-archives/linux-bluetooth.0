Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931904;
	b=syqp9eU11jSkVF4v90f9SMzAkGiWlpfwj4sGzrdxk4yw1lykcmjW2ZGN+D2+k7vjWwCW
	 WIfR9Zu46oaIFllgfpdIeaZRZVljd2U0PYsa+b6IOrjNAsRceLt2ic5JrdaHmxPeoPQMD
	 Tbe845+q8z+CaPg8DR7a3fl8SBy49DOBnhGjSSPD+JKtiUqnD6NJBCfE1Uu+2YtTpT5Tv
	 6qYaTAwZvFdj+cLAQr3N4TxLzwuClW4ineL0RCS4OYxKGqqKeX8n0AIw7J5OPk7TBhaAV
	 snvhotp8MFFROrR8jrCZyCSylWyxT1MWFQLFJe+LY11VUf0msUtXUk5L8FD+kTjqBVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=w2gjld7CSTw8w1rLN2dy6YFGMEM6cWKTO4GegLDD1zk=;
	b=qG79QFv9WErX0RjbxX/uE3gDzZPUo3ckspK41kl4jNb2ssVnONHHaGWAjVCzt8qPmM7i
	 +GmIjHNwqQw0AMrScwvfAJ8oeM9mXIAPyn+hRPdNxtSpIZVqqFZ2dqhOWyVLPBwBtanfx
	 lH7TFyBLt/7I/ZjxW23Yqa3Cel9ymrGDlKVYmpsv64UuxEbW37o+mPCY3BP/tapcJSy0+
	 Dc2l1GOQl+Yh6G8zKVpSRjU8xk8D9AN8LjUH0BteQWahZqcZTo9UN6Zi6bEgFsBOBiD3V
	 9Rh+Gy7NibHuYdWtzTwFHjKjg3CPE37n82V4BhTeRmR7+I/4lYuHad7Uy0Ir8QgUSJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FL/hT6m0";
	arc=none smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B83606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 19:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18B83606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FL/hT6m0
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-99e1408dc59so45317241.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 11:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931903; x=1797536703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w2gjld7CSTw8w1rLN2dy6YFGMEM6cWKTO4GegLDD1zk=;
        b=FL/hT6m0LzmmBfWzg3ApUANS2wShlGmiOLUEhr2JdbvoSjFwj1ozODc5TSoeO2ePAY
         I0vNUxe/17PZz0dj3SSF/92Cxex+rl15qm5iKNVP1VHWa1NA70dk79dBxXiM7MrixhjJ
         RZm1bJBFQjvIzWUV5kBRPHDzX/Wm75EpFwYcTm6GGj9Revitd/R1X8MyXRjwdi4SHNoc
         CitYkRHPGtZ76XJUPMT1fpfA26A3bXv2ONxLsmjgBAc5+ej4VkxQB8bLVdlyq+bU5nU3
         tnDPRM1ksBcv8ncBuMInL08t+VLYZkOVZtvRSZNw4KoiZb1NsBfpqQcpN/AodGulZmW6
         hfaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931903; x=1797536703;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=w2gjld7CSTw8w1rLN2dy6YFGMEM6cWKTO4GegLDD1zk=;
        b=eshUE8cebc8tye2MfJS3wRXYmVY3PmkirLno02bTDZaQVB5H5MaRHqACRH+mfCokBs
         4s1gBy9KdM+rpq8IP1c1ZI1sRYHyxXOSJqRF2YZrccuNhNFLSaQ3gB7JY6vZpm4AREtq
         rnxsueuEKU47e62sFCjE8kOLlOif6lLmcO+GAkBJhEcV3NQO3bdDy+SASnGvm74+vKHQ
         07ocHDzDxzj2cD24fUdNqNYTqRl4eh7uQQrkj8XwkUp3bloViry+kHs5/KNeEZby3nHV
         0HHcnHgsQ0GZnsFJbaT3wsxoTYeUZ7Q0cOSxPsW6e9oz7BJY0y5wGaEpwghf7ABDEUPI
         lzVQ==
X-Gm-Message-State: AB4q+uEjAXsvkMXLjfOEavNDb3+DVDfQ9tiybx6F2N8vZLuoJarVVYEF
	HT+NWaAnTkAo8GkZDInFSil95OyF1STICr0ySYKS8E1DbTpJs8/EPJeeSnYb4g/Q
X-Gm-Gg: AZFdTZfJjK/Zh1JCNgpbpHn7yv/DgGZE3OKtJM41kiO+7Suk10wqhEM0yzn0zAv/R34
	i8yVkwgMUa7/NtL1YIEfS54vyncCYHyfcpC8svAsbeaFCa35Qv1L4i4ue8cnkWtCp6xTQm0uwyn
	CKQT07wYrVRSeI0kBk8OWNv7BWCfPbDBUccdAQuTFhtuTvWXuFo5sYg0W9HU+c/u+N9wp+57NO1
	HXfKSQ8QHUYA9CQRC6wk5mFub+9fnJyiIvn/AtaRThbp9zQ9d8fw/bwHuarrR1Pb/OqQx/80TuB
	9R3jDHRjrVRS0hu79uJwpRLAAlmCCYJxogLMgY4t4lFaZ6UJSe3RzpH6c6g42hHgejLiKB+qYc9
	L2xeWbGqJHNBDn2Fy/CXI1c4H8JN/FL4GR/yDi4YYAwxvCNmaZKvl7KCdAcRrlH7JEaz4PBRWOW
	5FHTehXZexcLGMFQjNXmndtSwHrdS6nkM+5fINKjD6FrKwvvesldSvpvmdQspAdn0o4tCILaDiB
	HHkjoV6vmotpmz+lMGvh9MwS7Uf2bfFFzEnsgJgOYJ3ouGKNBllRgbdDNgVfG7SDJGc/M+PiovS
	ZPEcL8kloMmLZLhz1gLHvSehHD+G39ZJ0NNNSGxK+chwWKLs8Fpw0c1EPuMmtSLsq+RA1zwM2yh
	M251aSZzdGifR3g5/nYGHKvb6zc+wMD8nZ3+Eicg3sQWgpDcgcltV+Fk=
X-Received: by 2002:a05:6102:32cf:b0:7da:d322:1188 with SMTP id ada2fe7eead31-7db7325c5a0mr149226137.22.1796931902966;
        Thu, 10 Dec 2026 11:45:02 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d320770sm177352241.11.2026.12.10.11.45.02
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:45:02 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v10 1/2] Bluetooth: btintel: Add TOP silent reset hooks
Date: Thu, 10 Dec 2026 14:44:52 -0500
Message-ID: <20261210194453.3777417-1-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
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
Changes in v10:
- No changes.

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

