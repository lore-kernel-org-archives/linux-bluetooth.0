Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104409;
	b=TDHB7AwOQvSiDwOgdPi+Nt5eoHxmvmkHhDQvtUr5oqqwoXh2WE574BpxMWajcdoJRYG4
	 FLQFan3acDRKi2mOWXdjeRbDC8pPWtTBFTroiaVkxasal/VtLwGJ7j/aSXNfvooXCUswM
	 9aFluRgdf+gRTbQQvcqwl8hLAF/ZbQj9OuRU86re5M5/89YxHWcjsMoTg2jAuPDUNQ/B2
	 QkE526/eOMPWtgND3+j+5ms/qdteL6EtTABzvi8jxvD4u60NB7cmZhNS5e7ffxaZYQzzP
	 c7t4h02lUbBSOejAGkgDIckQDErdcAeKFoJHe2+LN9OvpSVe91DXA4xatLmN0QUuOPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104409;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TZIpckIVTKpKUNosOpgyGb/HDqzidO9lWh1iyDHfM0o=;
	b=G8q0zZQjjE5K+at4BGAOXO0lDPRFRzRIxOcwGSrLLb+3IyVkBUYmUoJzfN3ymjB9ImPu
	 aqlPprkFN6qh5HAD7SPQ0D2y7fcAV+7pVQraqs0Ji2dXnPtGq+bUx4NFXCQLYs4vjyhRY
	 0h94dWJKm2at7tYKH99LH57VYipHGnlMlYmxR4giN7pCJFxsUHGXnzDhSiXf+RwvZjL5P
	 LzirSBfWYE+yf6tlNg2VQkPCOTyXviM+TljxOMOdd1C3rSFUuoVHgcEy0KFB5jSzla3tD
	 ip/tvQHGogFCdS/Xm8o4iCUgxPjKIeIVn3A3K3YC9Eu9vNwFoScn9ruphK0CpWjfPKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W7P3uQ6R;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1366606A31A
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 05:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1366606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W7P3uQ6R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796104409; x=1827640409;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=TZIpckIVTKpKUNosOpgyGb/HDqzidO9lWh1iyDHfM0o=;
  b=W7P3uQ6Ru3i+cZuZQkseULlYySBhGS+7tbTQ07Jp3ybf3JOXGCpfzc5g
   +9JY9AnVsk7Z09XqFyRhSDdLboPVszCTpj23OnwBlHgHadQiXrD9asf7F
   gvNsqKEows+HehKjbsLbnUCyTPyfiKsuyuynx1LZJkAOSE2x+bBApRXYd
   tmRgJUhNrs7JX68zKco9cl8slSO5Xdxrb83xaYXMdV3ond4zWEV31jlYK
   46x9915V07A3mXfcuebr6Bz54AN0/WQiJUsYIgFMGU6Cwpd78fzyuk+hT
   bnyKs32cQDPeoVzetW3Mn7ryz69go7XCi/xPZTXTJDKg2PfamBhosACWa
   g==;
X-CSE-ConnectionGUID: t2lNmA7gQMak6kLZ7DGbCw==
X-CSE-MsgGUID: qo8+p9ZQSIWl6407oS7bog==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4869718"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4869718"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 21:53:28 -0800
X-CSE-ConnectionGUID: pnM5iBRuTxWAaz2EW9SAzA==
X-CSE-MsgGUID: kXkgGxYuRcK6rTj//veH8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="12984471"
Received: from weba0957.iind.intel.com (HELO WEBA0932.iind.intel.com) ([10.224.186.34])
  by orviesa004.jf.intel.com with ESMTP; 30 Nov 2026 21:53:27 -0800
From: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	chethan.tumkur.narayan@intel.com,
	kiran.k@intel.com,
	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
Subject: [PATCH v4] Bluetooth: btintel_pcie: Add support for paging over DRAM
Date: Tue,  1 Dec 2026 11:22:39 +0530
Message-ID: <20261201055239.3518180-1-chandrashekar.devegowda@intel.com>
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

Configure the extended context info so that the controller can page
firmware code over host DRAM. Allocate DMA memory for the paging TLV, the
paged DRAM table and the pages it describes, and pass their address and
size to the controller through the extended context info address and size
fields of the context info. The extended context info is set in blocking
mode, in which the controller performs the DMA copy of the paged data
synchronously.

Paging is not supported on BlazarI (Lunar Lake and Wildcat Lake), so the
extended context info is set up for all other device IDs. BlazarI keeps
the extended context info address and size at zero, as before.

All allocations are device managed, so no additional cleanup is needed in
the error or remove paths.

Tested on Nova Lake platform by downloading the firmware with the extended
context info configured. The download completes and the controller comes
up.

Fixes: c2b636b3f788 ("Bluetooth: btintel_pcie: Add support for PCIe transport")
Fixes: 6b8c05e52d66 ("Bluetooth: btintel_pcie: Add device id of Whale Peak")
Fixes: 6053b532d345 ("Bluetooth: btintel_pcie: Add support for device 0x4d76")
Fixes: 5741118b5da3 ("Bluetooth: btintel_pcie: Add device id of Scorpious2, Nova Lake-PCD-S")
Signed-off-by: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
---
Changes in v4:
- Enable paging on all controllers except BlazarI (Lunar Lake and
  Wildcat Lake) instead of only on SCP2 and newer, which adds the
  Panther Lake device IDs.
- Add Fixes tags for the commits that added the device IDs, so the
  patch can be backported to older kernels.
- Rebase on bluetooth-next (e0e943a9dbcd).

Changes in v3:
- Set up the extended context info only for SCP2 and newer device IDs
  (Nova Lake, Draco, Titan Lake), so older controllers are unchanged.
- Explain the blocking mode in the commit message.
- Tested on Nova Lake; update the commit message to match.
- Rebase on bluetooth-next (f57f78086ab5).

Changes in v2:
- Rebase on bluetooth-next (cf357cfc025e); the exit_error_rxq label used
  by this patch comes from 19a13d870f04 ("Bluetooth: btintel_pcie:
  Configure YoYo DBGC buffer allocations"), which is in bluetooth-next
- Update the kernel-doc of ctx_info.ext_size for the blocking mode and
  valid bits
- State in the commit message that paging is not device specific

v3: https://lore.kernel.org/linux-bluetooth/20261127132114.3481678-1-chandrashekar.devegowda@intel.com/
v2: https://lore.kernel.org/linux-bluetooth/20261123152504.3413550-1-chandrashekar.devegowda@intel.com/
v1: https://lore.kernel.org/linux-bluetooth/20261119174149.3355356-1-chandrashekar.devegowda@intel.com/
 drivers/bluetooth/btintel_pcie.c | 91 ++++++++++++++++++++++++++++++++
 drivers/bluetooth/btintel_pcie.h | 65 ++++++++++++++++++++++-
 2 files changed, 155 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index e033bfed589a..9b6595d05905 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/kernel.h>
+#include <linux/bitfield.h>
 #include <linux/module.h>
 #include <linux/firmware.h>
 #include <linux/overflow.h>
@@ -3541,6 +3542,90 @@ static int btintel_pcie_config_pcie(struct pci_dev *pdev,
 	return 0;
 }
 
+/* Paging is supported on all controllers except BlazarI */
+static bool btintel_pcie_is_paging_supported(struct btintel_pcie_data *data)
+{
+	switch (data->pdev->device) {
+	case BTINTEL_PCIE_DEVICE_ID_WCL_BZRI:
+	case BTINTEL_PCIE_DEVICE_ID_LNL_BZRI:
+		return false;
+	case BTINTEL_PCIE_DEVICE_ID_PTL_FMP2:
+	case BTINTEL_PCIE_DEVICE_ID_NVL_S_SCP2:
+	case BTINTEL_PCIE_DEVICE_ID_NVL_Hx_SCP2:
+	case BTINTEL_PCIE_DEVICE_ID_DRACO_0:
+	case BTINTEL_PCIE_DEVICE_ID_DRACO_1:
+	case BTINTEL_PCIE_DEVICE_ID_TTL_SCP2:
+	default:
+		return true;
+	}
+}
+
+/* Set up the extended context info with the paging TLV and the DRAM pages
+ * the controller can use for paging. All memory is device managed and is
+ * released when the driver is unbound.
+ */
+static int btintel_pcie_alloc_ext_ctxt_info(struct btintel_pcie_data *data)
+{
+	struct device *dev = &data->pdev->dev;
+	struct btintel_pcie_page_table *page_table;
+	struct btintel_pcie_paging_tlv *paging;
+	struct btintel_pcie_ext_ctxt *ext_ci;
+	u32 ext_ci_size;
+	size_t info_size, total_size;
+	dma_addr_t p_addr, page_p_addr;
+	void *v_addr;
+	int i;
+
+	info_size = ALIGN(sizeof(*ext_ci), BTINTEL_PCIE_DMA_ALIGN_128B);
+	total_size = info_size + ALIGN(sizeof(*page_table),
+				       BTINTEL_PCIE_DMA_ALIGN_128B);
+
+	v_addr = dmam_alloc_coherent(dev, total_size, &p_addr,
+				     GFP_KERNEL | __GFP_NOWARN);
+	if (!v_addr)
+		return -ENOMEM;
+
+	ext_ci = v_addr;
+	page_table = v_addr + info_size;
+
+	ext_ci->version = cpu_to_le16(BTINTEL_PCIE_EXTCTXT_INFO_VER);
+	ext_ci->size_dw = cpu_to_le16(sizeof(*paging) / sizeof(u32));
+
+	paging = &ext_ci->paging;
+	paging->type = cpu_to_le16(BTINTEL_PCIE_PAGING_TYPE);
+	paging->len_dw = cpu_to_le16((sizeof(*paging) -
+				      offsetof(struct btintel_pcie_paging_tlv,
+					       high)) / sizeof(u32));
+	paging->high = cpu_to_le32(upper_32_bits(p_addr + info_size));
+	paging->low = cpu_to_le32(lower_32_bits(p_addr + info_size));
+	paging->size = cpu_to_le32(sizeof(*page_table));
+
+	page_table->num_of_pages = cpu_to_le32(BTINTEL_PCIE_PAGING_NUM_PAGES);
+	page_table->bytes_per_page = cpu_to_le32(BTINTEL_PCIE_PAGING_PAGE_SIZE);
+
+	for (i = 0; i < BTINTEL_PCIE_PAGING_NUM_PAGES; i++) {
+		if (!dmam_alloc_coherent(dev, BTINTEL_PCIE_PAGING_PAGE_SIZE,
+					 &page_p_addr,
+					 GFP_KERNEL | __GFP_NOWARN))
+			return -ENOMEM;
+
+		page_table->pages[i].addr_high =
+			cpu_to_le32(upper_32_bits(page_p_addr));
+		page_table->pages[i].addr_low =
+			cpu_to_le32(lower_32_bits(page_p_addr));
+	}
+
+	ext_ci_size = FIELD_PREP(BTINTEL_PCIE_EXT_CI_SIZE_MASK,
+				 sizeof(*ext_ci)) |
+		      BTINTEL_PCIE_EXT_CI_BLOCKING_MODE |
+		      BTINTEL_PCIE_EXT_CI_VALID;
+
+	data->ci->ext_addr = p_addr;
+	data->ci->ext_size = ext_ci_size;
+
+	return 0;
+}
+
 static void btintel_pcie_init_ci(struct btintel_pcie_data *data,
 				 struct ctx_info *ci)
 {
@@ -3827,6 +3912,12 @@ static int btintel_pcie_alloc(struct btintel_pcie_data *data)
 	data->ci = v_addr;
 	data->ci_p_addr = p_addr;
 
+	if (btintel_pcie_is_paging_supported(data)) {
+		err = btintel_pcie_alloc_ext_ctxt_info(data);
+		if (err)
+			goto exit_error_rxq;
+	}
+
 	/* Initialize the CI */
 	btintel_pcie_init_ci(data, data->ci);
 
diff --git a/drivers/bluetooth/btintel_pcie.h b/drivers/bluetooth/btintel_pcie.h
index 97267a7e9762..c12383fce9f3 100644
--- a/drivers/bluetooth/btintel_pcie.h
+++ b/drivers/bluetooth/btintel_pcie.h
@@ -133,9 +133,20 @@
 #define BTINTEL_PCIE_MDBGC_ALLOCATIONID_2		1
 #define BTINTEL_PCIE_MDBGC_ALLOCATIONID_3		2
 
+#define BTINTEL_PCIE_DEVICE_ID_WCL_BZRI		0x4D76
+#define BTINTEL_PCIE_DEVICE_ID_LNL_BZRI		0xA876
 #define BTINTEL_PCIE_DEVICE_ID_NVL_S_SCP2	0x6E74
 #define BTINTEL_PCIE_DEVICE_ID_NVL_Hx_SCP2	0xD346
 #define BTINTEL_PCIE_DEVICE_ID_PTL_FMP2		0xE476
+#define BTINTEL_PCIE_DEVICE_ID_DRACO_0		0x2731
+#define BTINTEL_PCIE_DEVICE_ID_DRACO_1		0x2732
+#define BTINTEL_PCIE_DEVICE_ID_TTL_SCP2		0x9329
+
+/* Extended context information */
+#define BTINTEL_PCIE_EXTCTXT_INFO_VER		0xA00A
+#define BTINTEL_PCIE_PAGING_TYPE		0x0081
+#define BTINTEL_PCIE_PAGING_NUM_PAGES		256
+#define BTINTEL_PCIE_PAGING_PAGE_SIZE		(4 * 1024)
 
 /* Causes for the FH register interrupts */
 enum msix_fh_int_causes {
@@ -279,6 +290,17 @@ enum {
 #define BTINTEL_PCIE_TLV_TYPE_ECL_MEM_ADDRESS         0x07
 #define BTINTEL_PCIE_TLV_TYPE_SMEM_ADDRESS	      0x08
 
+/*
+ * Extended context info size, written to ctx_info.ext_size
+ * bits[0:15] - extended context info size in bytes
+ * bits[16:29] - reserved
+ * bit[30] - blocking_mode
+ * bit[31] - valid
+ */
+#define BTINTEL_PCIE_EXT_CI_SIZE_MASK		GENMASK(15, 0)
+#define BTINTEL_PCIE_EXT_CI_BLOCKING_MODE	BIT(30)
+#define BTINTEL_PCIE_EXT_CI_VALID		BIT(31)
+
 /*
  * Struct for Context Information (v2)
  *
@@ -319,7 +341,8 @@ enum {
  *	 0=BT DBGC, 1=WiFi DBGC, 2=NPK }
  * @dbg_preset: Debug preset
  * @ext_addr: Address of context information extension
- * @ext_size: Size of context information part
+ * @ext_size: Size of context information extension, with the blocking
+ *	mode and valid bits (see BTINTEL_PCIE_EXT_CI_*)
  *
  * Total 38 DWords
  */
@@ -709,6 +732,46 @@ struct btintel_pcie_ini_dump_info {
 	/* no cfg_names for BT - keep zero-length */
 } __packed;
 
+/* TLV describing the paged DRAM table
+ * @type: The TLV id
+ * @len_dw: The TLV payload length in dwords
+ * @high: The MSB of the paged DRAM table address
+ * @low: The LSB of the paged DRAM table address
+ * @size: The size of the paged DRAM table in bytes
+ */
+struct btintel_pcie_paging_tlv {
+	__le16	type;
+	__le16	len_dw;
+	__le32	high;
+	__le32	low;
+	__le32	size;
+} __packed;
+
+/* Extended context info, pointed to by ctx_info.ext_addr
+ * @version: The extended context info version
+ * @size_dw: The size of all the TLVs that follow in dwords
+ * @paging: The paging TLV
+ */
+struct btintel_pcie_ext_ctxt {
+	__le16	version;
+	__le16	size_dw;
+	struct btintel_pcie_paging_tlv paging;
+} __packed;
+
+/* Paged DRAM table
+ * @num_of_pages: Total number of pages allocated in host DRAM
+ * @bytes_per_page: Size of each page in bytes
+ * @pages: DMA address of each page
+ */
+struct btintel_pcie_page_table {
+	__le32 num_of_pages;
+	__le32 bytes_per_page;
+	struct {
+		__le32 addr_high;
+		__le32 addr_low;
+	} pages[BTINTEL_PCIE_PAGING_NUM_PAGES];
+} __packed;
+
 /* struct btintel_pcie_data
  * @pdev: pci device
  * @hdev: hdev device

base-commit: e0e943a9dbcd7675652e2900d09e8595f28f724e
-- 
2.43.0

