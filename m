Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436752;
	b=NwmywMJ1CREZNl3hDdiBukaH3JvrnZtm/W12bVlazVWT4ZLcihxXhlXWrAQXqasWWkY3
	 4jWQ8/BQq1Y0h2Qioo/aQcDhPxgsyjN5XBHbgzOiHbxaQ40ANoy1LhnhHYSOHgHCNER6e
	 nS9H8p45vzkJUi3TtqyWRY4Zc3dEldQQhKUJVefepU0m7pdK4N9GVf8Gxk3EMxEnDPyPl
	 Tf7trn9wLGHuyRExrCtdd9Gxhm/l4qI+IIZuzq53EGMlxnE31kytivkDMjDEIhmlECU6h
	 S0+hzX4rnE4oVGLLL9ZzYs5N/4h2fKbyStwfeKOp/838HRIrKspt0rIu8AVFqXXiYzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4NJhEU1A63tZeD/YkhyRkUD5OyJB5IHIszq9Pa0e8Mw=;
	b=vfevleWbJwldCPMQP1qj06wP+M82VlJK4uZajqvjHX8sYwvWD3agjbQwFyjSiet3Qt3w
	 oILFUXW/ELs25YdZtV1pzc5azMhXDw+wUo5dbbsWT7/PO23kYu136NQL7jsmldb7e9LLR
	 dzNzSnH5ba48GAPrf5yany2UOAg05COwJ3q6K3j1Dy5LePsRlTrCqKehwMSWvV9gXd0Iw
	 UZootDv6odDdKkNi//98zxqkUtUzk71NUe6KnmEpFQiE0s9bFlsM9jZKoNJJX2VZ3SoUH
	 bknkth8VyTlORaK6nhkfrBDDkJvr+2bqan8tl9ZTrOhkIqiygFyjbZMYfWPW4Eh8tpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N16XyskJ;
	arc=none smtp.remote-ip=209.85.217.45
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com [209.85.217.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B65606A332
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97B65606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N16XyskJ
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-7777fa8f1ccso722616137.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436750; x=1798041550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4NJhEU1A63tZeD/YkhyRkUD5OyJB5IHIszq9Pa0e8Mw=;
        b=N16XyskJYM0Zd4STv7etjUez2wU1BUtCtJNMfZUvWjP2qQ+Xy8ajJEkE6PbFjLXkxT
         l0DYpGY0RgWGSsXBvLZYsE6j+f9G3njemOwYS6ovtu2nvMA7T6Mi29VaylPkWwF52GLE
         zxb/PFLGA9vfoqotv0zUAlGApG7kHfbJ+2nzmGnqOaGtNMtmZByHrP7507L91a52Vxw5
         8Hl5AhkI59P6EMALLjRBP3RBauC/hzBzMRFxRwXL62sQGoqhtfReeWcPIaxxEq4vutfr
         H55jyG126juKlmyaZspFsHik/nkCcmPYxNmG2XsgYSEv2dc2x7UIZlJIJrXQnoKRgPkQ
         znZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436750; x=1798041550;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4NJhEU1A63tZeD/YkhyRkUD5OyJB5IHIszq9Pa0e8Mw=;
        b=LRj18PI9BxDgIni6VTLznxvl4+CrtDQtyCC/EXZNQoDSmJgkcRRZRgURDkGcb50G5f
         5XbOnJ2FyS9d7CFklna823nFONmT5SGy7mLBUqd9rgBkq/7JXwq1iaSO++akxb6PHHTE
         2rCeGvV+YYi7YPaM7Xw1UGp6VSRKnu18TDemCCuSXwwM1rK2Rh4QAV0p6QOKSr1qw3fI
         CaRiGAasphqcpDm9b3JibKtSch3iqr2aNh/UnYhh9JnoGbrDShKK/qgzbSntMgZZY2a7
         3S5pw/ywju4yfCrczO5p61u1eljvwfxV7o+e1WPg+jycftOf4c4X80Wmp9OqtBl/jEWw
         tMRA==
X-Gm-Message-State: AB4q+uGqL/n7hfBjUfyQU82BfJOw5jQ+Zr8/6dlZ4qKXgqA0K9PW5t8+
	aqyfu395tPgzebzTWYWzBT+9KwD7BX2qUZwYiDIwlYQ/7/40a/IlKd8RKgEkHGjw
X-Gm-Gg: AZFdTZeL93v+rM+HXDmqkvbQsYiFpPPd2kFGnnMjADePA0+uDXmUza7F3WHxCIIfY9d
	DMR9yHZEFxz/3df+AdFTNBj1ecM77fnDTVM1HeBHhaRERmby2LtVHvRaNlel8iZpHO9T/e61qqm
	d93pWPSY4QEGiizXBN7dOglY9KyXstoq24ZRtmJbHNNiHwbGg7IvEnTmsKV2fdVHRyLMFCln2fG
	EykHxojYoYjxCFVpq1pjsT3O/yFrB9ITipa7nWDW36Oov9LZq3T6rBHPzjKHkzM9deOteuphR6b
	hh0WnA26GV2Sdh+4+MGFVQx66pXzDXaVSnt19zG8fUDIsez/RrdhcVVrvE0Qf1fsOiYdx9qJdB4
	eEC74UOCZTwFowSI5rtv3gvZYMkZfN7P4iPw2cSQSwS4hqGc/Haxsubry5ksZ+q8WbyXBKToNir
	XqttOttIRq5Y0A2/L8QYBpnuMDI9UNoNgjQ+WWBAz5r71NRIrRxvBqJY6Luti5XLvgE7LG2jXO9
	24hZknsbDhkxnql6bfrxBGm6KtLHKW+rME3riBI21gVLG+WMn4lvC8GrOPa074tJBoABkLFwKrO
	2BKDH3CMBYVJz0ZK/4V0bKy4olnwoYNsdq4M5oYk/puEWoBXf5ukfs/eokdMv2RPZ2ddgLt3kUa
	XddvY+/UiFbdVsFDFQDN8cMPV5gRXNi4zKUh0xvI8mtnsdioh9X+WSWPmVTRKW7WpzlJZEU7SLz
	a2
X-Received: by 2002:a05:6102:508f:b0:7db:30a6:d8ab with SMTP id ada2fe7eead31-7dbd03a74eamr1476659137.35.1797436750470;
        Wed, 16 Dec 2026 07:59:10 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a18a9fe419sm243074241.6.2026.12.16.07.59.09
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:59:09 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v27 3/4] Bluetooth: btintel: Add TOP silent reset hooks
Date: Wed, 16 Dec 2026 10:58:57 -0500
Message-ID: <20261216155858.102529-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216155858.102529-1-luiz.dentz@gmail.com>
References: <20261216155858.102529-1-luiz.dentz@gmail.com>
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
Changes in v27:
- No changes.

v26: https://lore.kernel.org/linux-bluetooth/20261216142226.12473-1-luiz.dentz@gmail.com/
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

