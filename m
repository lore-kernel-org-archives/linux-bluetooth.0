Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725816;
	b=y9Pt7RmJGTbsf/Zmf73uYw2txjLVkxCn/Gp8xJDc+MZ9saONchFJTteaGQVmG3gTbNYq
	 s1t7p5WPDI/skj1/GrDRRRsFYv4XRAHVOQcENXkY/SSIOewmQpkgUbk8uUMn+gfl86PJ6
	 1+m9xidPdD7uIij7KCFjtVBs8a3ZTF7CWBgvohNVqzKyOhPlRbSlmeRDFErz5WExywXNH
	 d8AaJ3RVdcmD3jyTeBLqyx8GVVb9Bz6z/j1BlVMIfSA14iU3c23mSOYtQJ4/nOTVumXJx
	 QG9nISWrmxE9EiAItLSsejxuaX7OhtrLUCa9zgoeUkCl5OCHsipRGp2NSdvdulejDvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725816;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iFf+K7DMXxjEovH3ineljplcF6Y/erPjay4V7fJyUIY=;
	b=T24Z/Eyr2eWt/lhTMVivQzrIF0PTsbpF5kci0El3PTRUcdsQFDDoWF4j9JxJ2v3bu9pI
	 Lzu56XWiKBwsjtPB3DDQj8DQjM2zac566P6DEbtD0OvhiKQs5SAGUBd/eE838aAf9LiLs
	 mZK6ZlccW43duiY6DUsMcaEFZk96KeAfer98Fd+0i4IGYAKAZrTN3yxQOQssGXRTmANoY
	 zdEfoQwLxsLepezOT3w/+5Wyg+e6I8FquGh4bjXAS3Eh7kZNogsPLvpuU+ojbJUgzD+tN
	 WdT2zgYG+8PhdMAj7yonby/pDepDbfaQInG5aBvQLdLYgozcbtPh+HMosMHSFk0uPSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fadhFmC+;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F9D606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 14:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57F9D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fadhFmC+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798725816; x=1830261816;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=iFf+K7DMXxjEovH3ineljplcF6Y/erPjay4V7fJyUIY=;
  b=fadhFmC+b5qUqxpU6ZnGjgFXtoyhFEr6TsNLloy4ZVYGst6SCGZSJLKL
   EhbP7T1U3n+12Y/ojxrVHAKcesdE21JgX+h6O665zNgsb/6m9scUsloUG
   rlWqQuIRQNoWVJNjXhIJxmccTCdrQBbEUz2ZZb2TVKn+iRIVy5exAMZWp
   epYHD1qFxWil8RcfbJXZ01vI4wtfuWqLtxr8UaOY4rl0IIQmZ5JNoBj7F
   LgJHlm/D2jii5I1Pg43b1WPW9Xajc/l5KiYjWSZRy7+3rlLdUwWOqoHis
   39NMDqlj4dlKcqwlIFpObsfeUz+BZfkDh37CjOZUIJLO8aw+ZoRkq7hwa
   w==;
X-CSE-ConnectionGUID: Pfg9Rg2cQjusLF+wmfr8KQ==
X-CSE-MsgGUID: d7jzPcf2RTSo2fycHHOV6A==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7542734"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7542734"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 06:03:36 -0800
X-CSE-ConnectionGUID: ARKoGoQgQemqnqVrU1X72Q==
X-CSE-MsgGUID: QFFWFbyZQLGcpysry19JlQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20562243"
Received: from weba0534.iind.intel.com ([10.66.185.45])
  by orviesa005.jf.intel.com with ESMTP; 31 Dec 2026 06:03:35 -0800
From: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: kiran.k@intel.com,
	chethan.tumkur.narayan@intel.com,
	Sai Teja Aluvala <aluvala.sai.teja@intel.com>
Subject: [PATCH v5 5/8] Bluetooth: btintel_pcie: Handle FSEQ executed event
Date: Thu, 31 Dec 2026 15:25:46 +0530
Message-ID: <c97515d726a86835d6e18f94593dfccbde63b56b.1798710844.git.aluvala.sai.teja@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798710844.git.aluvala.sai.teja@intel.com>
References: <cover.1798710844.git.aluvala.sai.teja@intel.com>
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

After an FSEQ image is downloaded, the controller reports the outcome
with a vendor specific event (0x07) carrying a result and the FSEQ
version. Add the INTEL_FSEQ_EXECUTING flag and handle the event in
btintel_pcie_recv_event(), but only while that flag is set, so a stray
event outside an FSEQ download is not consumed.

The handler validates the event length and the result value, treats a
malformed event as a failure, stores the result and version in struct
btintel_data and wakes the waiter.

Nothing sets the flag yet; the download side is added later in
this series.

Signed-off-by: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
---
 drivers/bluetooth/btintel.h      |  8 ++++++
 drivers/bluetooth/btintel_pcie.c | 47 ++++++++++++++++++++++++++++++++
 2 files changed, 55 insertions(+)

diff --git a/drivers/bluetooth/btintel.h b/drivers/bluetooth/btintel.h
index f2feec861626..8b437992e3e4 100644
--- a/drivers/bluetooth/btintel.h
+++ b/drivers/bluetooth/btintel.h
@@ -51,6 +51,11 @@ enum {
 	INTEL_TLV_FW_ID = 0x50
 };
 
+enum btintel_fseq_exec_result {
+	BTINTEL_FSEQ_EXECUTED_SUCCESS = 0x00,
+	BTINTEL_FSEQ_EXECUTED_FAILURE = 0x01,
+};
+
 struct intel_tlv {
 	u8 type;
 	u8 len;
@@ -272,6 +277,7 @@ enum {
 	INTEL_WAIT_FOR_D0,
 	INTEL_UNLOCKER_LOADED,
 	INTEL_TOP_RESET,
+	INTEL_FSEQ_EXECUTING,
 
 	__INTEL_NUM_FLAGS,
 };
@@ -283,6 +289,8 @@ struct btintel_data {
 	u8	guid_lock_status;
 	u32 boot_addr;	/* PCIe only; 0 if the firmware has no BOOT_ADDR */
 	bool	unlocker;
+	u8	fseq_exec_result;
+	u32	fseq_version;
 };
 
 #define btintel_set_flag(hdev, nr)					\
diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index ee92e889458d..1721a6b8fac6 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -192,6 +192,14 @@ struct btintel_pcie_fwtrigger_evt {
 	__le16	reserved2;
 } __packed;
 
+#define BTINTEL_FSEQ_EXECUTED_EVENT	0x07
+
+struct btintel_pcie_fseq_executed_evt {
+	u8	evt_id;
+	u8	result;
+	__le32	version;
+} __packed;
+
 static LIST_HEAD(btintel_pcie_recovery_list);
 static struct workqueue_struct *btintel_pcie_reset_wq;
 static DEFINE_SPINLOCK(btintel_pcie_recovery_lock);
@@ -2994,6 +3002,38 @@ static void btintel_pcie_msix_tx_handle(struct btintel_pcie_data *data)
 	}
 }
 
+static void btintel_pcie_fseq_executed(struct hci_dev *hdev, struct sk_buff *skb)
+{
+	const struct btintel_pcie_fseq_executed_evt *evt;
+	struct btintel_data *data = hci_get_priv(hdev);
+	struct hci_event_hdr *hdr = (void *)skb->data;
+	u8 result = BTINTEL_FSEQ_EXECUTED_FAILURE;
+	u32 version = 0;
+
+	evt = (void *)(skb->data + HCI_EVENT_HDR_SIZE);
+
+	if (skb->len != HCI_EVENT_HDR_SIZE + sizeof(*evt) ||
+	    hdr->plen != sizeof(*evt)) {
+		bt_dev_err(hdev, "Invalid FSEQ executed event length %u",
+			   skb->len);
+	} else {
+		result = evt->result;
+		version = le32_to_cpu(evt->version);
+		if (result > BTINTEL_FSEQ_EXECUTED_FAILURE) {
+			bt_dev_err(hdev,
+				   "Invalid FSEQ executed result 0x%02x",
+				   result);
+			result = BTINTEL_FSEQ_EXECUTED_FAILURE;
+		}
+	}
+
+	WRITE_ONCE(data->fseq_exec_result, result);
+	WRITE_ONCE(data->fseq_version, version);
+
+	if (btintel_test_and_clear_flag(hdev, INTEL_FSEQ_EXECUTING))
+		btintel_wake_up_flag(hdev, INTEL_FSEQ_EXECUTING);
+}
+
 static int btintel_pcie_recv_event(struct hci_dev *hdev, struct sk_buff *skb)
 {
 	struct hci_event_hdr *hdr = (void *)skb->data;
@@ -3006,6 +3046,13 @@ static int btintel_pcie_recv_event(struct hci_dev *hdev, struct sk_buff *skb)
 
 		if (btintel_test_flag(hdev, INTEL_BOOTLOADER)) {
 			switch (skb->data[2]) {
+			case BTINTEL_FSEQ_EXECUTED_EVENT:
+				if (btintel_test_flag(hdev, INTEL_FSEQ_EXECUTING)) {
+					btintel_pcie_fseq_executed(hdev, skb);
+					kfree_skb(skb);
+					return 0;
+				}
+				break;
 			case 0x02:
 				/* When switching to the operational firmware
 				 * the device sends a vendor specific event
-- 
2.53.0

