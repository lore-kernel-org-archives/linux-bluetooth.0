Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003246;
	b=Gqh8XFc+O6TAna2D9UBFkf7eMgi6zbAR8dQ7HDo+FzS0ygJK0V0BfBif/LEQ6aZRpzQl
	 K7JH4VtTLZBTtDEgWv0qC1W/YYbM05aOsS4SD2w/EwqPfYgRAU1rygHK7eQKscZy+xu8X
	 KyMXMpqeChxhJD0V+P7mb/27f6VIRFblkdlOXeiYXJ8Bhj+suaWHOUaAcYh1cbEki3iZT
	 i0Ia1ni0QVhIlspAX4PkCa6ogq1BbyC8HCZwlYBmdrUqVwK8WqpkvpYYjtyVVsap/kfGN
	 FJ+DJL55FnfEgWrRdeKiR9lPIHOXHX23lYs1nVMdPDi/cZLDeOugokZlX2wDphztKPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Quz6rGeeCCtDfinpfu0gic/9mGQSOTIRRU7Y7svYG7g=;
	b=mrR3MoTcNj8p8oGZZzdHnhA2CcXvgGLhp5M2HehmFjdn75aqDfU3MLfdrkW5AtFflBZe
	 4XRXn2/IHqqP2OjuKgGlo7EdU7zX9ctzO74+i2vA/B+8DNxQGQDTuDW5Xpw3QLYJMdcJc
	 KQ5Wr2OkeNPuquJaydlhBEoL3+IPXNHtRY2Sqf3GRe9bLbH5y1na+DkZoHYS25Rn71U6X
	 ZCLqMLiRuDESAl7Q75fzDJrt8oW6cuGaa8yMSgpBgKlYuRo/3UhCVBcbtqziuiUvWGnIG
	 LTljsI6HRPTi/o+idiHyhTL9HlzzxZhGLl+UrKHqXxJNJozA39WYQnm6pYOGMaHpfvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DkgAJ/21";
	arc=none smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D27606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 15:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86D27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkgAJ/21
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5f04b691931so373294e0c.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 07:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797003245; x=1797608045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Quz6rGeeCCtDfinpfu0gic/9mGQSOTIRRU7Y7svYG7g=;
        b=DkgAJ/21FRF133ixWDIBsiEFsPBR6cBc+TUlJ5H7aPYGU6y5ow2GVI9RNiaAT04+is
         70LYpyrHXhHcUEtrTG3HzEUdqpol4OI9zvrDy8ulHnBvaERSMsQxw9BLYyacBuLsmGCY
         uV7h/9BLJBQJeEv8VCljAT8C3ySFcZx49KYBNA/LTHAOdwT7pQDvWrpwbw28gpjf9RiV
         vmzOuBdx9lW30z75/npF4CftOsXAbvdDzTOM7zEAMsbJCp2dJ9nCI9Kux0L47CIVP/vS
         tZ1aIb7wdmJDgAsyR4Qz8+7FLAT545X1TEfjrwtnVrV/ywX+vOmqVzx7pmZ0mIpDSDmk
         8XmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003245; x=1797608045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Quz6rGeeCCtDfinpfu0gic/9mGQSOTIRRU7Y7svYG7g=;
        b=aDLn/rYV27rs2DmyvFBeEjd6OBKp8eLtkfpp6MBfDTFbBjMhvtYPpWNsXNreZjLHeC
         vYZyHskZt48/R6hwIVXLK/FlxiSF/jYW2OS44r9dUOYmz+O4QOBF6MVfsJfFMzEsbWsE
         4Q45TifIO0DK8eiCFhJ8zMcSwa34is9moqKcVn+VMGlhgKpD3s2BODp45YiDzYfOBctn
         y6SCNE+ObhZ+ZDZcanB7v0Pj26kN+UNvA3B50fltC/DR/dnNU8TNK/5GrmZRypSAwwPI
         TTW5qw6YSpm3kMFj+LUtC1Ps9BDt7I1Sx4cmD9yZRhfih4o/GJEfRosIWvfNsZG6H6wd
         Xhnw==
X-Gm-Message-State: AB4q+uFO94H6EZdpjWiwVcUz7dq7fMv9YFNXSgN1FR+yVivzMZh4m7om
	CSi3nZXvzfQigxo8Vaqbkc8xsat1yiNsqVRSYVfUxlYjf13eELGZNZ9OXu0j+8cx
X-Gm-Gg: AZFdTZczgc6dVuP8f0P7R6Mj++oF+iRr0EWMLyfEB4u8uvA+t8gFUVgxUzvoMN9INme
	8OWfoRWg9G3FufOJZiD4IDmxbbnQ2Ru6X9KGhTkbAe7J+imgDrhSjflO6VhjlnRBVoA5yNFA6lr
	wKvTNdzMpIhv3ZVYe0ZXfTeAW3MY08FSZjYHb2ADBwWA9+OM4Dd8lTWwl+RtHX0uRGrXo2ylaBT
	6OODGv91dHLXt8zWXOyx91ZQz/0IbtYoKLwEI2sBoG+yxAjFEO9BX4+oz6+Rawvajt5nA6xA+Fl
	PWwxoGH35F4fedioaEdhaKT1ivxJOnOhIha6KNoW0mymhzsY6Lz1mOq/GPdiP9DGJH3yO/6QLDA
	BcD2fs3umFwjUJIKenfOoRJSGWh1mYulLhi5hIdnzqyCemtgfhem1THSXlLpQ061QzwZ+j6OqM/
	AAa6sQNoa9nckGKL0pdxkCFQd9kj8akuViC5yapFBT81u6o0UUOg+EJDy6hawnMXP8soyNvUjyV
	xOSpDQTDvNdhd9UgLZVnL4EIhZuewTCrRIYiwafvy2kotpPoNjsZQrepsh9Qn05x4K2HSlczJ9g
	SQnTnybUXn3h2ZqUnrzvot5gef7ejZ/WDempk4ECp0gLYMR6vudRJbvT66Sf9dzPOgTUqFQukIG
	ic+o0bDKaR7sfFNxVsv8vledl2/t83TRaw9Y0+X4ZkySZSHtiLwxCJJM=
X-Received: by 2002:a05:6122:d90:b0:5f0:3a96:d156 with SMTP id 71dfb90a1353d-5f067636256mr2506627e0c.7.1797003245462;
        Fri, 11 Dec 2026 07:34:05 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f06aa3475bsm796177e0c.4.2026.12.11.07.34.04
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:34:05 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v11 2/3] Bluetooth: btintel: Add TOP silent reset hooks
Date: Fri, 11 Dec 2026 10:33:54 -0500
Message-ID: <20261211153355.4081218-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211153355.4081218-1-luiz.dentz@gmail.com>
References: <20261211153355.4081218-1-luiz.dentz@gmail.com>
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
Changes in v11:
- No changes.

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

