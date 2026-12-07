Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653984;
	b=ax8T8U5IORXrBgKnFlzsiJVfG1oHDizyCy4lo+7uEhizVRs9KRHIFAO+JdqEbUY70Ghh
	 gYPBo6fPX3XsoxCgRKffJVjnZXjrH0xez6BMmKvaIFrSIs/v5DJ1NypftKORqxPx+oDoF
	 WJP33STAzqE/W/yFQ6Q7Aj8eOzCcneUXT2nBMBLkAxM+nIUFF2mqBRM1IvwmKGtl7aOFc
	 OOX5Xr7cBYA78gwBA92bmwT12llktzZ5H5RDUOVy7tcdGdwZQr8asuhSawArLXM0ANO+m
	 C0n0YbLVe9oi7BpobTGyVDFUpYeqsvVz6YFUElTVt4RIcOSoWp35eJPwMfvl2QXmaWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653984;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vrk4HwhrhqaObSZ7ylB6zC3xVQF2p/3igfFTSa9k5C4=;
	b=03setdf4entXKNubFLVV9UnFqcNem+pi3oTJ/Eg/ZN+mCtwQyoY9PLX1axKUzrTDVV8M
	 /7FZXMsPAd+kvlfU5CPyBVtHWDMeKWulX8pHcM26mYgZQr4Sgf617REnJlxV8mQ4jHbWS
	 j6h1KMLJtajou0vIrlCBciu5FuB6nolUTXNc9N3SqGxJVhmRMeA2v0lvQpxr5sM7w+NhE
	 rctjTEpAxjATQU1Phw3vA4zSJbjRreq/BsSZpWGRBUdlpvdoeacY1DUemWoUt+PvLkTH3
	 mu0iEZaLWzNGEXmI6UYseOoAuqEJpmXD8glXkcDpjumpGEav5/L26EYd/nAvOj7lmTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YWvCdOzX;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15797606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 14:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15797606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YWvCdOzX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796653984; x=1828189984;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=vrk4HwhrhqaObSZ7ylB6zC3xVQF2p/3igfFTSa9k5C4=;
  b=YWvCdOzXGeEXxZvCdT457v4ODUhw+7DR6HlNDup2nbMHOmeXcb2sBwY8
   q0zhdD+TObY8yMYZ01lmpAjdNWP20WHTBMDiiSpMCJCs7Pj9sULtywp/Q
   iR9UxBAeL0ZOOzNWOdTPzthtcpz/o3VOdIudAhmwcsVZX/jADdHel4cXX
   BUUSO30HEKkEPdNUy4PZtmPac8Nk/r2NaV8vnbgcnyh4N2rxKa5aq2WKx
   +FfKZ4j97OkBjt3gKZY6MYG0JnTFyvtw64fduNnAo4ojUr5q4XwYL9Foe
   nLbn3oeSHurFz0WJ4AFE0v0rJR47ipuxclJJord22B0v3XiRc4cA7FL7f
   A==;
X-CSE-ConnectionGUID: lk8A5cpcQmOKyUgk/EqZ5Q==
X-CSE-MsgGUID: RIYz4jr/TUqN7OohZONIJw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5588381"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5588381"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 06:33:03 -0800
X-CSE-ConnectionGUID: BdegRgzKTYGAcQ4ezg1ZaQ==
X-CSE-MsgGUID: WJMkGlMmQJKCwgFJMlQUUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14513192"
Received: from weba0957.iind.intel.com (HELO WEBA0932.iind.intel.com) ([10.224.186.34])
  by orviesa005.jf.intel.com with ESMTP; 07 Dec 2026 06:33:02 -0800
From: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: chethan.tumkur.narayan@intel.com,
	kiran.k@intel.com,
	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
Subject: [PATCH v8 1/2] Bluetooth: btintel: Add TOP silent reset hooks
Date: Mon,  7 Dec 2026 20:02:12 +0530
Message-ID: <20261207143213.3804076-1-chandrashekar.devegowda@intel.com>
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

TOP silent reset is a lighter recovery than PLDR. After the FLR reprobe
the transport has to restart the controller by replaying the Intel soft
reset itself, so btintel_boot() must stop before sending it and the boot
address parsed from the firmware must be kept.

Add an INTEL_TOP_RESET flag so btintel_boot() returns -ECANCELED and
the transport can run its own TOP silent reset instead of the Intel
soft reset. Cache boot_addr in struct btintel_data for the replay.

No change until a transport sets INTEL_TOP_RESET.

Signed-off-by: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
---
Changes in v8:
- Add the motivation to the commit message and reword the closing line
  (Paul Menzel).
- Hoist hci_get_priv() out of the firmware parsing loop and comment the
  boot_addr cache invalidation; document that boot_addr 0 means none
  (Paul Menzel).
- Explain the TOP reset error on the operational firmware and say it
  falls back to PLDR (Paul Menzel).
- Rebase on the latest bluetooth-next master.

v7: https://lore.kernel.org/linux-bluetooth/20261119174014.3355314-1-chandrashekar.devegowda@intel.com/

 drivers/bluetooth/btintel.c | 25 +++++++++++++++++++++++++
 drivers/bluetooth/btintel.h |  2 ++
 2 files changed, 27 insertions(+)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index ca98bd106b86..623012b91b07 100644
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
@@ -2150,6 +2158,13 @@ static int btintel_boot(struct hci_dev *hdev, u32 boot_addr)
 	ktime_t calltime;
 	int err;
 
+	/* Let the transport replace the Intel soft reset for a TOP reset */
+	if (hdev->bus == HCI_PCI &&
+	    btintel_test_flag(hdev, INTEL_TOP_RESET)) {
+		bt_dev_info(hdev, "TOP silent reset requested, skipping Intel soft reset");
+		return -ECANCELED;
+	}
+
 	calltime = ktime_get();
 
 	btintel_set_flag(hdev, INTEL_BOOTING);
@@ -3949,6 +3964,7 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 	struct intel_version_tlv new_ver;
 	struct btintel_data *data = hci_get_priv(hdev);
 	u8 hw_variant = INTEL_HW_VARIANT(ver->cnvi_bt);
+	bool top_reset = btintel_test_flag(hdev, INTEL_TOP_RESET);
 
 	bt_dev_dbg(hdev, "");
 
@@ -3965,6 +3981,9 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 	for (int i = 0; i < __INTEL_NUM_FLAGS; i++)
 		btintel_clear_flag(hdev, i);
 
+	if (top_reset)
+		btintel_set_flag(hdev, INTEL_TOP_RESET);
+
 	btintel_set_flag(hdev, INTEL_BOOTLOADER);
 
 	data->unlocker = false;
@@ -3972,6 +3991,12 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 	/* Resolve UEFI variable trust before DSBR and SAR consume them */
 	btintel_get_guid_lock_status(hdev);
 
+	if (top_reset && ver->img_type == BTINTEL_IMG_OP) {
+		bt_dev_warn(hdev,
+			    "TOP reset requested but the controller runs the operational firmware instead of the bootloader, falling back to PLDR");
+		return -EALREADY;
+	}
+
 	/* Legacy unlocker flow (BlazarI / BlazarIW / BlazarU / Gale Peak):
 	 * Boot ROM -> unlocker.sfi -> IML -> OPFW
 	 *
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
 

base-commit: 2892a50b803affec7150e401867f729e9ae17169
-- 
2.43.0

