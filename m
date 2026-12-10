Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920430;
	b=rSEe+nQxrQBymw4HJecJCDArrCTd4GQIKntBP9eOjfcozZRUVuvsjzAn8ySEdvSs56+W
	 FJGWvczF45jXmqGY+5J5ZaRk37yxrZW2rqfUh76vfCQ83YM1BwBAnwm0Rad1tJLdjsg0p
	 qXeBUDWNJ1R0ifhiwPs3mdc06CQqQLPcaeu7cbea9s9gOX+sGsXmgBd9zPCeP0yNSiZ36
	 4CG5cCXOkI2ogRFkkUxRBsbp7DRnRkr5yOqKKvgeLiVVtNp26q3Aktv83vNxEh9lB4JzQ
	 4UHFNrgvA5wRZ3mL8Le0TfkRYruWbMlUTy2i8zGBeOkiw9Mra7uz8Z5A/6I+Qhb6lAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920430;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qmurxQTvA+gLuFjHz3okxhF35WY1/yvxGOqs+tKr+j0=;
	b=ldq/ArNeELXiBLa22o/Ku5jK+KurStNDOV5cfmjZOXTxTJcLuo4KREkkTGeN/gE/spQK
	 eko3n5AzoeD8fYtEfO+vuSUYCljuFjuj83owE1WBHEpXRefCN/edF5kNuiE8p3nwcqgvE
	 GVbABhHdO5gfHxDQX4lYa4Vxe2JftuffDN9W63m9qRgE39zVYR2L8igq40zmVCBL/A/T0
	 ZbDdFUyG6jyyf1WkvjWmt1xx0wiOJy1g/6BOhEYTAETWeOqJSRjzl/aOBXZaLITxLM7Ed
	 SdTWThBwhP82t58yuDpzenc3q/DRZE4JfD6VoUp/j2lFNdvYI7ACwnyzhXMRxWfKOVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="jjWM0o/j";
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84864606A330
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:33:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84864606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jjWM0o/j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796920429; x=1828456429;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=qmurxQTvA+gLuFjHz3okxhF35WY1/yvxGOqs+tKr+j0=;
  b=jjWM0o/jJpAszhAzWc5Tv8h96RWOFGLPl0FMwb1/crOQg6/6cbLROz+C
   NtsS6RLklmsAsf0xO/419NhXlGd7QXY0Qmhb1O5rFvn0w8pviMs4+sram
   wQQAm9QFMPJgJnTyBbXTPRv4Z23UjaPnOcr9mwwQpo+2YkDWjuxCASwFU
   ZtfUndqYWtPh9JaRmbE47pLxfOMZWvoRJMKYaqZVBGYLTn1BT7GctlqEa
   YZ09XKg4C+bhiOnW4LhfxgYqU9Y47S8GPbuJIw58SQ+r3ugRZ2RGqXuI1
   Qv8TYW62EBABWSq1Ufg4I1JTd1Laxq8ZzBjS0XQQlmPTtV0fHTbecHuq8
   w==;
X-CSE-ConnectionGUID: 0sKq/MwFTI64B9LmxPgJow==
X-CSE-MsgGUID: i+vwj9l3Tre1gGmXTcFoGw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5773780"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5773780"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 08:33:49 -0800
X-CSE-ConnectionGUID: 7pr1FU0fTOO29AxUnxtEWQ==
X-CSE-MsgGUID: /cOJV7LESaKzaLatP+lRBQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15841757"
Received: from weba0957.iind.intel.com (HELO WEBA0932.iind.intel.com) ([10.224.186.34])
  by orviesa001.jf.intel.com with ESMTP; 10 Dec 2026 08:33:47 -0800
From: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: chethan.tumkur.narayan@intel.com,
	kiran.k@intel.com,
	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
Subject: [PATCH v9 2/2] Bluetooth: btintel_pcie: Add TOP silent reset support
Date: Thu, 10 Dec 2026 22:02:35 +0530
Message-ID: <20261210163235.4149575-2-chandrashekar.devegowda@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210163235.4149575-1-chandrashekar.devegowda@intel.com>
References: <20261210163235.4149575-1-chandrashekar.devegowda@intel.com>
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

Add TOP silent reset as a lighter alternative to PLDR on HW >= SCP2
(except BZRIW) with subsystem ID PEP; other devices keep using PLDR.

After the FLR reprobe, replay the Intel soft reset with the cached
boot_addr, wait for the GP1 mailbox event and boot stage 0, then request
a final FLR. Any failure falls back to PLDR.

A WiFi-initiated request is not rate limited and makes BT follow with
PLDR; BT stays halted until then. Reset requests are serialized against
setup() by reset_gate_lock, and GP1 is unmasked on all variants.

Also fix existing reset paths that the new flow depends on:
 - drop the pci_dev reference when disable_work_sync() cancels
   reset_work
 - check the result of btintel_pcie_perform_pldr()
 - use pci_dev_trylock() in acpi_reset_method() to avoid an ABBA
   deadlock with the PCI core
 - check device_is_bound() after reprobing the BT device
 - avoid a duplicate recovery entry and take the list lock with irqsave
 - mask GP1 and flush mbox_work on the way into D3
 - release the dump guards and redeliver a hardware exception after a
   failed reset

Signed-off-by: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
---
Changes in v9:
- Serialize reset requests against setup() with reset_gate_lock, and
  take the WiFi halt and the PLDR escalation under it.
- Release the WiFi halt and the dump guards when a reset fails, and
  redeliver a hardware exception that a failed reset drained.
- Mask GP1 and flush mbox_work around suspend, and keep a masked GP1
  cause latched until the unmask.
- Clear stale TOP reset mailbox state, and answer a target access
  mailbox only after setup completed.
- Retry pci_dev_trylock() briefly in acpi_reset_method(), and stop
  retrying once remove() waits for reset_work.
- Run the TOP reset only when btintel_boot() stopped for it.
- Halt the core for a WiFi PLDR request also when another recovery
  is already in flight.

v8: https://lore.kernel.org/linux-bluetooth/20261207143213.3804076-1-chandrashekar.devegowda@intel.com/
v7: https://lore.kernel.org/linux-bluetooth/20261119174014.3355314-1-chandrashekar.devegowda@intel.com/
v6: https://lore.kernel.org/linux-bluetooth/20261113052538.3030771-1-chandrashekar.devegowda@intel.com/
v5: https://lore.kernel.org/linux-bluetooth/20261111193103.2992252-1-chandrashekar.devegowda@intel.com/
v4: https://lore.kernel.org/linux-bluetooth/20261027151930.386971-1-chandrashekar.devegowda@intel.com/
v3: https://lore.kernel.org/linux-bluetooth/20261027054408.318002-1-chandrashekar.devegowda@intel.com/
v2: https://lore.kernel.org/linux-bluetooth/20261023094033.212251-1-chandrashekar.devegowda@intel.com/
v1: https://lore.kernel.org/linux-bluetooth/20261014114752.174669-1-chandrashekar.devegowda@intel.com/

 drivers/bluetooth/btintel_pcie.c | 982 ++++++++++++++++++++++++++++---
 drivers/bluetooth/btintel_pcie.h |  52 +-
 2 files changed, 944 insertions(+), 90 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 2ed0cf459e1c..2a664e1e90c4 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -77,6 +77,7 @@ MODULE_DEVICE_TABLE(pci, btintel_pcie_table);
 
 struct btintel_pcie_dev_recovery {
 	struct list_head list;
+	unsigned long flags;
 	u8 count;
 	time64_t last_error;
 	char name[];
@@ -102,6 +103,11 @@ struct btintel_pcie_dev_recovery {
 
 #define BTINTEL_PCIE_RESET_WINDOW_SECS		5
 #define BTINTEL_PCIE_FLR_MAX_RETRY	1
+#define BTINTEL_PCIE_TOP_RESET_INTERVAL_MS	250
+#define BTINTEL_PCIE_RESET_BUSY_RETRIES	25
+#define BTINTEL_PCIE_RESET_BUSY_DELAY_MS	20
+#define BTINTEL_PCIE_TOP_RESET_ROLE_SWITCH_MS	5000
+#define BTINTEL_PCIE_TOP_RESET_FALLBACK_MS	250
 
 /* Alive interrupt context */
 enum {
@@ -665,6 +671,16 @@ static inline void btintel_pcie_dump_debug_registers(struct hci_dev *hdev)
 
 static inline bool btintel_pcie_in_d3(struct btintel_pcie_data *data);
 static void btintel_pcie_user_dump_req_worker(struct work_struct *work);
+static void btintel_pcie_reset_ia(struct btintel_pcie_data *data);
+static int btintel_pcie_start_rx(struct btintel_pcie_data *data);
+static void btintel_pcie_synchronize_irqs(struct btintel_pcie_data *data);
+static struct btintel_pcie_dev_recovery *
+btintel_pcie_get_recovery(struct pci_dev *pdev, struct device *dev);
+static bool btintel_pcie_queue_reset(struct btintel_pcie_data *data,
+				     enum btintel_pcie_reset_type type,
+				     bool gated, bool wifi);
+static bool btintel_pcie_request_reset(struct btintel_pcie_data *data,
+				       enum btintel_pcie_reset_type type);
 
 static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 				  struct sk_buff *skb, u32 pkt_type, u16 opcode)
@@ -673,6 +689,7 @@ static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 	u16 tfd_index;
 	u32 old_ctxt;
 	bool wait_on_alive = false;
+	bool top_rom = false;
 	struct hci_dev *hdev = data->hdev;
 
 	struct txq *txq = &data->txq;
@@ -694,7 +711,20 @@ static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 	wait_on_alive = (pkt_type == BTINTEL_PCIE_HCI_CMD_PKT &&
 		(opcode == BTINTEL_HCI_OP_RESET || opcode == HCI_OP_RESET));
 
-	if (wait_on_alive) {
+	/* After TOP reset the controller is in ROM; no alive interrupt follows */
+	if (wait_on_alive && test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags)) {
+		u32 stage = btintel_pcie_rd_reg32(data,
+						  BTINTEL_PCIE_CSR_BOOT_STAGE_REG);
+
+		top_rom = (stage & BTINTEL_PCIE_CSR_BOOT_STAGE_ROM) &&
+			  !(stage & (BTINTEL_PCIE_CSR_BOOT_STAGE_IML |
+				     BTINTEL_PCIE_CSR_BOOT_STAGE_OPFW));
+	}
+
+	if (top_rom) {
+		/* Set before the doorbell so GP0 never sees a transient context */
+		data->alive_intr_ctxt = BTINTEL_PCIE_FW_DL;
+	} else if (wait_on_alive) {
 		data->gp0_received = false;
 		old_ctxt = data->alive_intr_ctxt;
 		data->alive_intr_ctxt =
@@ -735,6 +765,17 @@ static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 		return -ETIME;
 	}
 
+	if (top_rom) {
+		/* No alive interrupt follows in ROM, so do what the GP0 alive
+		 * handler does for submit_rx. TX completion is flushed first;
+		 * no RX event can be in flight until start_rx() reposts the
+		 * buffers.
+		 */
+		btintel_pcie_synchronize_irqs(data);
+		btintel_pcie_reset_ia(data);
+		return btintel_pcie_start_rx(data);
+	}
+
 	if (wait_on_alive) {
 		ret = wait_event_timeout(data->gp0_wait_q,
 					 data->gp0_received,
@@ -2558,11 +2599,18 @@ static int btintel_parse_mbox_tlv(struct btintel_pcie_data *data)
 
 static void btintel_pcie_msix_gp1_handler(struct btintel_pcie_data *data)
 {
+	ktime_t calltime, delta, rettime;
+	unsigned long long duration;
+	bool top_reset_mbox = false;
 	bool target_access = false;
+	bool mbox2_status;
 	u32 addr = 0, size = 0;
 
+	calltime = ktime_get();
+
 	/* Read the Mail box status and registers */
 	data->mbox.mbox_status = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MBOX_STATUS_REG);
+	mbox2_status = data->mbox.mbox_status & BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX2;
 	if (data->mbox.mbox_status & BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX1) {
 		data->mbox.mbox1 = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MBOX_1_REG);
 		if (data->mbox.mbox1 ==
@@ -2570,14 +2618,29 @@ static void btintel_pcie_msix_gp1_handler(struct btintel_pcie_data *data)
 			if (data->log_mask & BTINTEL_PCIE_LOG_MBOX)
 				bt_dev_info(data->hdev,
 					    "mailbox for target access");
+			clear_bit(BTINTEL_PCIE_TOP_RESET_MBOX1_PENDING,
+				  &data->flags);
 			target_access = true;
+		} else if (data->mbox.mbox1 == BTINTEL_PCIE_TOP_SILENT_RESET) {
+			if (mbox2_status)
+				top_reset_mbox = true;
+			else
+				set_bit(BTINTEL_PCIE_TOP_RESET_MBOX1_PENDING,
+					&data->flags);
+		} else {
+			clear_bit(BTINTEL_PCIE_TOP_RESET_MBOX1_PENDING,
+				  &data->flags);
 		}
 	}
 
-	if (data->mbox.mbox_status & BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX2) {
-		data->mbox.mbox2 = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MBOX_2_REG);
+	if (mbox2_status) {
+		data->mbox.mbox2 = btintel_pcie_rd_reg32(data,
+							 BTINTEL_PCIE_CSR_MBOX_2_REG);
 		if (target_access)
 			addr = data->mbox.mbox2;
+		if (test_and_clear_bit(BTINTEL_PCIE_TOP_RESET_MBOX1_PENDING,
+				       &data->flags))
+			top_reset_mbox = true;
 	}
 
 	if (data->mbox.mbox_status & BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX3) {
@@ -2596,7 +2659,11 @@ static void btintel_pcie_msix_gp1_handler(struct btintel_pcie_data *data)
 			    data->mbox.mbox2, data->mbox.mbox3,
 			    data->mbox.mbox4);
 
+	/* Target access is a runtime request; before setup completes GP1 was
+	 * not delivered at all, so leave it unanswered as before.
+	 */
 	if (target_access &&
+	    test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags) &&
 	    !test_and_set_bit(BTINTEL_PCIE_MAIL_BOX_INTR,
 				   &data->flags)) {
 		WRITE_ONCE(data->debug_table_addr, addr);
@@ -2607,10 +2674,107 @@ static void btintel_pcie_msix_gp1_handler(struct btintel_pcie_data *data)
 				  &data->flags);
 	}
 
+	/* Handle SCU state change inline, just log it */
+	if ((data->mbox.mbox_status & BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX1) &&
+	    data->mbox.mbox1 == BTINTEL_PCIE_CNVI_SCU_REG_MAIN_FSM_STICKY &&
+	    mbox2_status) {
+		if (data->mbox.mbox2 == BTINTEL_PCIE_SCU_CORE_IDLE_SET)
+			bt_dev_dbg(data->hdev, "TOP reset SCU CORE IDLE set");
+		if (data->mbox.mbox2 == BTINTEL_PCIE_SCU_CORE_IDLE_RESET)
+			bt_dev_dbg(data->hdev, "TOP reset SCU CORE IDLE reset");
+	}
+
+	/* Handle TOP silent reset mbox notification inline */
+	if (top_reset_mbox) {
+		u32 expires = BTINTEL_PCIE_TOP_RESET_INTERVAL_MS;
+		struct hci_dev *hdev = READ_ONCE(data->hdev);
+		struct btintel_pcie_dev_recovery *rec;
+		u32 reg;
+
+		rec = btintel_pcie_get_recovery(data->pdev,
+						hdev ? &hdev->dev : NULL);
+		if (!rec) {
+			bt_dev_err(hdev,
+				   "TOP reset: failed to get recovery data");
+			goto skip_top_reset;
+		}
+
+		switch (data->mbox.mbox2) {
+		case BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST:
+			bt_dev_info(hdev,
+				    "TOP reset request from WiFi, triggering PLDR");
+			/* A WiFi request is part of its own TOP reset flow and
+			 * must be answered, so it is not rate limited here.
+			 */
+			set_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING,
+				&rec->flags);
+			/* Order against the TOP_RESET and SETUP_DONE tests */
+			smp_mb__after_atomic();
+			if (!test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags)) {
+				bt_dev_info(hdev,
+					    "BT is follower, triggering PLDR");
+				btintel_pcie_queue_reset(data,
+							 BTINTEL_PCIE_IOSF_PRR_PLDR,
+							 true, true);
+				goto skip_top_reset;
+			}
+			set_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED,
+				&rec->flags);
+			break;
+		case BTINTEL_PCIE_TOP_RESET_WIFI_ACK:
+			bt_dev_info(hdev, "TOP reset ack from WiFi");
+			break;
+		case BTINTEL_PCIE_TOP_RESET_WIFI_NACK:
+			bt_dev_info(hdev, "TOP reset NACK from WiFi");
+			set_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED, &rec->flags);
+			break;
+		case BTINTEL_PCIE_TOP_RESET_WIFI_REQ_ROLE_SWITCH:
+			bt_dev_info(hdev,
+				    "TOP reset WIFI_REQ_ROLE_SWITCH");
+			expires = BTINTEL_PCIE_TOP_RESET_ROLE_SWITCH_MS;
+			reg = btintel_pcie_rd_reg32(data,
+						    BTINTEL_PCIE_CSR_RESET_DEBUG_AD);
+			if (reg == BTINTEL_PCIE_TOP_RESET_DBG_RESET_REG)
+				bt_dev_dbg(hdev,
+					   "TOP reset initiated by WiFi");
+			break;
+		case BTINTEL_PCIE_TOP_RESET_WIFI_NO_RESPONSE:
+			bt_dev_err(hdev, "TOP reset WIFI_NO_RESPONSE");
+			set_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED, &rec->flags);
+			break;
+		case BTINTEL_PCIE_TOP_RESET_WIFI_RESPONSE_INVALID:
+			bt_dev_err(hdev,
+				   "TOP reset WIFI_RESPONSE_INVALID");
+			set_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED, &rec->flags);
+			break;
+		default:
+			bt_dev_err(hdev,
+				   "TOP reset with undefined MBOX2 0x%8.8x",
+				   data->mbox.mbox2);
+			set_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED, &rec->flags);
+			break;
+		}
+
+		/* A later event must not shorten an earlier role switch timeout */
+		expires = max(expires, READ_ONCE(data->top_reset_expires));
+		WRITE_ONCE(data->top_reset_expires, expires);
+		smp_mb__before_atomic(); /* Publish expires before the flag */
+		set_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET, &rec->flags);
+		bt_dev_info(hdev,
+			    "TOP reset timer expires in %u ms", expires);
+		wake_up(&data->gp0_wait_q);
+	}
+
+skip_top_reset:
 	/* Mailbox is read, ack to FW */
 	btintel_pcie_set_reg_bits(data,
 				  BTINTEL_PCIE_CSR_IPC_DOORBELL_VEC_REG,
 				  BTINTEL_PCIE_CSR_DOORBELL_MBOX_READ_CONFIRM);
+
+	rettime = ktime_get();
+	delta = ktime_sub(rettime, calltime);
+	duration = ktime_to_us(delta);
+	bt_dev_dbg(data->hdev, "Mailbox acked in %llu usecs", duration);
 }
 
 /* This function handles the MSI-X interrupt for gp0 cause (bit 0 in
@@ -2678,9 +2842,9 @@ static void btintel_pcie_msix_gp0_handler(struct btintel_pcie_data *data)
 		signal_waitq = true;
 		break;
 	case BTINTEL_PCIE_FW_DL:
-		/* Error case is already handled. Ideally control shall not
-		 * reach here
-		 */
+		/* Wake the TOP reset boot-stage wait */
+		if (test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags))
+			signal_waitq = true;
 		break;
 	case BTINTEL_PCIE_INTEL_HCI_RESET1:
 		if (btintel_pcie_in_op(data)) {
@@ -3282,6 +3446,8 @@ static void btintel_pcie_msix_fw_trigger_handler(struct btintel_pcie_data *data)
 
 static void btintel_pcie_msix_hw_exp_handler(struct btintel_pcie_data *data)
 {
+	unsigned long flags;
+
 	bt_dev_err(data->hdev, "Received hw exception interrupt");
 
 	/* A halted core cannot answer a pending doorbell */
@@ -3291,9 +3457,18 @@ static void btintel_pcie_msix_hw_exp_handler(struct btintel_pcie_data *data)
 	 * set once on first HW exception and cleared only by re-probe
 	 * (data is reallocated), so it also serializes hwexp_work
 	 * scheduling without needing a separate bit.
+	 *
+	 * A WiFi halt is not an exception; take it over so that the exception
+	 * is handled and a failed PLDR leaves the core halted. This is decided
+	 * under reset_gate_lock, as reset_failed() releases that halt there.
 	 */
-	if (test_and_set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
+	spin_lock_irqsave(&data->reset_gate_lock, flags);
+	if (test_and_set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) &&
+	    !test_and_clear_bit(BTINTEL_PCIE_WIFI_HALT, &data->flags)) {
+		spin_unlock_irqrestore(&data->reset_gate_lock, flags);
 		return;
+	}
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
 
 	/* Queue companion coredump first so it is appended after hwexp_work
 	 * on the ordered @dump_workqueue (preserves the original
@@ -3302,6 +3477,10 @@ static void btintel_pcie_msix_hw_exp_handler(struct btintel_pcie_data *data)
 	btintel_pcie_queue_coredump(data, BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT,
 				    BTINTEL_PCIE_TP_FW_ASSERT);
 
+	/* Stays set if a reset drains the work first, so that reset_failed()
+	 * can deliver the exception
+	 */
+	set_bit(BTINTEL_PCIE_HWEXP_PENDING, &data->flags);
 	queue_work(data->dump_workqueue, &data->hwexp_work);
 }
 
@@ -3347,7 +3526,7 @@ static void btintel_pcie_hwexp_worker(struct work_struct *work)
 					struct btintel_pcie_data, hwexp_work);
 
 	if (!data->hdev)
-		return;
+		goto out;
 
 	/* Unlike usb products, controller will not send hardware exception
 	 * event on exception. Instead controller writes the hardware event
@@ -3360,6 +3539,8 @@ static void btintel_pcie_hwexp_worker(struct work_struct *work)
 	 * is needed here.
 	 */
 	btintel_pcie_read_hwexp(data);
+out:
+	clear_bit(BTINTEL_PCIE_HWEXP_PENDING, &data->flags);
 }
 
 static void btintel_pcie_fwtrigger_worker(struct work_struct *work)
@@ -3694,17 +3875,23 @@ static irqreturn_t btintel_pcie_irq_msix_handler(int irq, void *dev_id)
 {
 	struct msix_entry *entry = dev_id;
 	struct btintel_pcie_data *data = btintel_pcie_get_data(entry);
-	u32 intr_fh, intr_hw, hw_mask;
+	u32 intr_fh, intr_hw, hw_mask, masked_gp1;
 
 	spin_lock(&data->irq_lock);
 	intr_fh = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MSIX_FH_INT_CAUSES);
 	intr_hw = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES);
 	hw_mask = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK);
 
-	/* Clear causes registers to avoid being handling the same cause */
+	/* Clear causes registers to avoid being handling the same cause. A
+	 * masked GP1 stays latched, so that a request that arrives during
+	 * suspend is taken once it is unmasked.
+	 */
+	masked_gp1 = hw_mask & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1;
 	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_FH_INT_CAUSES, intr_fh);
-	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES, intr_hw);
+	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES,
+			      intr_hw & ~masked_gp1);
 	spin_unlock(&data->irq_lock);
+	intr_hw &= ~masked_gp1;
 
 	if (unlikely(!(intr_fh | intr_hw))) {
 		/* Ignore interrupt, inta == 0 */
@@ -3825,6 +4012,7 @@ static struct btintel_pcie_causes_list causes_list[] = {
 	{ BTINTEL_PCIE_MSIX_FH_INT_CAUSES_0,	BTINTEL_PCIE_CSR_MSIX_FH_INT_MASK,	0x00 },
 	{ BTINTEL_PCIE_MSIX_FH_INT_CAUSES_1,	BTINTEL_PCIE_CSR_MSIX_FH_INT_MASK,	0x01 },
 	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP0,	BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,	0x20 },
+	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1,	BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,	0x21 },
 	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP2,	BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,	0x22 },
 	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,	0x23 },
 	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_FWTRIG, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,	0x25 },
@@ -4493,6 +4681,23 @@ static void btintel_pcie_mask_fwtrig(struct btintel_pcie_data *data)
 	spin_unlock(&data->irq_lock);
 }
 
+/* A mailbox cause that latches while masked is taken once it is unmasked */
+static void btintel_pcie_mask_gp1(struct btintel_pcie_data *data)
+{
+	spin_lock(&data->irq_lock);
+	btintel_pcie_set_reg_bits(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,
+				  BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1);
+	spin_unlock(&data->irq_lock);
+}
+
+static void btintel_pcie_unmask_gp1(struct btintel_pcie_data *data)
+{
+	spin_lock(&data->irq_lock);
+	btintel_pcie_clr_reg_bits(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,
+				  BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1);
+	spin_unlock(&data->irq_lock);
+}
+
 static void btintel_pcie_unmask_fwtrig(struct btintel_pcie_data *data)
 {
 	spin_lock(&data->irq_lock);
@@ -4722,11 +4927,177 @@ static int btintel_pcie_setup_internal(struct hci_dev *hdev,
 	return err;
 }
 
+static bool btintel_pcie_top_reset_done(struct btintel_pcie_data *data,
+					struct btintel_pcie_dev_recovery *rec)
+{
+	return !btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_BOOT_STAGE_REG) ||
+	       test_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED, &rec->flags);
+}
+
+static int btintel_pcie_do_top_reset(struct btintel_pcie_data *data,
+				     struct hci_dev *hdev)
+{
+	struct btintel_data *intel_data = hci_get_priv(hdev);
+	enum btintel_pcie_reset_type reset_type;
+	struct btintel_pcie_dev_recovery *rec;
+	u32 expires, latest;
+	long ret;
+	bool failed, wifi_pending;
+	u32 reg;
+	int err;
+
+	rec = btintel_pcie_get_recovery(data->pdev, &hdev->dev);
+	if (!rec) {
+		bt_dev_err(hdev, "TOP reset: no recovery data; doing PLDR");
+		reset_type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+		goto done;
+	}
+
+	/* Set scratch register to indicate TOP silent reset to FW */
+	btintel_pcie_set_reg_bits(data, BTINTEL_PCIE_CSR_FUNC_SCRATCH_CSR,
+				  BTINTEL_PCIE_CSR_FUNC_SCRATCH_TOP_SILENT_RESET);
+
+	/* Clear mbox flag before sending reset to avoid race with ISR */
+	clear_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET, &rec->flags);
+	clear_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED, &rec->flags);
+	/* Drop the state of an earlier flow: a half-seen mbox1 must not pair
+	 * with a later mbox2, and an old timeout must not extend this one.
+	 */
+	clear_bit(BTINTEL_PCIE_TOP_RESET_MBOX1_PENDING, &data->flags);
+	WRITE_ONCE(data->top_reset_expires, 0);
+
+	if (test_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING, &rec->flags)) {
+		bt_dev_info(hdev, "TOP reset: WiFi PLDR pending; doing PLDR");
+		reset_type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+		goto done;
+	}
+
+	if (!intel_data->boot_addr) {
+		bt_dev_err(hdev, "TOP reset: no boot address; doing PLDR");
+		reset_type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+		goto done;
+	}
+
+	err = btintel_send_intel_reset(hdev, intel_data->boot_addr);
+	if (err) {
+		bt_dev_err(hdev, "Intel Soft Reset failed (%d)", err);
+		reset_type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+		goto done;
+	}
+
+	/* First wait: wait for initial mbox event from FW */
+	ret = wait_event_timeout(data->gp0_wait_q,
+				 test_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET, &rec->flags),
+				 msecs_to_jiffies(BTINTEL_PCIE_TOP_RESET_FALLBACK_MS));
+
+	if (!ret) {
+		bt_dev_warn(hdev,
+			    "TOP reset: no mbox received within %u ms; doing PLDR",
+			    BTINTEL_PCIE_TOP_RESET_FALLBACK_MS);
+		reset_type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+		goto done;
+	}
+
+	/* Second wait: mbox received, wait for boot_stage == 0 using the
+	 * timeout determined by the GP1 handler based on mbox2.
+	 */
+	smp_rmb(); /* Pairs with smp_mb__before_atomic() in the GP1 handler */
+	expires = READ_ONCE(data->top_reset_expires);
+	ret = wait_event_timeout(data->gp0_wait_q,
+				 btintel_pcie_top_reset_done(data, rec),
+				 msecs_to_jiffies(expires));
+	latest = READ_ONCE(data->top_reset_expires);
+	if (!ret && latest > expires)
+		ret = wait_event_timeout(data->gp0_wait_q,
+					 btintel_pcie_top_reset_done(data, rec),
+					 msecs_to_jiffies(latest - expires));
+
+	reg = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_BOOT_STAGE_REG);
+	bt_dev_info(hdev, "After side band reset boot-stage: 0x%8.8x", reg);
+
+	failed = test_and_clear_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED,
+				    &rec->flags) ||
+		 test_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING, &rec->flags);
+	if ((!ret && reg != 0) || failed) {
+		bt_dev_warn(hdev,
+			    "TOP reset failed (boot_stage:0x%08x), triggering PLDR",
+			    reg);
+		reset_type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+	} else {
+		reset_type = BTINTEL_PCIE_IOSF_PRR_FLR;
+	}
+
+done:
+	if (rec)
+		clear_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET, &rec->flags);
+	clear_bit(BTINTEL_PCIE_TOP_RESET_MBOX1_PENDING, &data->flags);
+	btintel_clear_flag(hdev, INTEL_TOP_RESET);
+	btintel_pcie_clr_reg_bits(data, BTINTEL_PCIE_CSR_FUNC_SCRATCH_CSR,
+				  BTINTEL_PCIE_CSR_FUNC_SCRATCH_TOP_SILENT_RESET);
+
+	wifi_pending = rec &&
+		       test_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING, &rec->flags);
+	if (wifi_pending)
+		reset_type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+
+	if (!btintel_pcie_queue_reset(data, reset_type, false, wifi_pending)) {
+		/* No reprobe will follow; let a PLDR request through. Open the
+		 * gate before dropping TOP_RESET so that a GP1 request cannot
+		 * see both clear.
+		 */
+		set_bit(BTINTEL_PCIE_PLDR_RETRY, &data->flags);
+		smp_mb__after_atomic(); /* Pairs with GP1 handler */
+		clear_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+		return -EIO;
+	}
+
+	/* The TOP flow can outlast the recovery window; restart it so that
+	 * an error right after the final FLR escalates to PLDR.
+	 */
+	if (reset_type == BTINTEL_PCIE_IOSF_PRR_FLR) {
+		rec->last_error = ktime_get_boottime_seconds();
+		set_bit(BTINTEL_PCIE_REC_TOP_RESET_DONE, &rec->flags);
+	}
+
+	/* Fail the open; reset_work reprobes the device */
+	return -ECANCELED;
+}
+
 static int btintel_pcie_setup(struct hci_dev *hdev)
 {
-	int err, fw_dl_retry = 0;
 	struct btintel_pcie_data *data = hci_get_drvdata(hdev);
-	bool fips_crc_failed;
+	struct btintel_pcie_dev_recovery *rec;
+	int err, fw_dl_retry = 0;
+	bool pldr_retry = false, fips_crc_failed, reset_queued;
+	unsigned long flags;
+
+	/* Either a reset is queued, or the gates are closed before any async
+	 * requester can queue one; queue_reset() tests them under the same
+	 * lock. SETUP_DONE is cleared as well, as setup() can run again on
+	 * this device after an open failed without a reprobe. A queued reset
+	 * reprobes the device and consumes the TOP reset intent kept in
+	 * rec->flags, so leave it for the reprobed instance and keep the
+	 * gates as they are.
+	 */
+	spin_lock_irqsave(&data->reset_gate_lock, flags);
+	reset_queued = test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags);
+	if (!reset_queued) {
+		clear_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags);
+		clear_bit(BTINTEL_PCIE_SETUP_FAILED, &data->flags);
+		pldr_retry = test_and_clear_bit(BTINTEL_PCIE_PLDR_RETRY,
+						&data->flags);
+	}
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+	if (reset_queued)
+		return -ECANCELED;
+
+	/* Restore TOP reset intent saved across device_reprobe() */
+	rec = btintel_pcie_get_recovery(data->pdev, &hdev->dev);
+	if (rec && test_and_clear_bit(BTINTEL_PCIE_REC_TOP_RESET_PENDING,
+				      &rec->flags)) {
+		set_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+		btintel_set_flag(hdev, INTEL_TOP_RESET);
+	}
 
 	/* hci_register_dev() only queues setup(), so it can run before
 	 * setup_hdev() returns. hdev is registered by now; publish it so RX
@@ -4738,7 +5109,14 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 
 	while ((err = btintel_pcie_setup_internal(hdev, &fips_crc_failed)) &&
 	       fw_dl_retry++ < 1) {
-		if (fips_crc_failed)
+		/* -ENODEV comes from send_frame() when the core is halted or
+		 * a reset is in flight; the reset owns the recovery, so do not
+		 * race it with a firmware download retry.
+		 */
+		if (err == -ENODEV || fips_crc_failed || pldr_retry ||
+		    test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags) ||
+		    (rec && test_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING,
+				     &rec->flags)))
 			break;
 
 		bt_dev_err(hdev, "Firmware download retry count: %d",
@@ -4763,6 +5141,51 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 		btintel_pcie_start_rx(data);
 	}
 
+	/* btintel_boot() drops INTEL_TOP_RESET when it stops for the TOP flow */
+	if (err == -ECANCELED && test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags) &&
+	    !btintel_test_flag(hdev, INTEL_TOP_RESET))
+		return btintel_pcie_do_top_reset(data, hdev);
+
+	if (err) {
+		/* Open the PLDR gate before testing the WiFi request so that
+		 * either this path or the GP1 handler queues the PLDR. Use
+		 * SETUP_FAILED rather than PLDR_RETRY, which the next setup()
+		 * would take as a failed PLDR and skip its firmware retry.
+		 */
+		set_bit(BTINTEL_PCIE_SETUP_FAILED, &data->flags);
+		smp_mb__after_atomic(); /* Pairs with GP1 handler */
+		/* The first lookup can fail; look again after the gate opens */
+		if (!rec)
+			rec = btintel_pcie_get_recovery(data->pdev, &hdev->dev);
+		if (pldr_retry ||
+		    test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags) ||
+		    (rec && test_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING,
+				     &rec->flags))) {
+			bt_dev_err(hdev,
+				   "TOP silent reset setup failed (%d), doing PLDR",
+				   err);
+			if (btintel_pcie_queue_reset(data,
+						     BTINTEL_PCIE_IOSF_PRR_PLDR,
+						     false,
+						     rec &&
+						     test_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING,
+							      &rec->flags)))
+				return -ECANCELED;
+
+			/* A requester that saw the open gate queued a reset
+			 * first; it owns the recovery from here.
+			 */
+			if (test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS,
+				     &data->flags))
+				return -ECANCELED;
+
+			/* No reprobe will follow; a later reset must be PLDR */
+			set_bit(BTINTEL_PCIE_PLDR_RETRY, &data->flags);
+			clear_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+			btintel_clear_flag(hdev, INTEL_TOP_RESET);
+		}
+	}
+
 	if (!err) {
 		/* Fatal error test mode: arm the post-setup injection before
 		 * SETUP_DONE so the rfkill work cannot inject a fault ahead of
@@ -4770,7 +5193,37 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 		 */
 		if (btintel_pcie_fatal_err_testmode_active(data))
 			set_bit(BTINTEL_PCIE_FATAL_ERR_POST_SETUP_PENDING, &data->flags);
+		clear_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+		btintel_clear_flag(hdev, INTEL_TOP_RESET);
 		set_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags);
+		smp_mb__after_atomic(); /* Pairs with GP1 handler */
+		if (!rec)
+			rec = btintel_pcie_get_recovery(data->pdev, &hdev->dev);
+		if (rec && test_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING,
+				    &rec->flags)) {
+			/* Open the PLDR gate as the failure path does, under the
+			 * lock that orders it against the requesters.
+			 */
+			spin_lock_irqsave(&data->reset_gate_lock, flags);
+			clear_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags);
+			clear_bit(BTINTEL_PCIE_FATAL_ERR_POST_SETUP_PENDING,
+				  &data->flags);
+			set_bit(BTINTEL_PCIE_SETUP_FAILED, &data->flags);
+			spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+
+			if (!btintel_pcie_queue_reset(data,
+						      BTINTEL_PCIE_IOSF_PRR_PLDR,
+						      false, true) &&
+			    !test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS,
+				      &data->flags)) {
+				/* No reprobe will follow; a later reset must
+				 * be PLDR
+				 */
+				set_bit(BTINTEL_PCIE_PLDR_RETRY, &data->flags);
+			}
+			return -ECANCELED;
+		}
+
 		set_bit(BTINTEL_PCIE_HW_RFKILL_STATE_CHECK, &data->flags);
 		btintel_pcie_unmask_hw_rfkill(data);
 		btintel_delayed_hw_rfkill(data, true);
@@ -4791,19 +5244,21 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 static struct btintel_pcie_dev_recovery *
 btintel_pcie_get_recovery(struct pci_dev *pdev, struct device *dev)
 {
+	struct hci_dev *hdev = dev ? to_hci_dev(dev) : NULL;
 	struct btintel_pcie_dev_recovery *tmp, *data = NULL;
 	const char *name = pci_name(pdev);
 	const size_t name_len = strlen(name) + 1;
-	struct hci_dev *hdev = to_hci_dev(dev);
+	unsigned long flags;
 
-	spin_lock(&btintel_pcie_recovery_lock);
+	/* Also called from the GP1 irq thread */
+	spin_lock_irqsave(&btintel_pcie_recovery_lock, flags);
 	list_for_each_entry(tmp, &btintel_pcie_recovery_list, list) {
 		if (strcmp(tmp->name, name))
 			continue;
 		data = tmp;
 		break;
 	}
-	spin_unlock(&btintel_pcie_recovery_lock);
+	spin_unlock_irqrestore(&btintel_pcie_recovery_lock, flags);
 
 	if (data) {
 		bt_dev_dbg(hdev, "Found restart data for BDF: %s", data->name);
@@ -4815,9 +5270,17 @@ btintel_pcie_get_recovery(struct pci_dev *pdev, struct device *dev)
 		return NULL;
 
 	strscpy(data->name, name, name_len);
-	spin_lock(&btintel_pcie_recovery_lock);
+	spin_lock_irqsave(&btintel_pcie_recovery_lock, flags);
+	/* Recheck: another caller may have added this BDF meanwhile */
+	list_for_each_entry(tmp, &btintel_pcie_recovery_list, list) {
+		if (strcmp(tmp->name, name))
+			continue;
+		spin_unlock_irqrestore(&btintel_pcie_recovery_lock, flags);
+		kfree(data);
+		return tmp;
+	}
 	list_add_tail(&data->list, &btintel_pcie_recovery_list);
-	spin_unlock(&btintel_pcie_recovery_lock);
+	spin_unlock_irqrestore(&btintel_pcie_recovery_lock, flags);
 
 	return data;
 }
@@ -4834,30 +5297,29 @@ static void btintel_pcie_free_restart_list(void)
 }
 
 static void btintel_pcie_inc_recovery_count(struct pci_dev *pdev,
-					    struct device *dev)
+					    struct device *dev, time64_t now)
 {
 	struct btintel_pcie_dev_recovery *data;
-	time64_t retry_window;
 
 	data = btintel_pcie_get_recovery(pdev, dev);
 	if (!data)
 		return;
 
-	retry_window = ktime_get_boottime_seconds() - data->last_error;
-	if (data->count == 0) {
-		data->last_error = ktime_get_boottime_seconds();
-		data->count++;
-	} else if (retry_window < BTINTEL_PCIE_RESET_WINDOW_SECS &&
-		   data->count <= BTINTEL_PCIE_FLR_MAX_RETRY) {
+	/* An attempt after the window expired opens a new window, so that
+	 * hw_error() can see it as the previous attempt.
+	 */
+	if (data->count == 0 ||
+	    now - data->last_error >= BTINTEL_PCIE_RESET_WINDOW_SECS) {
+		data->last_error = now;
+		data->count = 1;
+	} else if (data->count <= BTINTEL_PCIE_FLR_MAX_RETRY) {
 		data->count++;
-	} else if (retry_window > BTINTEL_PCIE_RESET_WINDOW_SECS) {
-		data->last_error = 0;
-		data->count = 0;
 	}
 }
 
 #ifdef CONFIG_ACPI
-static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data)
+static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data,
+					  struct pci_dev *wifi)
 {
 	union acpi_object *obj, argv4;
 	acpi_handle handle;
@@ -4888,6 +5350,31 @@ static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data)
 		return -ENODEV;
 	}
 
+	/* Unbind may hold the device lock while waiting for reset_work. */
+	if (!pci_dev_trylock(data->pdev))
+		return -EAGAIN;
+
+	if (wifi) {
+		int i = 0;
+
+		pci_dev_unlock(data->pdev);
+		device_release_driver(&wifi->dev);
+		/* Brief PM contention should not cost another WiFi unbind and
+		 * reprobe cycle on every retry of the caller, so a failure
+		 * here is not reported as busy.
+		 */
+		while (!pci_dev_trylock(data->pdev)) {
+			if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags) ||
+			    i++ >= BTINTEL_PCIE_RESET_BUSY_RETRIES) {
+				if (device_reprobe(&wifi->dev))
+					BT_ERR("WiFi reprobe failed for BDF:%s",
+					       pci_name(wifi));
+				return -EBUSY;
+			}
+			msleep(BTINTEL_PCIE_RESET_BUSY_DELAY_MS);
+		}
+	}
+
 	argv4.buffer.type = ACPI_TYPE_BUFFER;
 	argv4.buffer.length = sizeof(mode);
 	argv4.buffer.pointer = (void *)&mode;
@@ -4896,29 +5383,33 @@ static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data)
 				BTINTEL_PCIE_DSM_DYNAMIC_PLDR, &argv4);
 	if (!obj) {
 		bt_dev_err(data->hdev, "Failed to call dsm to set reset method");
-		return -EIO;
+		ret = -EIO;
+		goto out_unlock;
 	}
 	ACPI_FREE(obj);
 
-	pci_dev_lock(data->pdev);
 	pci_save_state(data->pdev);
 	ret = btintel_acpi_reset_method(hdev);
 	if (ret)
 		bt_dev_err(data->hdev, "ACPI _PRR reset failed (%d), PLDR incomplete",
 			   ret);
 	pci_restore_state(data->pdev);
+out_unlock:
 	pci_dev_unlock(data->pdev);
+	if (wifi && device_reprobe(&wifi->dev))
+		BT_ERR("WiFi reprobe failed for BDF:%s", pci_name(wifi));
 	return ret;
 }
 #else
-static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data)
+static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data,
+					  struct pci_dev *wifi)
 {
 	bt_dev_err(data->hdev, "No support for ACPI, cold boot");
 	return -EOPNOTSUPP;
 }
 #endif
 
-static void btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
+static int btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 {
 	struct pci_dev *pdev = data->pdev;
 	struct pci_dev *wifi = NULL;
@@ -4939,7 +5430,7 @@ static void btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 
 	bus = pdev->bus;
 	if (!bus)
-		return;
+		return -ENODEV;
 
 	list_for_each_entry(tmp, &bus->devices, bus_list) {
 		if (pci_match_id(wifi_device_ids, tmp)) {
@@ -4948,9 +5439,6 @@ static void btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 		}
 	}
 
-	if (wifi)
-		device_release_driver(&wifi->dev);
-
 	/* Wi-Fi is fully unbound before the reset and fully reprobed after
 	 * the normal PCI probe path handles all state setup from scratch.
 	 * BT needs pci_save_state()/pci_restore_state() because the BT driver
@@ -4958,18 +5446,25 @@ static void btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 	 * The PCI device needs to remain minimally functional so that
 	 * device_reprobe(&pdev->dev) can work afterward
 	 */
-	ret = btintel_pcie_acpi_reset_method(data);
+	ret = btintel_pcie_acpi_reset_method(data, wifi);
 
-	if (wifi) {
-		if (device_reprobe(&wifi->dev))
-			BT_ERR("WiFi reprobe failed for BDF:%s", pci_name(wifi));
+	if (wifi)
 		pci_dev_put(wifi);
-	}
 
 	if (!ret) {
+		struct btintel_pcie_dev_recovery *rec;
+
+		/* This PLDR also reset WiFi; do not replay its request */
+		rec = btintel_pcie_get_recovery(pdev, &data->hdev->dev);
+		if (rec)
+			clear_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING,
+				  &rec->flags);
+
 		if (device_reprobe(&pdev->dev))
 			BT_ERR("BT reprobe failed for BDF:%s", pci_name(pdev));
 	}
+
+	return ret;
 }
 
 /*
@@ -4982,7 +5477,7 @@ static void btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 static int btintel_pcie_perform_flr(struct btintel_pcie_data *data)
 {
 	struct pci_dev *pdev = data->pdev;
-	int err;
+	int err, reprobe_err;
 
 	/* pci_try_reset_function() avoids the device_lock ABBA against
 	 * btintel_pcie_remove(): .remove() runs with device_lock held and
@@ -4992,25 +5487,125 @@ static int btintel_pcie_perform_flr(struct btintel_pcie_data *data)
 	 */
 	err = pci_try_reset_function(pdev);
 	if (err) {
-		BT_ERR("Failed resetting the pcie device (%d)", err);
+		/* Busy is retried by the caller */
+		if (err != -EAGAIN)
+			BT_ERR("Failed resetting the pcie device (%d)", err);
 		return err;
 	}
 
 	/* device_reprobe() always detaches the driver first (running
-	 * .remove(), which frees 'data'); any re-probe failure leaves the
-	 * device unbound but 'data' is already gone, so just log it.
+	 * .remove(), which frees 'data'). A failed probe leaves the device
+	 * unbound without necessarily making device_reprobe() fail, so check
+	 * the binding as well. 'data' is already gone, so just log it.
 	 */
-	if (device_reprobe(&pdev->dev))
-		BT_ERR("BT reprobe failed for BDF:%s", pci_name(pdev));
+	reprobe_err = device_reprobe(&pdev->dev);
+	if (reprobe_err || !device_is_bound(&pdev->dev)) {
+		struct btintel_pcie_dev_recovery *rec;
+
+		BT_ERR("BT reprobe failed for BDF:%s (%d)", pci_name(pdev),
+		       reprobe_err);
+
+		/* No setup() will consume the TOP reset intent */
+		rec = btintel_pcie_get_recovery(pdev, NULL);
+		if (rec)
+			clear_bit(BTINTEL_PCIE_REC_TOP_RESET_PENDING,
+				  &rec->flags);
+	}
 
 	return 0;
 }
 
+/* No reprobe will follow a failed reset; undo the reset state */
+static void btintel_pcie_reset_failed(struct btintel_pcie_data *data)
+{
+	struct btintel_pcie_dev_recovery *rec;
+	unsigned long flags;
+	bool top_reset;
+
+	rec = btintel_pcie_get_recovery(data->pdev, &data->hdev->dev);
+	top_reset = test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+
+	/* SETUP_DONE is not set during a TOP reset reprobe or after a setup
+	 * that handed over to a PLDR; allow a PLDR retry so that later reset
+	 * requests are not rejected. A device that completed setup keeps its
+	 * requested reset type: PLDR_RETRY would escalate every later request
+	 * to a PLDR that may never work, such as without _PRR.
+	 */
+	if (top_reset || !test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags))
+		set_bit(BTINTEL_PCIE_PLDR_RETRY, &data->flags);
+	if (rec)
+		clear_bit(BTINTEL_PCIE_REC_TOP_RESET_PENDING, &rec->flags);
+	clear_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+	btintel_clear_flag(data->hdev, INTEL_TOP_RESET);
+	/* reset_work() cancelled the dump workers that had not started, and
+	 * their guards are released only by the worker. Nothing runs them
+	 * yet, and a requester that fails to queue releases its own guard, so
+	 * drop them before the works are enabled.
+	 */
+	clear_bit(BTINTEL_PCIE_COREDUMP_INPROGRESS, &data->flags);
+	clear_bit(BTINTEL_PCIE_FWTRIGGER_DUMP_INPROGRESS, &data->flags);
+	clear_bit(BTINTEL_PCIE_MAIL_BOX_INTR, &data->flags);
+	enable_work(&data->user_dump_req_work);
+	enable_work(&data->coredump_work);
+	enable_work(&data->hwexp_work);
+	enable_work(&data->fwtrigger_work);
+	enable_work(&data->mbox_work);
+	enable_delayed_work(&data->user_dump_work);
+	enable_delayed_work(&data->hw_rfkill_work);
+	btintel_pcie_enable_interrupts(data);
+
+	/* The halt only kept the device quiet for a PLDR that did not happen.
+	 * Release it together with the recovery, under the lock that queues
+	 * the halt, so that a new request cannot be queued in between and lose
+	 * its halt.
+	 */
+	spin_lock_irqsave(&data->reset_gate_lock, flags);
+	if (test_and_clear_bit(BTINTEL_PCIE_WIFI_HALT, &data->flags))
+		clear_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+	clear_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags);
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+
+	/* A hardware exception whose delivery the reset drained */
+	if (test_bit(BTINTEL_PCIE_HWEXP_PENDING, &data->flags)) {
+		btintel_pcie_queue_coredump(data,
+					    BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT,
+					    BTINTEL_PCIE_TP_FW_ASSERT);
+		queue_work(data->dump_workqueue, &data->hwexp_work);
+	}
+
+	/* reset_work took the request this PLDR was for, so a request still
+	 * pending here arrived after that and needs a PLDR of its own.
+	 */
+	if (rec && test_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING, &rec->flags))
+		btintel_pcie_queue_reset(data, BTINTEL_PCIE_IOSF_PRR_PLDR, true,
+					 true);
+}
+
+/* The reset helpers only trylock the device to stay clear of remove(), so
+ * ride out brief PM or probe contention instead of giving up, unless remove()
+ * is the one holding the lock and waiting for this work. On success the
+ * device is reprobed and 'data' is gone, so only the result is used.
+ */
+static int btintel_pcie_reset_retry_busy(struct btintel_pcie_data *data,
+					 int (*reset)(struct btintel_pcie_data *))
+{
+	int err, i = 0;
+
+	while ((err = reset(data)) == -EAGAIN &&
+	       !test_bit(BTINTEL_PCIE_REMOVING, &data->flags) &&
+	       i++ < BTINTEL_PCIE_RESET_BUSY_RETRIES)
+		msleep(BTINTEL_PCIE_RESET_BUSY_DELAY_MS);
+
+	return err;
+}
+
 static void btintel_pcie_reset_work(struct work_struct *wk)
 {
 	struct btintel_pcie_data *data =
 		container_of(wk, struct btintel_pcie_data, reset_work);
+	struct btintel_pcie_dev_recovery *rec;
 	struct pci_dev *pdev = data->pdev;
+	int err;
 
 	pci_lock_rescan_remove();
 
@@ -5040,10 +5635,22 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	clear_bit(BTINTEL_PCIE_USER_TRIGGERED_DUMP, &data->flags);
 	bt_dev_dbg(data->hdev, "Release bluetooth interface");
 
+	rec = btintel_pcie_get_recovery(pdev,
+					data->hdev ? &data->hdev->dev : NULL);
+	/* Take the WiFi request this PLDR is for: it is not replayed on every
+	 * later setup(), and one that arrives from here on stays pending for a
+	 * PLDR of its own.
+	 */
+	if (rec && test_and_clear_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING,
+				      &rec->flags)) {
+		clear_bit(BTINTEL_PCIE_REC_TOP_RESET_PENDING, &rec->flags);
+		data->reset_type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+	}
+
 	/* Both reset paths follow the same contract: on success they
 	 * destroy 'data' via device_reprobe() (a fresh probe re-INIT_WORKs
 	 * the dump workers with disable count 0), so enable_work() must
-	 * NOT be called on the success path. Only the FLR path can fail
+	 * NOT be called on the success path. Either reset can fail
 	 * with 'data' still alive, in which case we balance the
 	 * disable_work_sync() calls above so a later successful reset is
 	 * not permanently blocked.
@@ -5053,18 +5660,27 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	 * or removed from the bus list while this code runs.
 	 */
 	if (data->reset_type == BTINTEL_PCIE_IOSF_PRR_PLDR) {
-		btintel_pcie_perform_pldr(data);
+		if (btintel_pcie_reset_retry_busy(data, btintel_pcie_perform_pldr))
+			btintel_pcie_reset_failed(data);
 		goto out;
 	}
 
-	if (btintel_pcie_perform_flr(data)) {
-		enable_work(&data->user_dump_req_work);
-		enable_work(&data->coredump_work);
-		enable_work(&data->hwexp_work);
-		enable_work(&data->fwtrigger_work);
-		enable_work(&data->mbox_work);
-		enable_delayed_work(&data->user_dump_work);
-		enable_delayed_work(&data->hw_rfkill_work);
+	err = btintel_pcie_reset_retry_busy(data, btintel_pcie_perform_flr);
+	if (err) {
+		if (err != -EAGAIN &&
+		    test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags)) {
+			bt_dev_warn(data->hdev,
+				    "FLR failure after TOP silent reset, falling back to PLDR");
+			data->reset_type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+			if (rec)
+				clear_bit(BTINTEL_PCIE_REC_TOP_RESET_PENDING,
+					  &rec->flags);
+			if (!btintel_pcie_reset_retry_busy(data,
+							   btintel_pcie_perform_pldr))
+				goto out;
+		}
+
+		btintel_pcie_reset_failed(data);
 	}
 
 out:
@@ -5072,6 +5688,17 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	pci_unlock_rescan_remove();
 }
 
+/* Before setup completes, only a PLDR is accepted: as a retry of a failed
+ * PLDR, or after a failed setup.
+ */
+static bool btintel_pcie_retry_gate_open(struct btintel_pcie_data *data,
+					 enum btintel_pcie_reset_type type)
+{
+	return type == BTINTEL_PCIE_IOSF_PRR_PLDR &&
+	       (test_bit(BTINTEL_PCIE_PLDR_RETRY, &data->flags) ||
+		test_bit(BTINTEL_PCIE_SETUP_FAILED, &data->flags));
+}
+
 /* Schedule a device reset of the requested type.
  *
  * BTINTEL_PCIE_RECOVERY_IN_PROGRESS serializes all reset requesters
@@ -5089,24 +5716,110 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
  *     in-flight one (whose recovery will reinitialize the device
  *     regardless of the dropped trigger's variant).
  *
- * The bit is cleared only by .remove() / re-probe via fresh devm
- * allocation, which is the intended one-shot semantics: a reset
- * tears down and re-probes 'data', so there is no "in-flight"
- * reset to follow up after device_reprobe() succeeds.
+ * An asynchronous requester passes 'gated': under the lock it is admitted
+ * only if setup has completed or the retry gate is open. setup() closes
+ * the gate and clears SETUP_DONE under the same lock: either the requester
+ * owns the bit first and setup() returns, or setup() runs first and the
+ * requester backs out. Exactly one of them proceeds, so reset_work never
+ * runs alongside setup(), also when setup() runs again on the same device
+ * after a failed open.
+ *
+ * Successful resets tear down and re-probe 'data'. On failure,
+ * reset_failed() releases the bit after restoring the recovery state.
  */
-static void btintel_pcie_request_reset(struct btintel_pcie_data *data,
-				       enum btintel_pcie_reset_type type)
+/* A WiFi requested PLDR keeps the core quiet until it runs, in the way of a
+ * hardware exception, but unlike one it is released by reset_failed() if the
+ * PLDR does not happen. @wifi halts the core when the reset is queued, in the
+ * same critical section that claims the recovery, so that reset_failed()
+ * either sees the halt or finds a recovery that it can still release.
+ * WIFI_HALT records that this path set CORE_HALTED.
+ */
+static bool btintel_pcie_queue_reset(struct btintel_pcie_data *data,
+				     enum btintel_pcie_reset_type type,
+				     bool gated, bool wifi)
 {
-	if (!test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags))
-		return;
+	struct btintel_pcie_dev_recovery *rec = NULL;
+	bool halted = false;
+	unsigned long flags;
 
-	if (test_and_set_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags))
-		return;
+	spin_lock_irqsave(&data->reset_gate_lock, flags);
+	/* Any failure during or after a TOP silent reset, and any request after
+	 * a failed setup, falls back to PLDR. Decide it here, under the lock
+	 * that setup() takes, so that the gates are tested as they are
+	 * observed.
+	 */
+	if (gated &&
+	    (test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags) ||
+	     test_bit(BTINTEL_PCIE_PLDR_RETRY, &data->flags) ||
+	     test_bit(BTINTEL_PCIE_SETUP_FAILED, &data->flags)))
+		type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+
+	/* Test the gate first so the bit is never set just to be cleared */
+	if (gated && !test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags) &&
+	    !btintel_pcie_retry_gate_open(data, type)) {
+		spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+		return false;
+	}
+
+	if (test_and_set_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags)) {
+		/* The recovery in flight turns into the PLDR this request is
+		 * for; keep the core quiet for it. reset_failed() releases the
+		 * halt under this lock together with the recovery.
+		 */
+		if (wifi &&
+		    !test_and_set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
+			set_bit(BTINTEL_PCIE_WIFI_HALT, &data->flags);
+		spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+		return false;
+	}
+	if (wifi && !test_and_set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags)) {
+		set_bit(BTINTEL_PCIE_WIFI_HALT, &data->flags);
+		halted = true;
+	}
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+
+	if (type == BTINTEL_PCIE_IOSF_TOP_RESET) {
+		rec = btintel_pcie_get_recovery(data->pdev, &data->hdev->dev);
+		if (!rec) {
+			clear_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS,
+				  &data->flags);
+			return false;
+		}
+
+		set_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+		set_bit(BTINTEL_PCIE_REC_TOP_RESET_PENDING, &rec->flags);
+	}
 
 	data->reset_type = type;
 
 	pci_dev_get(data->pdev);
-	schedule_work(&data->reset_work);
+	if (!schedule_work(&data->reset_work)) {
+		pci_dev_put(data->pdev);
+		if (type == BTINTEL_PCIE_IOSF_TOP_RESET) {
+			clear_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+			clear_bit(BTINTEL_PCIE_REC_TOP_RESET_PENDING,
+				  &rec->flags);
+		}
+		spin_lock_irqsave(&data->reset_gate_lock, flags);
+		if (halted &&
+		    test_and_clear_bit(BTINTEL_PCIE_WIFI_HALT, &data->flags))
+			clear_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+		clear_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags);
+		spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+		return false;
+	}
+
+	return true;
+}
+
+static bool btintel_pcie_request_reset(struct btintel_pcie_data *data,
+				       enum btintel_pcie_reset_type type)
+{
+	/* Resets are allowed after setup completes, as retries of a failed
+	 * PLDR, or as a PLDR after a failed setup. queue_reset() decides, and
+	 * escalates the type, under the lock that setup() takes on entry.
+	 */
+	return btintel_pcie_queue_reset(data, type, true, false);
 }
 
 static void btintel_pcie_hci_reset(struct hci_dev *hdev)
@@ -5153,13 +5866,50 @@ static struct attribute *btintel_pcie_attrs[] = {
 
 ATTRIBUTE_GROUPS(btintel_pcie);
 
+static const char *btintel_pcie_resettype_to_str(u8 reset_type)
+{
+	switch (reset_type) {
+	case BTINTEL_PCIE_IOSF_PRR_FLR:
+		return "FLR";
+	case BTINTEL_PCIE_IOSF_PRR_PLDR:
+		return "PLDR";
+	case BTINTEL_PCIE_IOSF_TOP_RESET:
+		return "TOP_RESET";
+	default:
+		return "UNKNOWN";
+	}
+}
+
+static bool btintel_pcie_top_reset_supported(struct btintel_pcie_data *data)
+{
+	struct btintel_data *cnvi_data = hci_get_priv(data->hdev);
+	u8 hw_variant = INTEL_HW_VARIANT(cnvi_data->cnvi_bt);
+
+	/* cnvi_bt stays 0 until the firmware download preparation has run;
+	 * an unknown variant is treated as unsupported and uses PLDR.
+	 */
+	if (hw_variant >= BTINTEL_HWID_SCP2 &&
+	    hw_variant != BTINTEL_HWID_BZRIW &&
+	    data->pdev->subsystem_device == BTINTEL_PCIE_SUBSYSTEM_ID_PEP) {
+		bt_dev_info(data->hdev, "HW variant 0x%02x supports top-reset",
+			    hw_variant);
+		return true;
+	}
+
+	bt_dev_dbg(data->hdev,
+		   "HW variant 0x%02x does not support top-reset", hw_variant);
+	return false;
+}
+
 static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code)
 {
-	struct btintel_pcie_dev_recovery *rec;
 	struct btintel_pcie_data *dev_data = hci_get_drvdata(hdev);
+	struct btintel_pcie_dev_recovery *rec;
 	struct pci_dev *pdev = dev_data->pdev;
 	enum btintel_pcie_reset_type type;
-	time64_t retry_window;
+	time64_t now, retry_window;
+	bool top_reset;
+	int max_retry = BTINTEL_PCIE_FLR_MAX_RETRY;
 
 	if (test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &dev_data->flags))
 		return;
@@ -5170,25 +5920,48 @@ static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code)
 	if (!rec)
 		return;
 
-	type = (code == 0x13) ? BTINTEL_PCIE_IOSF_PRR_PLDR
-			      : BTINTEL_PCIE_IOSF_PRR_FLR;
+	top_reset = code == 0x13 && btintel_pcie_top_reset_supported(dev_data);
+	/* Share the timestamp with inc_recovery_count() so both agree on the
+	 * window.
+	 */
+	now = ktime_get_boottime_seconds();
+	retry_window = now - rec->last_error;
+
+	if (code != 0x13) {
+		type = BTINTEL_PCIE_IOSF_PRR_FLR;
+		/* The TOP reset is no more than one recovery of its own; do
+		 * not let it use up the budget of a different error.
+		 */
+		if (test_bit(BTINTEL_PCIE_REC_TOP_RESET_DONE, &rec->flags))
+			max_retry++;
+	} else if (top_reset && !(retry_window < BTINTEL_PCIE_RESET_WINDOW_SECS &&
+				  rec->count)) {
+		type = BTINTEL_PCIE_IOSF_TOP_RESET;
+	} else {
+		type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+		/* A repeated error right after a TOP reset gets one PLDR */
+		if (top_reset)
+			max_retry++;
+	}
 
 	bt_dev_err(hdev, "Encountered exception err:0x%x triggering: %s", code,
-		   type == BTINTEL_PCIE_IOSF_PRR_PLDR ? "PLDR" : "FLR");
-	retry_window = ktime_get_boottime_seconds() - rec->last_error;
+		   btintel_pcie_resettype_to_str(type));
 
 	if (retry_window < BTINTEL_PCIE_RESET_WINDOW_SECS &&
-	    rec->count >= BTINTEL_PCIE_FLR_MAX_RETRY) {
+	    rec->count >= max_retry) {
 		bt_dev_err(hdev, "Exhausted maximum: %d recovery attempts: %d",
-			   BTINTEL_PCIE_FLR_MAX_RETRY, rec->count);
+			   max_retry, rec->count);
 		bt_dev_dbg(hdev, "Boot time: %lld seconds",
 			   ktime_get_boottime_seconds());
 		bt_dev_dbg(hdev, "last error at: %lld seconds",
 			   rec->last_error);
 		return;
 	}
-	btintel_pcie_inc_recovery_count(pdev, &hdev->dev);
-	btintel_pcie_request_reset(dev_data, type);
+
+	if (btintel_pcie_request_reset(dev_data, type)) {
+		clear_bit(BTINTEL_PCIE_REC_TOP_RESET_DONE, &rec->flags);
+		btintel_pcie_inc_recovery_count(pdev, &hdev->dev, now);
+	}
 }
 
 static bool btintel_pcie_wakeup(struct hci_dev *hdev)
@@ -5340,6 +6113,7 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 	spin_lock_init(&data->ipc_lock);
 	spin_lock_init(&data->dev_mem_lock);
 	mutex_init(&data->mac_access_lock);
+	spin_lock_init(&data->reset_gate_lock);
 	mutex_init(&data->rfkill_doorbell_lock);
 
 	init_waitqueue_head(&data->gp0_wait_q);
@@ -5453,6 +6227,7 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 
 static void btintel_pcie_remove(struct pci_dev *pdev)
 {
+	struct btintel_pcie_dev_recovery *rec;
 	struct btintel_pcie_data *data;
 
 	data = pci_get_drvdata(pdev);
@@ -5477,9 +6252,25 @@ static void btintel_pcie_remove(struct pci_dev *pdev)
 	 * within the reset work itself (PLDR device_reprobe path) to avoid
 	 * deadlock. current_work() returns the work_struct of the caller if
 	 * we are in a workqueue context.
+	 *
+	 * If a queued reset_work is cancelled before it runs, release the
+	 * pci_dev reference that it owned. The TOP reset intent is dropped
+	 * either way, as no setup() will run to consume it.
 	 */
-	if (current_work() != &data->reset_work)
-		disable_work_sync(&data->reset_work);
+	if (current_work() != &data->reset_work) {
+		/* Tell a running reset_work to stop retrying the device lock
+		 * that remove() holds.
+		 */
+		set_bit(BTINTEL_PCIE_REMOVING, &data->flags);
+		if (disable_work_sync(&data->reset_work))
+			pci_dev_put(pdev);
+
+		rec = btintel_pcie_get_recovery(pdev,
+						data->hdev ? &data->hdev->dev : NULL);
+		if (rec)
+			clear_bit(BTINTEL_PCIE_REC_TOP_RESET_PENDING,
+				  &rec->flags);
+	}
 
 	btintel_pcie_mask_hw_rfkill(data);
 	btintel_pcie_synchronize_irqs(data);
@@ -5817,6 +6608,7 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 
 	btintel_pcie_mask_hw_rfkill(data);
 	btintel_pcie_mask_fwtrig(data);
+	btintel_pcie_mask_gp1(data);
 	btintel_pcie_synchronize_irqs(data);
 	cancel_delayed_work_sync(&data->hw_rfkill_work);
 
@@ -5829,6 +6621,7 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 	cancel_delayed_work_sync(&data->user_dump_work);
 	flush_work(&data->fwtrigger_work);
 	flush_work(&data->coredump_work);
+	flush_work(&data->mbox_work);
 
 	if (data->log_mask & BTINTEL_PCIE_LOG_SX)
 		bt_dev_info(data->hdev,
@@ -5843,6 +6636,7 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 
 	if (err) {
 		btintel_pcie_unmask_fwtrig(data);
+		btintel_pcie_unmask_gp1(data);
 		btintel_pcie_unmask_hw_rfkill(data);
 		set_bit(BTINTEL_PCIE_HW_RFKILL_STATE_CHECK, &data->flags);
 		btintel_delayed_hw_rfkill(data, true);
@@ -5878,6 +6672,21 @@ static int btintel_pcie_freeze(struct device *dev)
 	return btintel_pcie_suspend_late(dev, PMSG_FREEZE);
 }
 
+/* Halt the core for a reset requested on the way out of suspend. A WiFi halt
+ * is taken over, so that a failed PLDR leaves the core halted, as with a
+ * hardware exception. This is decided under reset_gate_lock, as
+ * btintel_pcie_reset_failed() releases that halt there.
+ */
+static void btintel_pcie_halt_core(struct btintel_pcie_data *data)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&data->reset_gate_lock, flags);
+	set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+	clear_bit(BTINTEL_PCIE_WIFI_HALT, &data->flags);
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+}
+
 static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 {
 	struct pci_dev *pdev = to_pci_dev(dev);
@@ -5900,7 +6709,9 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 	if (mesg.event == PM_EVENT_RESTORE ||
 	    (mesg.event == PM_EVENT_RESUME &&
 	     pm_suspend_target_state == PM_SUSPEND_MEM)) {
-		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+		/* A failed reset keeps the device, so GP1 must not stay masked */
+		btintel_pcie_unmask_gp1(data);
+		btintel_pcie_halt_core(data);
 		btintel_pcie_request_reset(data, BTINTEL_PCIE_IOSF_PRR_FLR);
 		return 0;
 	}
@@ -5912,6 +6723,7 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 	 * a later recovery does not leave it masked.
 	 */
 	btintel_pcie_unmask_fwtrig(data);
+	btintel_pcie_unmask_gp1(data);
 
 	if (err) {
 		bt_dev_err(data->hdev, "Failed to set D0 state (%d)", err);
@@ -5949,7 +6761,7 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 		btintel_pcie_queue_coredump(data,
 					    BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT,
 					    BTINTEL_PCIE_TP_FW_ASSERT);
-		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+		btintel_pcie_halt_core(data);
 		btintel_pcie_request_reset(data, BTINTEL_PCIE_IOSF_PRR_FLR);
 	}
 	return err;
diff --git a/drivers/bluetooth/btintel_pcie.h b/drivers/bluetooth/btintel_pcie.h
index f4e804e133b7..97888e2f7b3f 100644
--- a/drivers/bluetooth/btintel_pcie.h
+++ b/drivers/bluetooth/btintel_pcie.h
@@ -12,6 +12,7 @@
 #define BTINTEL_PCIE_CSR_BASE			(0x000)
 #define BTINTEL_PCIE_CSR_FUNC_CTRL_REG		(BTINTEL_PCIE_CSR_BASE + 0x024)
 #define BTINTEL_PCIE_CSR_HW_REV_REG		(BTINTEL_PCIE_CSR_BASE + 0x028)
+#define BTINTEL_PCIE_CSR_FUNC_SCRATCH_CSR	(BTINTEL_PCIE_CSR_BASE + 0x02C)
 #define BTINTEL_PCIE_CSR_RF_ID_REG		(BTINTEL_PCIE_CSR_BASE + 0x09C)
 #define BTINTEL_PCIE_CSR_BOOT_STAGE_REG		(BTINTEL_PCIE_CSR_BASE + 0x108)
 #define BTINTEL_PCIE_CSR_IPC_CONTROL_REG	(BTINTEL_PCIE_CSR_BASE + 0x10C)
@@ -26,6 +27,7 @@
 #define BTINTEL_PCIE_CSR_MBOX_3_REG		(BTINTEL_PCIE_CSR_BASE + 0x178)
 #define BTINTEL_PCIE_CSR_MBOX_4_REG		(BTINTEL_PCIE_CSR_BASE + 0x17C)
 #define BTINTEL_PCIE_CSR_MBOX_STATUS_REG	(BTINTEL_PCIE_CSR_BASE + 0x180)
+#define BTINTEL_PCIE_CSR_RESET_DEBUG_AD	(BTINTEL_PCIE_CSR_BASE + 0x220)
 #define BTINTEL_PCIE_PRPH_DEV_ADDR_REG		(BTINTEL_PCIE_CSR_BASE + 0x440)
 #define BTINTEL_PCIE_PRPH_DEV_WR_REG		(BTINTEL_PCIE_CSR_BASE + 0x454)
 #define BTINTEL_PCIE_PRPH_DEV_RD_REG		(BTINTEL_PCIE_CSR_BASE + 0x458)
@@ -148,6 +150,13 @@
 #define BTINTEL_PCIE_PAGING_NUM_PAGES		256
 #define BTINTEL_PCIE_PAGING_PAGE_SIZE		(4 * 1024)
 
+#define BTINTEL_PCIE_SUBSYSTEM_ID_PEP	0x0012
+
+#define BTINTEL_PCIE_TOP_RESET_DBG_RESET_REG		0x0AAAFFFF
+#define BTINTEL_PCIE_CSR_FUNC_SCRATCH_TOP_SILENT_RESET	BIT(9)
+#define BTINTEL_PCIE_SCU_CORE_IDLE_SET			0x0000000F
+#define BTINTEL_PCIE_SCU_CORE_IDLE_RESET		0x0000000E
+
 /* Causes for the FH register interrupts */
 enum msix_fh_int_causes {
 	BTINTEL_PCIE_MSIX_FH_INT_CAUSES_0	= BIT(0),	/* cause 0 */
@@ -186,6 +195,24 @@ enum {
 	BTINTEL_PCIE_SETUP_DONE,
 	BTINTEL_PCIE_MAIL_BOX_INTR,
 	BTINTEL_PCIE_FATAL_ERR_POST_SETUP_PENDING,
+	BTINTEL_PCIE_TOP_RESET,
+	BTINTEL_PCIE_PLDR_RETRY,
+	BTINTEL_PCIE_SETUP_FAILED,
+	BTINTEL_PCIE_WIFI_HALT,
+	BTINTEL_PCIE_REMOVING,
+	BTINTEL_PCIE_TOP_RESET_MBOX1_PENDING,
+	BTINTEL_PCIE_HWEXP_PENDING,
+};
+
+/* Bit numbers for struct btintel_pcie_dev_recovery::flags, which outlives
+ * the device data across a reprobe
+ */
+enum {
+	BTINTEL_PCIE_REC_MBOX_TOP_RESET,
+	BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED,
+	BTINTEL_PCIE_REC_TOP_RESET_PENDING,
+	BTINTEL_PCIE_REC_WIFI_PLDR_PENDING,
+	BTINTEL_PCIE_REC_TOP_RESET_DONE,
 };
 
 enum btintel_pcie_tlv_type {
@@ -215,14 +242,25 @@ enum msix_mbox_int_causes {
 enum btintel_pcie_reset_type {
 	BTINTEL_PCIE_IOSF_PRR_FLR = 0,
 	BTINTEL_PCIE_IOSF_PRR_PLDR = 1,
+	BTINTEL_PCIE_IOSF_TOP_RESET = 2,
 };
 
-enum btintel_pcie_mbox_msg {
+enum btintel_pcie_mbox1_msg {
 	BTINTEL_PCIE_NO_USE = 0,
-	BTINTEL_PCIE_TOP_SILENT_RESET,
-	BTINTEL_PCIE_SB_AUDIO_DEVICE_REPORT,
-	BTINTEL_PCIE_BUILD_SPECIFIC_RESOURCES_MAPPING,
-	BTINTEL_PCIE_LAST_MESSAGE = 4095
+	BTINTEL_PCIE_TOP_SILENT_RESET = 1,
+	BTINTEL_PCIE_SB_AUDIO_DEVICE_REPORT = 2,
+	BTINTEL_PCIE_BUILD_SPECIFIC_RESOURCES_MAPPING = 3,
+	BTINTEL_PCIE_CNVI_SCU_REG_MAIN_FSM_STICKY = 0xC08,
+	BTINTEL_PCIE_LAST_MESSAGE = 0xFFF,
+};
+
+enum btintel_pcie_mbox2_msg {
+	BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST = 257, /* 0x101 */
+	BTINTEL_PCIE_TOP_RESET_WIFI_ACK = 513, /* 0x201 */
+	BTINTEL_PCIE_TOP_RESET_WIFI_NACK = 514, /* 0x202 */
+	BTINTEL_PCIE_TOP_RESET_WIFI_REQ_ROLE_SWITCH = 515, /* 0x203 */
+	BTINTEL_PCIE_TOP_RESET_WIFI_NO_RESPONSE = 771, /* 0x303 */
+	BTINTEL_PCIE_TOP_RESET_WIFI_RESPONSE_INVALID = 4095, /* 0xFFF */
 };
 
 #define BTINTEL_PCIE_MSIX_NON_AUTO_CLEAR_CAUSE	BIT(7)
@@ -779,6 +817,7 @@ struct btintel_pcie_page_table {
  * @irq_lock: spinlock for MSI-X
  * @hci_rx_lock: spinlock for HCI RX flow
  * @ipc_lock: protects IPC control writes and the rfkill wait state
+ * @reset_gate_lock: orders reset requests against the setup() entry
  * @base_addr: pci base address (from BAR)
  * @msix_entries: array of MSI-X entries
  * @msix_enabled: true if MSI-X is enabled;
@@ -842,6 +881,8 @@ struct btintel_pcie_data {
 	 * with the target accesses done under it. Held across sleeping calls.
 	 */
 	struct mutex	mac_access_lock;
+	/* lock to order reset requests against the setup() entry */
+	spinlock_t	reset_gate_lock;
 
 	void __iomem	*base_addr;
 
@@ -915,6 +956,7 @@ struct btintel_pcie_data {
 	atomic64_t	last_dump_jiffies64;
 
 	bool		pcie_alloc_init;
+	u32			top_reset_expires;
 };
 
 static inline u32 btintel_pcie_rd_reg32(struct btintel_pcie_data *data,
-- 
2.43.0

