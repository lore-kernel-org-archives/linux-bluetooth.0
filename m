Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920425;
	b=03QYthII6IcJtgcd3AD8k/14EssYanQASZh/zPG5hUkMjQ+VHrvQaW9OCkHSy7Cj02Ti
	 m2AEI8T3Mlv5IguimqQYBjrB9etMzk8JZEx/iw96PW2dfk6+V/MymwFC2zISu/7sOFC9t
	 szNI1EDzZU6f2tCX8S1O7k3LYq2DvhmkeiOjLLlHbdj1lNdfDkAg7bw5p1TygG06F8iBd
	 iTYcCfrFrf78lnH/Vaj6/vmg14VaJE2mxzPZcaTBBvn74ysSWjlUmGhnRkkNozwf+qjFg
	 opnW7eWcdpswYK6XZtqrZiHdsavgTV2wD0BTt5VLWNOaF7MmjBsKsr8Ib9INTgwt/1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920425;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DH0zgdA2TY45EoHSsNCGX1zQOm2wXKTT6HWXgsMb/ZA=;
	b=zgJAtucC5IePb3viWhgJDRj3g6JEC8C1ChW7i/arOoJ2bNPAj1LBL0ersAX2GDF47Ltt
	 QGJ0ygKLWQcYJot7XPyF6Xooo1NPUdzakQZrgC7b2fZKdmY1YRT7BRjWRvfpZMpzYKhsg
	 aqmDNyLmWpjssVPBUSlMLzd9RRdQ3cKtmc4/WFOHqbL49oBN8PxS7RfCvv8s24rjpa7E3
	 udjicyakihnDqsppffZAs+FAmGAa1c9V9NeUsKifoqUNJvKHYQ5bDN/hUIanSUB32FOdr
	 dQQxLiTBkqrRRwElTmxF0MesFDlySzqsRNgXPTzJbb0zFY5kKO/kfTSxxoHNRjRD/7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OPnLirHx;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98319606A335
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:33:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98319606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OPnLirHx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796920425; x=1828456425;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=DH0zgdA2TY45EoHSsNCGX1zQOm2wXKTT6HWXgsMb/ZA=;
  b=OPnLirHxMN3EfQLblDyOqF8qqz2c+PSFIRVtnsKcLpXzKVTKvtq2d9ma
   8ua/EYeEGroLecZHp2oeSOqzzBE8BCb9bNduttIl+FfMY9Zi+DCUnVYJg
   osmyofWQNvyWN6dRWjU0lMRwoPa3MtdzcolWeL6rZm7dUvMucR9TfrzJ3
   mPhFckIfuiKyESuXXndQ4biGn5NfZsqQYD6zcDn+NhbWiC2DDrMdpKhQU
   1cqoIiac8J75GEqaSGQVgWeMxsiKwwCbDFifVHRX1Ny/nljOsVHAQCugv
   zDZis7Dkp7NiEN2yUJlAvXLZ4jDL51uv5K9aPQv17fb2dEeHm3gc6bxfS
   g==;
X-CSE-ConnectionGUID: CcdfX+tzSLev12cgHTxTnw==
X-CSE-MsgGUID: Pls78fBFRryo0XBbeuRAXg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5773779"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5773779"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 08:33:44 -0800
X-CSE-ConnectionGUID: G6T/tIu0RbK64bHGj+6t0w==
X-CSE-MsgGUID: k7YEFgozT7iLNu3sZYNL+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15841749"
Received: from weba0957.iind.intel.com (HELO WEBA0932.iind.intel.com) ([10.224.186.34])
  by orviesa001.jf.intel.com with ESMTP; 10 Dec 2026 08:33:43 -0800
From: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: chethan.tumkur.narayan@intel.com,
	kiran.k@intel.com,
	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
Subject: [PATCH v9 1/2] Bluetooth: btintel: Add TOP silent reset hooks
Date: Thu, 10 Dec 2026 22:02:34 +0530
Message-ID: <20261210163235.4149575-1-chandrashekar.devegowda@intel.com>
X-Mailer: git-send-email 2.43.0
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
Changes in v9:
- Clear INTEL_TOP_RESET in btintel_boot() when it stops for the TOP
  reset, so that the transport can tell it from a cancelled command.
- Describe the btintel_bootloader_setup_tlv() change in the commit
  message.
- Check for a TOP reset on operational firmware before setting
  INTEL_BOOTLOADER and querying the UEFI variables.

v8: https://lore.kernel.org/linux-bluetooth/20261207143213.3804076-1-chandrashekar.devegowda@intel.com/
v7: https://lore.kernel.org/linux-bluetooth/20261119174014.3355314-1-chandrashekar.devegowda@intel.com/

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
 

base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
-- 
2.43.0

