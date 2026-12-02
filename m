Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211077;
	b=NZ8MV9sD4t/14qku0kK0+GSmkv/BxpB8a9UjLQtTV4gV3uyltcfrv5ZdFIh6Syw6wXXK
	 xMf7unYWZuQtOB+4pWgrZTvBn0RvXFXVm/l4eb0hNLYLmSymPESswajpEPFibiJ3F79UQ
	 iCxpyFFYgXoYACNkWIF99ZJ7UYBBKwGu/PT6uFExtaypJiW5dgB81vHaf2dw88EpL09rp
	 ZS84TmA9wI857eU6CFf5BBYX07TgFxJ4kkRPk6Ve2jDdrj1OXYHQoCtb+nYXBCdBnBrNN
	 ZArkWnU59DZcCUfWjvRl9f+f53F1kG8WMVLc4MjkUbS7shZwQLh3ADbGhfw/Fox1quQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211077;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SKGi+OjBzsp65Mf4VfSyO5s/p8qIan2Ed53lIYFfqHY=;
	b=Pjndy67S3S6rbN0xdP3tzqcJVdQgTaA9z20cY1MVzMMjBBY767T9Osb97N475eePKwgT
	 8W4KbwrLinrMjDpC9awMof9uMM664iCfYm8iMfT5EyXagZhZQg8QimBsnYOTE6mMILXPK
	 6szM5aSm6oFFmmdgM3GW1ncTLNvHK0TweQVZMOj3ZtC+6aJBvagYlkPPLZBkd6d76Kxv7
	 hhAKzzBPoMnPwBlG7A5B1J9aB/4sG+2XVgqNhxWh2dgtXz4qgLnCIb76wPZ5Kmv3gBmyN
	 1bgbDIV/gXbBQvY9uhGQRAmjpaYgbr4oeRBe3MuBwIRL5Rzyb8yFy5H3T7zq4u71vCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J1l3oC2i;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E70B606A32A;
	Wed,  2 Dec 2026 11:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E70B606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J1l3oC2i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796211076; x=1827747076;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=SKGi+OjBzsp65Mf4VfSyO5s/p8qIan2Ed53lIYFfqHY=;
  b=J1l3oC2i2pTf4PLDyGX5bSBIXl956rZlktajqKOUUJ53ESnNSgtcTToP
   WnmuATBdpdt/0wZldHwcENc2Hgxfu6mJ4AuJnKsTa9HE6we4oJ5R4k4yT
   k/VOoZwJW/kY2ImoZkPBuaL0ihnYnPN+HVFSz78PE8OWTR3d/uAj3eBsE
   U4S9ckN2djj06baQSMT3/ZJT00v09CmH9zsB6YHotg9Eqo4Ep7jbs2xBk
   fWKZE8Ji6MRpv1wrpOPX/8njM8Zr8Fs5IDFI4qpwc5hMR9fFcl5wqBFmk
   Vq3aONQHfcF9Wzlcitca/LlGZSoaZx7u4JkrJHDnAbdOIhr/NlW6TfoZ2
   w==;
X-CSE-ConnectionGUID: HwYFn9CxSA2krIu8J67H9w==
X-CSE-MsgGUID: OMaOJ/GMTPSpUqv9lQVRhA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5015373"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5015373"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 03:31:15 -0800
X-CSE-ConnectionGUID: bc0s/kmLS0yJ/3ZRCbKV5Q==
X-CSE-MsgGUID: oEBOKkgnQdG5kBggnwLtTg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13359935"
Received: from unknown (HELO WEBAPTLH032.iind.intel.com) ([10.66.250.231])
  by orviesa003.jf.intel.com with ESMTP; 02 Dec 2026 03:31:13 -0800
From: Ajay KV <ajay.k.v@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: chandrashekar.devegowda@intel.com,
	kiran.k@intel.com,
	linux-kernel@vger.kernel.org,
	luiz.dentz@gmail.com,
	marcel@holtmann.org,
	stable@vger.kernel.org,
	chethan.tumkur.narayan@intel.com,
	lakshmipathi.k@intel.com,
	Ajay KV <ajay.k.v@intel.com>
Subject: [PATCH v2 3/3] Bluetooth: btintel_pcie: Dispatch yoyo triggers at timepoints
Date: Wed,  2 Dec 2026 13:31:03 +0200
Message-ID: <20261202113103.69237-3-ajay.k.v@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202113103.69237-1-ajay.k.v@intel.com>
References: <20261202113103.69237-1-ajay.k.v@intel.com>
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

Trigger TLVs are parsed and stored but never acted on. Resolve the
trigger configured for the timepoint a dump is taken at, and use its
region mask to select which declared regions the dump collects.

The coredump worker stages the mask and the dump latches it once, so
no timepoint can leave a mask behind for an unrelated dump. A dump
without a matching trigger still collects every region. A firmware
smart trigger with no trigger configured collects only the DBGC
buffers, and on a firmware assert the fixed regions are collected
even when the mask leaves them out.

Firmware smart trigger dumps now report their own reason code instead
of the firmware assert one, even without a yoyo configuration, so a
routine notification is not collected as an assert.

D3 entry sends the D3 start commands and, if a trigger is configured
for it, flushes the DBGC through the user trigger doorbell while the
device is still reachable, before the firmware trigger interrupt is
masked. Only a real power-off does this, since S0ix enters D3 on
every runtime idle. The doorbell request carries the timepoint it is
dumped under. D3 end commands are sent on resume and after setup,
which a power-off resume reaches through FLR.

Occurrence limit, ignore consecutive duration, delayed dumping, stop
dump limit, trigger policy mask and firmware reset mode are not
supported.

Signed-off-by: Ajay KV <ajay.k.v@intel.com>
---
 drivers/bluetooth/btintel_pcie.c       | 362 ++++++++++++++++++++++---
 drivers/bluetooth/btintel_pcie.h       |   7 +
 drivers/bluetooth/btintel_pcie_debug.c | 104 ++++++-
 drivers/bluetooth/btintel_pcie_debug.h |  51 ++--
 4 files changed, 463 insertions(+), 61 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 3d4ce6f1f1ba..828d15b108b8 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -92,8 +92,13 @@ struct btintel_pcie_dev_recovery {
 #define BTINTEL_PCIE_MAGIC_NUM	0xA5A5A5A5
 
 #define BTINTEL_PCIE_TRIGGER_REASON_USER_TRIGGER	0x17A2
+#define BTINTEL_PCIE_TRIGGER_REASON_D0_EXIT		0x1B94
+#define BTINTEL_PCIE_TRIGGER_REASON_FW_SOFT_TRIG	0x1B9E
 #define BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT		0x1E61
 
+/* Wait for the firmware to answer the D3 entry (D3_START) dump doorbell */
+#define BTINTEL_PCIE_D3_COREDUMP_TIMEOUT_MS	2000
+
 #define BTINTEL_PCIE_RESET_WINDOW_SECS		5
 #define BTINTEL_PCIE_FLR_MAX_RETRY	1
 
@@ -919,9 +924,11 @@ static void btintel_pcie_release_mac_access(struct btintel_pcie_data *data)
 
 /* btintel_pcie_yoyo_send_hcmds - Send all HCI commands configured for a timepoint */
 static void btintel_pcie_yoyo_send_hcmds(struct btintel_pcie_data *data,
-					 enum btintel_pcie_dbg_timepoint tp)
+					 enum btintel_pcie_dbg_timepoint tp,
+					 bool req_locked)
 {
 	struct btintel_pcie_yoyo_hcmd *hcmd;
+	struct hci_dev *hdev;
 	struct sk_buff *skb;
 	u8 plen;
 	u16 opcode;
@@ -929,11 +936,51 @@ static void btintel_pcie_yoyo_send_hcmds(struct btintel_pcie_data *data,
 	if (!data)
 		return;
 
+	hdev = data->hdev;
+	if (!hdev)
+		return;
+
+	/* __hci_cmd_sync() requires req_lock, taken before yoyo.lock to match
+	 * the order setup established. Suspend and resume do not hold it, so
+	 * take it only when the timepoint has commands to send.
+	 */
+	if (!req_locked) {
+		bool found = false;
+
+		mutex_lock(&data->yoyo.lock);
+		if (data->yoyo.enabled) {
+			list_for_each_entry(hcmd, &data->yoyo.hcmd_list, list) {
+				if (hcmd->time_point == tp) {
+					found = true;
+					break;
+				}
+			}
+		}
+		mutex_unlock(&data->yoyo.lock);
+
+		if (!found)
+			return;
+
+		hci_req_sync_lock(hdev);
+
+		/* A closed device rejects the commands and a user channel
+		 * consumes their completion, so __hci_cmd_sync() would only
+		 * fail or time out into a controller reset.
+		 */
+		if (!test_bit(HCI_UP, &hdev->flags) ||
+		    hci_dev_test_flag(hdev, HCI_USER_CHANNEL)) {
+			bt_dev_dbg(hdev, "YoYo: hdev down or user channel, tp %u commands skipped",
+				   tp);
+			hci_req_sync_unlock(hdev);
+			return;
+		}
+	}
+
 	/* Held across __hci_cmd_sync() so cleanup cannot free entries in use */
 	mutex_lock(&data->yoyo.lock);
-	if (!data->yoyo.enabled || !data->hdev) {
+	if (!data->yoyo.enabled) {
 		mutex_unlock(&data->yoyo.lock);
-		return;
+		goto unlock;
 	}
 
 	list_for_each_entry(hcmd, &data->yoyo.hcmd_list, list) {
@@ -996,6 +1043,9 @@ static void btintel_pcie_yoyo_send_hcmds(struct btintel_pcie_data *data,
 	}
 
 	mutex_unlock(&data->yoyo.lock);
+unlock:
+	if (!req_locked)
+		hci_req_sync_unlock(hdev);
 }
 
 static void
@@ -1113,23 +1163,77 @@ btintel_pcie_apply_yoyo_config_sets(struct btintel_pcie_data *data,
 	}
 }
 
+/*
+ * Resolve the trigger configured for @tp and stage its region mask for the
+ * dump that follows.
+ */
+static void btintel_pcie_yoyo_handle_trigger(struct btintel_pcie_data *data,
+					     enum btintel_pcie_dbg_timepoint tp)
+{
+	const struct btintel_pcie_yoyo_trigger *trigger;
+	u32 mask[BTINTEL_PCIE_REGION_LIST_SIZE];
+
+	/* These two collect no dump, so a mask staged here would be latched by
+	 * an unrelated later dump. Any new non-dumping timepoint belongs here.
+	 */
+	if (tp == BTINTEL_PCIE_TP_EARLY || tp == BTINTEL_PCIE_TP_AFTER_ALIVE)
+		return;
+
+	/* Taken under the lock, which is also where cleanup clears it */
+	mutex_lock(&data->yoyo.lock);
+	if (!data->yoyo.enabled) {
+		mutex_unlock(&data->yoyo.lock);
+		return;
+	}
+
+	trigger = btintel_pcie_yoyo_find_trigger(&data->yoyo, tp);
+	if (trigger) {
+		mask[0] = trigger->regions_mask[0];
+		mask[1] = trigger->regions_mask[1];
+		BT_DBG("YoYo: trigger fired tp=%u regions=0x%08x%08x",
+		       tp, mask[1], mask[0]);
+	} else if (tp == BTINTEL_PCIE_TP_FW_RSP_OR_NOTIF) {
+		/* An unconfigured smart trigger collects the DBGC buffers and
+		 * nothing else. Leaving the mask unstaged would instead make
+		 * btintel_pcie_yoyo_region_active() read it as "no trigger,
+		 * dump all" and evacuate every fixed region on a routine
+		 * firmware notification.
+		 */
+		btintel_pcie_yoyo_get_dram_regions_mask(&data->yoyo, mask);
+		BT_DBG("YoYo: no smart trigger configured, dbgc regions=0x%08x%08x",
+		       mask[1], mask[0]);
+	} else {
+		mutex_unlock(&data->yoyo.lock);
+		BT_DBG("YoYo: No trigger for TP (%u)", tp);
+		return;
+	}
+
+	data->yoyo.active_regions_mask[0] = mask[0];
+	data->yoyo.active_regions_mask[1] = mask[1];
+	data->yoyo.active_regions_valid = true;
+
+	mutex_unlock(&data->yoyo.lock);
+}
+
 static void btintel_pcie_yoyo_handle_timepoint(struct btintel_pcie_data *data,
 					       enum btintel_pcie_dbg_timepoint tp)
 {
 	if (!data || !data->yoyo.enabled)
 		return;
 
-	BT_DBG("YoYo: Handling timepoint %u", tp);
-
 	if (tp <= BTINTEL_PCIE_TP_INVALID || tp >= BTINTEL_PCIE_TP_MAX_NUM) {
 		BT_WARN("YoYo: invalid timepoint %u", tp);
 		return;
 	}
 
+	BT_DBG("YoYo: timepoint %s (%u) enter", btintel_pcie_yoyo_tp_str(tp), tp);
+
 	/* PRE-DUMP phase: send HCMDs and apply config sets */
-	btintel_pcie_yoyo_send_hcmds(data, tp);
+	btintel_pcie_yoyo_send_hcmds(data, tp, true);
 
 	btintel_pcie_apply_yoyo_config_sets(data, tp);
+
+	BT_DBG("YoYo: timepoint %s (%u) done", btintel_pcie_yoyo_tp_str(tp), tp);
 }
 
 static struct scatterlist *btintel_pcie_alloc_sgtable(ssize_t size)
@@ -1487,10 +1591,18 @@ static int btintel_pcie_dump_info(struct btintel_pcie_data *data,
 	    BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT)
 		dump->time_point =
 			cpu_to_le32(BTINTEL_PCIE_TIME_POINT_FW_ASSERT);
+	else if (data->dmp_hdr.trigger_reason ==
+		 BTINTEL_PCIE_TRIGGER_REASON_FW_SOFT_TRIG)
+		dump->time_point =
+			cpu_to_le32(BTINTEL_PCIE_TIME_POINT_FW_RSP_OR_NOTIF);
 	else if (data->dmp_hdr.trigger_reason ==
 		 BTINTEL_PCIE_TRIGGER_REASON_USER_TRIGGER)
 		dump->time_point =
 			cpu_to_le32(BTINTEL_PCIE_TIME_POINT_USER_TRIGGER);
+	else if (data->dmp_hdr.trigger_reason ==
+		 BTINTEL_PCIE_TRIGGER_REASON_D0_EXIT)
+		dump->time_point =
+			cpu_to_le32(BTINTEL_PCIE_TIME_POINT_HOST_D3_START);
 
 	dump->hw_type = cpu_to_le32(INTEL_CNVX_TOP_TYPE(data->dmp_hdr.cnvi_top));
 	dump->hw_step = cpu_to_le32(INTEL_CNVX_TOP_STEP(data->dmp_hdr.cnvi_top));
@@ -1619,9 +1731,11 @@ static bool btintel_pcie_get_dbgc_buf_set(struct btintel_pcie_data *data,
 static void btintel_pcie_dump_mem_range(struct btintel_pcie_data *data,
 					struct list_head *list, u32 region_id,
 					const char *name, u32 addr_start,
-					u32 region_size, u64 *regions_mask)
+					u32 region_size, const u32 *dump_regions,
+					u64 *regions_mask)
 {
 	if (!region_size ||
+	    !btintel_pcie_yoyo_region_active(dump_regions, region_id) ||
 	    btintel_pcie_yoyo_region_configured(&data->yoyo, region_id)) {
 		return;
 	}
@@ -1695,9 +1809,13 @@ static int btintel_pcie_read_debug_regions(struct btintel_pcie_data *data)
 {
 	struct btintel_pcie_dump_mem_info *dump_info = &data->dump_info;
 	struct hci_dev *hdev = data->hdev;
+	struct device *dump_dev = &hdev->dev;
 	struct btintel_pcie_dump_entry *entry;
 	struct btintel_pcie_dump_file_hdr *file_hdr;
 	struct btintel_pcie_yoyo_region *region;
+	u32 mask_buf[BTINTEL_PCIE_REGION_LIST_SIZE];
+	const u32 *dump_regions = NULL;
+	const u32 *fixed_regions;
 	struct scatterlist *sg_dump_data;
 	u32 status_reg, wrap_reg;
 	u32 dumped_dram_allocs = 0;
@@ -1712,6 +1830,33 @@ static int btintel_pcie_read_debug_regions(struct btintel_pcie_data *data)
 	if (!IS_ENABLED(CONFIG_DEV_COREDUMP))
 		return -EOPNOTSUPP;
 
+	/* Latch the staged mask once so every region decision below sees the
+	 * same trigger, even if another timepoint fires during this dump. The
+	 * staging is consumed here, so a later dump that never staged a mask
+	 * falls back to dump-all instead of inheriting this one.
+	 */
+	mutex_lock(&data->yoyo.lock);
+	if (data->yoyo.active_regions_valid) {
+		memcpy(mask_buf, data->yoyo.active_regions_mask,
+		       sizeof(mask_buf));
+		data->yoyo.active_regions_valid = false;
+		dump_regions = mask_buf;
+	}
+	mutex_unlock(&data->yoyo.lock);
+
+	/* On an assert the fixed regions are the primary evidence, so they are
+	 * collected regardless of the trigger mask, as on Windows.
+	 */
+	fixed_regions = dump_regions;
+	if (data->dmp_hdr.trigger_reason == BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT)
+		fixed_regions = NULL;
+
+	if (dump_regions)
+		bt_dev_dbg(hdev, "YoYo: dump start: trigger mask=0x%08x%08x",
+			   dump_regions[1], dump_regions[0]);
+	else
+		bt_dev_dbg(hdev, "YoYo: dump start: no trigger, dump all");
+
 	hw_variant = INTEL_HW_VARIANT(data->cnvi);
 
 	if (hw_variant == BTINTEL_HWID_BZRI ||
@@ -1728,12 +1873,22 @@ static int btintel_pcie_read_debug_regions(struct btintel_pcie_data *data)
 		return -EINVAL;
 	}
 
-	/* Collect the debug regions into a devcoredump. With YoYo enabled the
-	 * REGION TLVs declare them, otherwise the built-in DRAM monitors are
-	 * used.
+	/* Collect the enabled debug regions into a devcoredump.
+	 *   YoYo off                     -> dump all (legacy)
+	 *   YoYo on, no trigger for TP   -> dump all
+	 *   YoYo on, mask non-zero       -> dump only the masked regions
+	 *   YoYo on, mask all-zero       -> dump nothing
 	 */
 	if (data->yoyo.enabled) {
 		list_for_each_entry(region, &data->yoyo.region_list, list) {
+			const u32 *mask =
+				btintel_pcie_yoyo_is_fixed_region(region->region_id) ?
+				fixed_regions : dump_regions;
+
+			if (!btintel_pcie_yoyo_region_active(mask,
+							     region->region_id))
+				continue;
+
 			alloc_id = 0;
 			/* Several regions may name the same allocation; copy
 			 * its buffers once.
@@ -1795,6 +1950,8 @@ static int btintel_pcie_read_debug_regions(struct btintel_pcie_data *data)
 	}
 
 	if (dump_info->smem_size &&
+	    btintel_pcie_yoyo_region_active(fixed_regions,
+					    BTINTEL_PCIE_INI_ID_SMEM) &&
 	    !btintel_pcie_yoyo_region_configured(&data->yoyo,
 						 BTINTEL_PCIE_INI_ID_SMEM)) {
 		if (!btintel_pcie_dump_smem_monitor_region(data, &dump_list,
@@ -1806,6 +1963,8 @@ static int btintel_pcie_read_debug_regions(struct btintel_pcie_data *data)
 	}
 
 	if (dump_info->exception_dump_addr && dump_info->exception_dump_len &&
+	    btintel_pcie_yoyo_region_active(fixed_regions,
+					    BTINTEL_PCIE_INI_ID_EXCEPTION_EVT) &&
 	    !btintel_pcie_yoyo_region_configured(&data->yoyo,
 						 BTINTEL_PCIE_INI_ID_EXCEPTION_EVT)) {
 		ret = btintel_pcie_dump_target_region(data, &dump_list,
@@ -1821,25 +1980,32 @@ static int btintel_pcie_read_debug_regions(struct btintel_pcie_data *data)
 				    BTINTEL_PCIE_INI_ID_DCCM, "DCCM",
 				    dump_info->dccm_addr_start,
 				    dump_info->dccm_size,
-				    &regions_mask);
+				    fixed_regions, &regions_mask);
 
 	btintel_pcie_dump_mem_range(data, &dump_list,
 				    BTINTEL_PCIE_INI_ID_SDS, "SDS",
 				    dump_info->sds_start_addr_start,
 				    dump_info->sds_start_size,
-				    &regions_mask);
+				    fixed_regions, &regions_mask);
 
 	btintel_pcie_dump_mem_range(data, &dump_list,
 				    BTINTEL_PCIE_INI_ID_SDS_IOSF, "SDS_IOSF",
 				    dump_info->sds_iosf_data_addr_start,
 				    dump_info->sds_iosf_data_size,
-				    &regions_mask);
+				    fixed_regions, &regions_mask);
 
 	btintel_pcie_dump_mem_range(data, &dump_list,
 				    BTINTEL_PCIE_INI_ID_ECL, "ECL_REGION",
 				    dump_info->ecl_addr_start,
 				    dump_info->ecl_size,
-				    &regions_mask);
+				    fixed_regions, &regions_mask);
+
+	/* A trigger that selected no region has nothing to report */
+	if (dump_regions && !regions_mask) {
+		bt_dev_dbg(hdev, "YoYo: trigger selected no region, no dump");
+		btintel_pcie_dump_list_free(&dump_list);
+		return 0;
+	}
 
 	ret = btintel_pcie_dump_info(data, &dump_list, regions_mask);
 	if (ret) {
@@ -1871,8 +2037,15 @@ static int btintel_pcie_read_debug_regions(struct btintel_pcie_data *data)
 			offs += entry->size;
 		}
 
+		/* A D3 entry dump is read only after resume, when the restore
+		 * path has re-registered hdev; attach it to the PCI device so
+		 * it does not pin the old hci index.
+		 */
+		if (data->dmp_hdr.yoyo_timepoint == BTINTEL_PCIE_TP_HOST_D3_START)
+			dump_dev = &data->pdev->dev;
+
 		bt_dev_dbg(hdev, "triggering dev_coredumpsg()");
-		dev_coredumpsg(&hdev->dev, sg_dump_data, file_len, GFP_KERNEL);
+		dev_coredumpsg(dump_dev, sg_dump_data, file_len, GFP_KERNEL);
 	} else {
 		bt_dev_err(hdev, "Failed to allocate scatter-gather table for coredump");
 		ret = -ENOMEM;
@@ -1893,7 +2066,7 @@ static void btintel_pcie_dump_traces(struct hci_dev *hdev)
 		bt_dev_err(hdev, "Failed to get mac access: (%d)", ret);
 		btintel_pcie_release_mac_access(data);
 		mutex_unlock(&data->mac_access_lock);
-		return;
+		goto discard_regions;
 	}
 
 	ret = btintel_pcie_read_debug_regions(data);
@@ -1903,6 +2076,12 @@ static void btintel_pcie_dump_traces(struct hci_dev *hdev)
 
 	if (ret)
 		bt_dev_err(hdev, "Failed to dump traces: (%d)", ret);
+
+discard_regions:
+
+	mutex_lock(&data->yoyo.lock);
+	data->yoyo.active_regions_valid = false;
+	mutex_unlock(&data->yoyo.lock);
 }
 
 static bool btintel_pcie_is_blazariw(struct pci_dev *pdev)
@@ -2962,12 +3141,13 @@ static int btintel_pcie_dump_fwtrigger_event(struct btintel_pcie_data *data)
  * consumes it.
  */
 static bool btintel_pcie_queue_coredump(struct btintel_pcie_data *data,
-					u16 trigger_reason)
+					u16 trigger_reason, u32 yoyo_tp)
 {
 	if (test_and_set_bit(BTINTEL_PCIE_COREDUMP_INPROGRESS, &data->flags))
 		return false;
 
 	data->dmp_hdr.trigger_reason = trigger_reason;
+	data->dmp_hdr.yoyo_timepoint = yoyo_tp;
 
 	if (queue_work(data->dump_workqueue, &data->coredump_work))
 		return true;
@@ -2996,9 +3176,24 @@ static bool btintel_pcie_consume_user_dump(struct btintel_pcie_data *data)
 		return false;
 
 	cancel_delayed_work(&data->user_dump_work);
+	wake_up(&data->user_dump_wait_q);
 	return true;
 }
 
+/* Queue the dump a consumed doorbell request asked for. D3 entry borrows the
+ * user-trigger doorbell, so its dump carries the D3 reason and timepoint.
+ */
+static bool btintel_pcie_queue_user_dump(struct btintel_pcie_data *data)
+{
+	u32 tp = READ_ONCE(data->user_dump_tp);
+	u16 reason = BTINTEL_PCIE_TRIGGER_REASON_USER_TRIGGER;
+
+	if (tp == BTINTEL_PCIE_TP_HOST_D3_START)
+		reason = BTINTEL_PCIE_TRIGGER_REASON_D0_EXIT;
+
+	return btintel_pcie_queue_coredump(data, reason, tp);
+}
+
 static void btintel_pcie_msix_fw_trigger_handler(struct btintel_pcie_data *data)
 {
 	bt_dev_dbg(data->hdev, "Received firmware smart trigger cause");
@@ -3047,8 +3242,7 @@ static void btintel_pcie_msix_fw_trigger_handler(struct btintel_pcie_data *data)
 	 * fwtrigger_work and release the guard here.
 	 */
 	if (btintel_pcie_consume_user_dump(data)) {
-		if (!btintel_pcie_queue_coredump(data,
-						 BTINTEL_PCIE_TRIGGER_REASON_USER_TRIGGER))
+		if (!btintel_pcie_queue_user_dump(data))
 			bt_dev_warn(data->hdev,
 				    "user-triggered dump dropped: coredump not queued");
 		clear_bit(BTINTEL_PCIE_FWTRIGGER_DUMP_INPROGRESS, &data->flags);
@@ -3060,7 +3254,8 @@ static void btintel_pcie_msix_fw_trigger_handler(struct btintel_pcie_data *data)
 		return;
 	}
 
-	btintel_pcie_queue_coredump(data, BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT);
+	btintel_pcie_queue_coredump(data, BTINTEL_PCIE_TRIGGER_REASON_FW_SOFT_TRIG,
+				    BTINTEL_PCIE_TP_FW_RSP_OR_NOTIF);
 }
 
 static void btintel_pcie_msix_hw_exp_handler(struct btintel_pcie_data *data)
@@ -3082,7 +3277,8 @@ static void btintel_pcie_msix_hw_exp_handler(struct btintel_pcie_data *data)
 	 * on the ordered @dump_workqueue (preserves the original
 	 * coredump-then-hwexp ordering).
 	 */
-	btintel_pcie_queue_coredump(data, BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT);
+	btintel_pcie_queue_coredump(data, BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT,
+				    BTINTEL_PCIE_TP_FW_ASSERT);
 
 	queue_work(data->dump_workqueue, &data->hwexp_work);
 }
@@ -3108,6 +3304,11 @@ static void btintel_pcie_coredump_worker(struct work_struct *work)
 		goto out;
 	}
 
+	/* Stage the region mask of the trigger configured for this dump's
+	 * timepoint. Dump timepoints carry no HCI commands or config sets.
+	 */
+	btintel_pcie_yoyo_handle_trigger(data, data->dmp_hdr.yoyo_timepoint);
+
 	btintel_pcie_dump_traces(data->hdev);
 	/* 0 means no dump yet, so never store it */
 	atomic64_set(&data->last_dump_jiffies64, get_jiffies_64() ?: 1);
@@ -3174,9 +3375,10 @@ static void btintel_pcie_user_dump_worker(struct work_struct *work)
 	    !test_and_clear_bit(BTINTEL_PCIE_USER_TRIGGERED_DUMP, &data->flags))
 		return;
 
+	wake_up(&data->user_dump_wait_q);
+
 	if (btintel_pcie_dump_rate_limited(data) ||
-	    !btintel_pcie_queue_coredump(data,
-					 BTINTEL_PCIE_TRIGGER_REASON_USER_TRIGGER)) {
+	    !btintel_pcie_queue_user_dump(data)) {
 		bt_dev_warn(data->hdev,
 			    "DBGC flush doorbell timed out, dump dropped: busy or rate-limited");
 		return;
@@ -4463,6 +4665,12 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 		/* Once per setup, before the HCI init reset, as on Windows */
 		btintel_pcie_yoyo_handle_timepoint(data,
 						   BTINTEL_PCIE_TP_AFTER_ALIVE);
+
+		/* A power-off resume reaches the device through FLR and setup,
+		 * so D3_END commands are sent here as well as on resume.
+		 */
+		btintel_pcie_yoyo_send_hcmds(data, BTINTEL_PCIE_TP_HOST_D3_END,
+					     true);
 	}
 	return err;
 }
@@ -5030,6 +5238,8 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 	init_waitqueue_head(&data->rfkill_wait_q);
 	data->rfkill_wait_done = false;
 
+	init_waitqueue_head(&data->user_dump_wait_q);
+
 	data->workqueue = alloc_ordered_workqueue(KBUILD_MODNAME, WQ_HIGHPRI);
 	if (!data->workqueue)
 		return -ENOMEM;
@@ -5265,7 +5475,8 @@ static void btintel_pcie_user_dump_req_worker(struct work_struct *work)
 	 */
 	if (test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags)) {
 		btintel_pcie_queue_coredump(data,
-					    BTINTEL_PCIE_TRIGGER_REASON_USER_TRIGGER);
+					    BTINTEL_PCIE_TRIGGER_REASON_USER_TRIGGER,
+					    BTINTEL_PCIE_TP_USER_TRIGGER);
 		return;
 	}
 
@@ -5283,6 +5494,9 @@ static void btintel_pcie_user_dump_req_worker(struct work_struct *work)
 	 * the user-dump reason. This is rare and does not affect the dump
 	 * contents.
 	 */
+	WRITE_ONCE(data->user_dump_tp, BTINTEL_PCIE_TP_USER_TRIGGER);
+	/* Order the label before the flag the interrupt handler consumes */
+	smp_mb__before_atomic();
 	set_bit(BTINTEL_PCIE_USER_TRIGGERED_DUMP, &data->flags);
 	if (!queue_delayed_work(data->dump_workqueue, &data->user_dump_work,
 				secs_to_jiffies(BTINTEL_PCIE_USER_DUMP_TIMEOUT_SEC))) {
@@ -5399,6 +5613,71 @@ static int btintel_pcie_set_dxstate(struct btintel_pcie_data *data, u32 dxstate)
 	return -EBUSY;
 }
 
+/* Run the D3_START actions while the controller is still in D0: send its HCI
+ * commands, then flush the DBGC through the user-trigger doorbell if a D3_START
+ * trigger is configured. The suspend path that follows drains the dump.
+ */
+static void btintel_pcie_yoyo_at_d3_entry(struct btintel_pcie_data *data)
+{
+	bool have_trigger;
+
+	if (!data->yoyo.enabled || !btintel_pcie_fw_operational(data) ||
+	    test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
+		return;
+
+	bt_dev_dbg(data->hdev, "YoYo: handle D3 entry timepoint");
+
+	/* A queued sysfs request or the timeout of an earlier one would
+	 * compete for the doorbell and the label; suspend drops both anyway.
+	 */
+	cancel_work_sync(&data->user_dump_req_work);
+	cancel_delayed_work_sync(&data->user_dump_work);
+
+	btintel_pcie_yoyo_send_hcmds(data, BTINTEL_PCIE_TP_HOST_D3_START, false);
+
+	mutex_lock(&data->yoyo.lock);
+	have_trigger = !!btintel_pcie_yoyo_find_trigger(&data->yoyo,
+							BTINTEL_PCIE_TP_HOST_D3_START);
+	mutex_unlock(&data->yoyo.lock);
+
+	if (!have_trigger || btintel_pcie_dbg_to_wifi(data))
+		return;
+
+	/* An HCMD timeout above may have halted the core or started recovery */
+	if (!btintel_pcie_fw_operational(data) ||
+	    test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
+		return;
+
+	if (btintel_pcie_dump_rate_limited(data)) {
+		bt_dev_warn(data->hdev, "YoYo: D3 entry dump skipped, rate-limited");
+		return;
+	}
+
+	if (test_bit(BTINTEL_PCIE_COREDUMP_INPROGRESS, &data->flags) ||
+	    test_bit(BTINTEL_PCIE_FWTRIGGER_DUMP_INPROGRESS, &data->flags) ||
+	    test_bit(BTINTEL_PCIE_USER_TRIGGERED_DUMP, &data->flags)) {
+		bt_dev_warn(data->hdev,
+			    "YoYo: D3 entry dump skipped, collection already in progress");
+		return;
+	}
+
+	WRITE_ONCE(data->user_dump_tp, BTINTEL_PCIE_TP_HOST_D3_START);
+	/* Order the label before the flag the interrupt handler consumes */
+	smp_mb__before_atomic();
+	set_bit(BTINTEL_PCIE_USER_TRIGGERED_DUMP, &data->flags);
+
+	btintel_pcie_trigger_fw_dump_collect(data);
+
+	/* No timeout worker is armed; suspend drops an unanswered request */
+	if (!wait_event_timeout(data->user_dump_wait_q,
+				!test_bit(BTINTEL_PCIE_USER_TRIGGERED_DUMP,
+					  &data->flags),
+				msecs_to_jiffies(BTINTEL_PCIE_D3_COREDUMP_TIMEOUT_MS)))
+		bt_dev_warn(data->hdev,
+			    "YoYo: D3 entry dump not acknowledged within %d ms",
+			    BTINTEL_PCIE_D3_COREDUMP_TIMEOUT_MS);
+}
+
 static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 {
 	struct pci_dev *pdev = to_pci_dev(dev);
@@ -5409,6 +5688,20 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 
 	data = pci_get_drvdata(pdev);
 
+	/* S0ix (s2idle) uses D3_HOT; S3, freeze and hibernate use D3_COLD. */
+	if (mesg.event == PM_EVENT_SUSPEND &&
+	    pm_suspend_target_state == PM_SUSPEND_TO_IDLE)
+		dxstate = BTINTEL_PCIE_STATE_D3_HOT;
+	else
+		dxstate = BTINTEL_PCIE_STATE_D3_COLD;
+
+	/* The D3_START dump is answered through the firmware trigger
+	 * interrupt, so it runs before that is masked. S0ix enters D3 on every
+	 * runtime idle, so only a real power-off collects it.
+	 */
+	if (dxstate == BTINTEL_PCIE_STATE_D3_COLD)
+		btintel_pcie_yoyo_at_d3_entry(data);
+
 	btintel_pcie_mask_hw_rfkill(data);
 	btintel_pcie_mask_fwtrig(data);
 	btintel_pcie_synchronize_irqs(data);
@@ -5424,13 +5717,6 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 	flush_work(&data->fwtrigger_work);
 	flush_work(&data->coredump_work);
 
-	/* S0ix (s2idle) uses D3_HOT; S3, freeze and hibernate use D3_COLD. */
-	if (mesg.event == PM_EVENT_SUSPEND &&
-	    pm_suspend_target_state == PM_SUSPEND_TO_IDLE)
-		dxstate = BTINTEL_PCIE_STATE_D3_HOT;
-	else
-		dxstate = BTINTEL_PCIE_STATE_D3_COLD;
-
 	if (data->log_mask & BTINTEL_PCIE_LOG_SX)
 		bt_dev_info(data->hdev,
 			    "Sx suspend: event=%s(0x%x) dxstate=%u",
@@ -5523,6 +5809,17 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 		bt_dev_dbg(data->hdev,
 			   "device entered into d0 state from d3 in %lld us",
 			   ktime_to_us(ktime_get() - start));
+		/* Freeze resumes here without re-running setup(), which is
+		 * where the other D0-entry paths send this timepoint. S0ix never
+		 * sent D3_START, so it gets no D3_END either. The event is part
+		 * of the test because pm_suspend_target_state is stale on thaw.
+		 */
+		if (test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags) &&
+		    !(mesg.event == PM_EVENT_RESUME &&
+		      pm_suspend_target_state == PM_SUSPEND_TO_IDLE))
+			btintel_pcie_yoyo_send_hcmds(data,
+						     BTINTEL_PCIE_TP_HOST_D3_END,
+						     false);
 		return err;
 	}
 
@@ -5537,7 +5834,8 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 			btintel_pcie_in_device_halt(data)) {
 		bt_dev_err(data->hdev, "Controller in error state for D0 entry");
 		btintel_pcie_queue_coredump(data,
-					    BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT);
+					    BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT,
+					    BTINTEL_PCIE_TP_FW_ASSERT);
 		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
 		btintel_pcie_request_reset(data, BTINTEL_PCIE_IOSF_PRR_FLR);
 	}
diff --git a/drivers/bluetooth/btintel_pcie.h b/drivers/bluetooth/btintel_pcie.h
index 1dd32ea64fc4..8a0a2b47b8d8 100644
--- a/drivers/bluetooth/btintel_pcie.h
+++ b/drivers/bluetooth/btintel_pcie.h
@@ -575,6 +575,7 @@ struct btintel_pcie_dump_header {
 	u32		write_ptr;
 	u32		wrap_ctr;
 	u16		trigger_reason;
+	u32		yoyo_timepoint;
 	int		state;
 };
 
@@ -674,7 +675,9 @@ struct btintel_pcie_error_dump_data {
 
 /* Time point values matching iwl_fw_ini_time_point for fwdump parser */
 #define BTINTEL_PCIE_TIME_POINT_FW_ASSERT	4
+#define BTINTEL_PCIE_TIME_POINT_FW_RSP_OR_NOTIF	8
 #define BTINTEL_PCIE_TIME_POINT_USER_TRIGGER	9
+#define BTINTEL_PCIE_TIME_POINT_HOST_D3_START	16
 
 /*
  * Dump info struct - single TLV containing all metadata.
@@ -754,6 +757,8 @@ struct btintel_pcie_ini_dump_info {
  * @txq: TX Queue struct
  * @rxq: RX Queue struct
  * @alive_intr_ctxt: Alive interrupt context
+ * @user_dump_tp: Timepoint the pending doorbell request is dumped under
+ * @user_dump_wait_q: Woken when the pending doorbell request is consumed
  */
 struct btintel_pcie_data {
 	struct pci_dev	*pdev;
@@ -821,6 +826,8 @@ struct btintel_pcie_data {
 	struct work_struct	mbox_work;
 	struct delayed_work	user_dump_work;
 	struct work_struct	user_dump_req_work;
+	u32			user_dump_tp;
+	wait_queue_head_t	user_dump_wait_q;
 
 	struct dma_pool	*dma_pool;
 	dma_addr_t	dma_p_addr;
diff --git a/drivers/bluetooth/btintel_pcie_debug.c b/drivers/bluetooth/btintel_pcie_debug.c
index 8a7d884f9a0e..24dbe087a3dd 100644
--- a/drivers/bluetooth/btintel_pcie_debug.c
+++ b/drivers/bluetooth/btintel_pcie_debug.c
@@ -670,7 +670,9 @@ static int btintel_pcie_yoyo_parse_hcmd(struct btintel_pcie_yoyo_ctx *ctx,
 	}
 
 	time_point = get_unaligned_le32(&tlv->time_point);
-	if (time_point != BTINTEL_PCIE_TP_AFTER_ALIVE) {
+	if (time_point != BTINTEL_PCIE_TP_AFTER_ALIVE &&
+	    time_point != BTINTEL_PCIE_TP_HOST_D3_START &&
+	    time_point != BTINTEL_PCIE_TP_HOST_D3_END) {
 		BT_WARN("YoYo: skipping hcmd for timepoint %u", time_point);
 		return 0;
 	}
@@ -919,6 +921,9 @@ void btintel_pcie_yoyo_cleanup(struct btintel_pcie_yoyo_ctx *ctx)
 		kfree(trigger);
 	}
 
+	ctx->active_regions_valid = false;
+	memset(ctx->active_regions_mask, 0, sizeof(ctx->active_regions_mask));
+
 	mutex_unlock(&ctx->lock);
 }
 EXPORT_SYMBOL_GPL(btintel_pcie_yoyo_cleanup);
@@ -980,17 +985,7 @@ int btintel_pcie_yoyo_load_and_parse(struct btintel_pcie_yoyo_ctx *ctx,
 }
 EXPORT_SYMBOL_GPL(btintel_pcie_yoyo_load_and_parse);
 
-/**
- * btintel_pcie_yoyo_find_trigger - Look up the trigger configured for a timepoint
- * @ctx: YoYo context holding the parsed trigger list
- * @tp: timepoint to resolve
- *
- * Caller must hold @ctx->lock to serialize against btintel_pcie_yoyo_cleanup()
- * and ensure the returned pointer remains valid during use.
- *
- * Return: the first matching trigger, or NULL when none is configured or YoYo
- * is disabled.
- */
+/* Look up the trigger configured for a timepoint */
 const struct btintel_pcie_yoyo_trigger *
 btintel_pcie_yoyo_find_trigger(struct btintel_pcie_yoyo_ctx *ctx,
 			       enum btintel_pcie_dbg_timepoint tp)
@@ -1008,6 +1003,30 @@ btintel_pcie_yoyo_find_trigger(struct btintel_pcie_yoyo_ctx *ctx,
 }
 EXPORT_SYMBOL_GPL(btintel_pcie_yoyo_find_trigger);
 
+/* select the configured DBGC regions */
+void btintel_pcie_yoyo_get_dram_regions_mask(struct btintel_pcie_yoyo_ctx *ctx,
+					     u32 *mask)
+{
+	struct btintel_pcie_yoyo_region *region;
+
+	mask[0] = 0;
+	mask[1] = 0;
+
+	if (!ctx || !ctx->enabled)
+		return;
+
+	list_for_each_entry(region, &ctx->region_list, list) {
+		if (region->type != BTINTEL_PCIE_REGION_DRAM_BUF)
+			continue;
+
+		if (region->region_id >= BTINTEL_PCIE_REGION_LIST_SIZE * 32)
+			continue;
+
+		mask[region->region_id / 32] |= BIT(region->region_id % 32);
+	}
+}
+EXPORT_SYMBOL_GPL(btintel_pcie_yoyo_get_dram_regions_mask);
+
 /* Region types the dump path can emit. The parser accepts every type the
  * file may carry, so a region of any other type must not claim its ID.
  */
@@ -1035,6 +1054,67 @@ bool btintel_pcie_yoyo_region_configured(struct btintel_pcie_yoyo_ctx *ctx,
 }
 EXPORT_SYMBOL_GPL(btintel_pcie_yoyo_region_configured);
 
+/*
+ * Check if a region should be dumped.
+ * A NULL dump_regions means no trigger was latched and dump all.
+ * A non-NULL all-zero mask is a trigger that selected nothing, and collects no region.
+ * ex: DRAM_MONITOR3 (DBGC3): word 1 and bit 29 : (mask[1] & 0x20000000)
+ */
+bool btintel_pcie_yoyo_region_active(const u32 *dump_regions, u32 region_id)
+{
+	u32 word = region_id / 32;
+	u32 bit = region_id % 32;
+
+	/* If no trigger was latched, consider the region active by default */
+	if (!dump_regions)
+		return true;
+
+	return !!(dump_regions[word] & BIT(bit));
+}
+EXPORT_SYMBOL_GPL(btintel_pcie_yoyo_region_active);
+
+/* Regions the firmware reports through the mailbox TLVs. On an assert these
+ * are the primary evidence, so they are collected regardless of the trigger
+ * mask, whether the definition comes from a REGION TLV or the mailbox.
+ */
+bool btintel_pcie_yoyo_is_fixed_region(u32 region_id)
+{
+	switch (region_id) {
+	case BTINTEL_PCIE_INI_ID_EXCEPTION_EVT:
+	case BTINTEL_PCIE_INI_ID_SMEM:
+	case BTINTEL_PCIE_INI_ID_DCCM:
+	case BTINTEL_PCIE_INI_ID_SDS:
+	case BTINTEL_PCIE_INI_ID_SDS_IOSF:
+	case BTINTEL_PCIE_INI_ID_ECL:
+		return true;
+	default:
+		return false;
+	}
+}
+EXPORT_SYMBOL_GPL(btintel_pcie_yoyo_is_fixed_region);
+
+/* convert timepoint enum to string */
+const char *btintel_pcie_yoyo_tp_str(enum btintel_pcie_dbg_timepoint tp)
+{
+	switch (tp) {
+	case BTINTEL_PCIE_TP_EARLY:			return "EARLY";
+	case BTINTEL_PCIE_TP_AFTER_ALIVE:		return "AFTER_ALIVE";
+	case BTINTEL_PCIE_TP_FW_ASSERT:			return "FW_ASSERT";
+	case BTINTEL_PCIE_TP_FW_HW_ERROR:		return "FW_HW_ERROR";
+	case BTINTEL_PCIE_TP_FW_RSP_OR_NOTIF:		return "FW_RSP_OR_NOTIF";
+	case BTINTEL_PCIE_TP_USER_TRIGGER:		return "USER_TRIGGER";
+	case BTINTEL_PCIE_TP_PERIODIC:			return "PERIODIC";
+	case BTINTEL_PCIE_TP_HOST_ASSERT:		return "HOST_ASSERT";
+	case BTINTEL_PCIE_TP_HOST_ALIVE_TIMEOUT:	return "HOST_ALIVE_TIMEOUT";
+	case BTINTEL_PCIE_TP_HOST_DEVICE_ENABLE:	return "HOST_DEVICE_ENABLE";
+	case BTINTEL_PCIE_TP_HOST_DEVICE_DISABLE:	return "HOST_DEVICE_DISABLE";
+	case BTINTEL_PCIE_TP_HOST_D3_START:		return "HOST_D3_START";
+	case BTINTEL_PCIE_TP_HOST_D3_END:		return "HOST_D3_END";
+	default:					return "UNKNOWN";
+	}
+}
+EXPORT_SYMBOL_GPL(btintel_pcie_yoyo_tp_str);
+
 /**
  * btintel_pcie_yoyo_get_buf_alloc - Query buffer allocation config for a DBGC
  * @ctx: YoYo context
diff --git a/drivers/bluetooth/btintel_pcie_debug.h b/drivers/bluetooth/btintel_pcie_debug.h
index 9fae4f5eb67b..6b34e60f3dac 100644
--- a/drivers/bluetooth/btintel_pcie_debug.h
+++ b/drivers/bluetooth/btintel_pcie_debug.h
@@ -129,25 +129,24 @@ enum btintel_pcie_dbg_config_set_type {
 	BTINTEL_PCIE_CFGSET_MAX,
 };
 
-/* Types of Timepoints */
+/* Types of Timepoints. Numbering follows FW_TLV_DEBUG_TIME_POINT_API_E, as
+ * the values are matched against the time_point field of the TLVs.
+ */
 enum btintel_pcie_dbg_timepoint {
 	BTINTEL_PCIE_TP_INVALID			= 0,
 	BTINTEL_PCIE_TP_EARLY			= 1,
 	BTINTEL_PCIE_TP_AFTER_ALIVE		= 2,
-	BTINTEL_PCIE_TP_POST_INIT		= 3,
-	BTINTEL_PCIE_TP_FW_ASSERT		= 4,
-	BTINTEL_PCIE_TP_FW_HW_ERROR		= 5,
-	BTINTEL_PCIE_TP_FW_TFD_Q_HANG		= 6,
-	BTINTEL_PCIE_TP_FW_DHC_NOTIF		= 7,
-	BTINTEL_PCIE_TP_FW_RSP_OR_NOTIF		= 8,
-	BTINTEL_PCIE_TP_USER_TRIGGER		= 9,
-	BTINTEL_PCIE_TP_PERIODIC		= 10,
-	BTINTEL_PCIE_TP_RESERVED		= 11,
-	BTINTEL_PCIE_TP_HOST_ASSERT		= 12,
-	BTINTEL_PCIE_TP_HOST_ALIVE_TIMEOUT	= 13,
-	BTINTEL_PCIE_TP_HOST_DEVICE_DISABLE	= 15,
-	BTINTEL_PCIE_TP_HOST_D3_START		= 16,
-	BTINTEL_PCIE_TP_HOST_D3_END		= 17,
+	BTINTEL_PCIE_TP_FW_ASSERT		= 3,
+	BTINTEL_PCIE_TP_FW_HW_ERROR		= 4,
+	BTINTEL_PCIE_TP_FW_RSP_OR_NOTIF		= 5,
+	BTINTEL_PCIE_TP_USER_TRIGGER		= 6,
+	BTINTEL_PCIE_TP_PERIODIC		= 7,
+	BTINTEL_PCIE_TP_HOST_ASSERT		= 8,
+	BTINTEL_PCIE_TP_HOST_ALIVE_TIMEOUT	= 9,
+	BTINTEL_PCIE_TP_HOST_DEVICE_ENABLE	= 10,
+	BTINTEL_PCIE_TP_HOST_DEVICE_DISABLE	= 11,
+	BTINTEL_PCIE_TP_HOST_D3_START		= 12,
+	BTINTEL_PCIE_TP_HOST_D3_END		= 13,
 	BTINTEL_PCIE_TP_MAX_NUM,
 };
 
@@ -466,7 +465,12 @@ struct btintel_pcie_yoyo_trigger {
  * @buf_alloc: Parsed buffer allocation entries
  * @num_buf_allocs: Number of parsed buffer allocation entries
  * @hdev: Associated HCI device; NULL until successful HCI registration
- * @lock: Serializes HCI command dispatch against YoYo cleanup
+ * @lock: Serializes parsed-list, staged-mask access
+ * and other concurrent access to the YoYo context
+ * @active_regions_mask: Region mask staged by the last fired trigger, consumed
+ *			 by the next dump
+ * @active_regions_valid: Whether @active_regions_mask holds a staged mask; a
+ *			  dump with no staged mask collects all regions
  *
  * Stores the validation state and parsed TLV data for the optional YoYo
  * firmware configuration.
@@ -481,8 +485,13 @@ struct btintel_pcie_yoyo_ctx {
 	struct btintel_pcie_buf_alloc buf_alloc[BTINTEL_PCIE_MAX_BUF_ALLOC];
 	int			 num_buf_allocs;
 	struct hci_dev		 *hdev;
-	/* Serializes HCI command dispatch against YoYo cleanup */
+	/* Guards enabled and the staged region mask. The parsed lists are
+	 * built at probe and freed only on the probe error path or in
+	 * remove(), after the dump workers are drained.
+	 */
 	struct mutex		 lock;
+	u32			 active_regions_mask[BTINTEL_PCIE_REGION_LIST_SIZE];
+	bool			 active_regions_valid;
 };
 
 int  btintel_pcie_yoyo_init(struct btintel_pcie_yoyo_ctx *ctx);
@@ -499,6 +508,14 @@ const struct btintel_pcie_yoyo_trigger *
 btintel_pcie_yoyo_find_trigger(struct btintel_pcie_yoyo_ctx *ctx,
 			       enum btintel_pcie_dbg_timepoint tp);
 
+void btintel_pcie_yoyo_get_dram_regions_mask(struct btintel_pcie_yoyo_ctx *ctx,
+					     u32 *mask);
+
+const char *btintel_pcie_yoyo_tp_str(enum btintel_pcie_dbg_timepoint tp);
+
+bool btintel_pcie_yoyo_region_active(const u32 *dump_regions, u32 region_id);
+bool btintel_pcie_yoyo_is_fixed_region(u32 region_id);
+
 bool btintel_pcie_yoyo_region_configured(struct btintel_pcie_yoyo_ctx *ctx,
 					 u32 region_id);
 
-- 
2.53.0

