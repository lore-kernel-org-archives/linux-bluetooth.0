Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725821;
	b=WEdk/QAbJCwjr3Zg6bcZt8/nYG32ASrxSVpwzPHAXM8rpcH5+zrA6VqSVuPqilz/ejb2
	 DyMt54Ux8T9TwyrzryeyBSP381tbNUqP0KMZuZYkhFCD3gVvWsAohhn5EW3UnjzxrITeA
	 6j2qzUDUqiVFpvYM996u8uYAcrkdeFCITjsWJprkqGTa4JL3M/rDImDeXbF11a8cI4XpP
	 Oi7d5OvrFqxOrUaQXesK0sHenA0tngQ/nddYPja00nR6fnw4LWaA441x8zjt+SDLBaahK
	 z71HSakpYnJ0tM18b/Ygr+wUcCw+wqurbfnm+85N7ZwGOICVi80oPv5thQfTklajg3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725821;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QCBaLu/drIrdi9Nl9Bda5bM+Le9SGWU7tps53mWBHCU=;
	b=IorzThF+/ZxvVrptedSSaVcahk1TsuE8qhH0M+rJkzOCYoDt1KFFLsqhjv0lmSKu+O1F
	 5jjnweKMFgFJLTLgIFvK2Ophva+ixt+QSklliyCdn4tzxL5OypVB7k2YU5mSpH4TIQg3d
	 F+ndz6rATzCBo4YmiKzS3bo2qNgT0svktBK1+pkxpdqFhz1e0E7HecmBAvRwivLSdLpNP
	 opzuUzcrWvhfOMMPVxbqsveNEbm+qFww3PTQo/USTu3NG1Ku5HUhYc4TnHnIHR3mlZfSW
	 Glt3crrBEY7vseRRLBmaU2GK3e+oL4mn4Bq7seDPzsZ27Optsd6Ov5PJz7hSH+GnfgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S94CK5h9;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1521606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 14:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1521606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S94CK5h9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798725820; x=1830261820;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=QCBaLu/drIrdi9Nl9Bda5bM+Le9SGWU7tps53mWBHCU=;
  b=S94CK5h9kPNUWATT/nGFPseNygooFTcJDnRbi+YLs08quOOZGQQIxolu
   kTNXmTjPojx9ea2LGXckyqqmcx9QFm3fLb32XrjOUv7qhXWGLbS0h0BRQ
   FNiPRqhcen5jT6taNQkqlrOKbQ+dY7Hcptn1wMhRVAamqLdl6BkIORw+N
   1HYgO5L/qL00xGrnCBUR36n3ysJ2oBVcGGkTXyNGRvSmhke1SZ+1s2iHw
   t9whITeNKtCL7SCQ0kOO4ah8mKg6St9F1Zxdu2C71tnwmAOGeLZPHCP7D
   K8fwnppYD0Lv7YIOjKWKfDSOx0ZDrJCLhlyMLopwZ694S0zPm7QdVP748
   w==;
X-CSE-ConnectionGUID: 2XAp55UCT7mfPC8sgjpWBw==
X-CSE-MsgGUID: LfKum9JvSeiA5PS+ZBzM/g==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7542739"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7542739"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 06:03:40 -0800
X-CSE-ConnectionGUID: OGKnD+opSRC7Se5ZTTjgCg==
X-CSE-MsgGUID: tbRSNyfnTdiiM8GkFeDKLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20562255"
Received: from weba0534.iind.intel.com ([10.66.185.45])
  by orviesa005.jf.intel.com with ESMTP; 31 Dec 2026 06:03:40 -0800
From: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: kiran.k@intel.com,
	chethan.tumkur.narayan@intel.com,
	Sai Teja Aluvala <aluvala.sai.teja@intel.com>
Subject: [PATCH v5 8/8] Bluetooth: btintel: Run FSEQ when setup starts in IML
Date: Thu, 31 Dec 2026 15:25:49 +0530
Message-ID: <7709bd128188f52a86283f52c5e654c8475b5773.1798710844.git.aluvala.sai.teja@intel.com>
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

A previous setup attempt may have failed at the FSEQ stage and left the
controller in IML. FSEQ must still run before the operational firmware
is prepared, so run it when setup starts in IML and FSEQ is required.

The unlocker must be loaded before FSEQ. On the first pass that already
happens, as the unlocker is loaded right after the IML boots. When
setup starts in IML, load it before FSEQ unless an earlier attempt
already did. To know that, keep INTEL_UNLOCKER_LOADED across a retry as
long as the controller is still in IML. In any other state the flag is
cleared as before, so the unlocker is loaded again if needed.
Controllers that load the unlocker before the IML do so ahead of this
point, so FSEQ always runs after the unlocker.

A retry that starts in IML does not boot the IML again, so the DSBR
command that the first pass sends once the IML is running is not sent
on the retry.

For Scorpius Peak and newer, the unlocker load after the IML boots only
runs while the controller is in IML. A retry that starts in IML and
needs FSEQ therefore loads the unlocker once, before FSEQ, and not again
after the operational firmware has booted.

Signed-off-by: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
---
 drivers/bluetooth/btintel.c | 47 ++++++++++++++++++++++++++++++++++---
 1 file changed, 44 insertions(+), 3 deletions(-)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index eb31d74c95fd..2f3f55886045 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -4260,6 +4260,7 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 	struct btintel_data *data = hci_get_priv(hdev);
 	u8 hw_variant = INTEL_HW_VARIANT(ver->cnvi_bt);
 	bool top_reset = btintel_test_flag(hdev, INTEL_TOP_RESET);
+	bool unlocker_loaded = btintel_test_flag(hdev, INTEL_UNLOCKER_LOADED);
 
 	bt_dev_dbg(hdev, "");
 
@@ -4279,6 +4280,14 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 	if (top_reset)
 		btintel_set_flag(hdev, INTEL_TOP_RESET);
 
+	/* A retry that finds the controller still in IML hasn't lost an
+	 * unlocker loaded by an earlier attempt, so keep the flag. In any
+	 * other state it is cleared as before, so the unlocker is loaded
+	 * again if needed.
+	 */
+	if (unlocker_loaded && ver->img_type == BTINTEL_IMG_IML)
+		btintel_set_flag(hdev, INTEL_UNLOCKER_LOADED);
+
 	if (top_reset && ver->img_type != BTINTEL_IMG_BOOTLOADER) {
 		bt_dev_warn(hdev, "TOP reset needs the bootloader, doing PLDR");
 		return -EALREADY;
@@ -4297,6 +4306,10 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 	 * Skip the unlocker check when the controller is already running
 	 * operational firmware (can happen on USB); the unlocker flow is
 	 * only meaningful from the bootloader stage.
+	 *
+	 * This flow is as it was before FSEQ support, so it deliberately
+	 * doesn't test INTEL_UNLOCKER_LOADED: a retry that starts in IML
+	 * behaves as it always did.
 	 */
 	if (ver->img_type != BTINTEL_IMG_OP &&
 	    ver->api_lock && ver->unlock_policy == 0) {
@@ -4314,6 +4327,32 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 		}
 	}
 
+	/* A previous setup attempt may have failed at the FSEQ stage and left
+	 * the controller in IML. FSEQ must still run before operational
+	 * firmware is prepared, so handle it here for that initial state.
+	 * The unlocker must be loaded before FSEQ. The legacy flow above has
+	 * done that already; otherwise load it first unless an earlier attempt
+	 * already did.
+	 *
+	 * Without FSEQ, or on USB, a retry that starts in IML loads no
+	 * unlocker, as the controller is running the operational firmware by
+	 * the time the unlocker flow below is reached.
+	 */
+	if (hdev->bus == HCI_PCI && ver->img_type == BTINTEL_IMG_IML &&
+	    ver->fseq_download_required == BTINTEL_FSEQ_DOWNLOAD_REQUIRED) {
+		if (hw_variant >= BTINTEL_HWID_SCP &&
+		    ver->api_lock && ver->unlock_policy == 1 &&
+		    !btintel_test_flag(hdev, INTEL_UNLOCKER_LOADED)) {
+			err = btintel_try_load_unlocker(hdev, ver);
+			if (err)
+				return err;
+		}
+
+		err = btintel_download_fseq(hdev, ver);
+		if (err)
+			return err;
+	}
+
 	err = btintel_prepare_fw_download_tlv(hdev, ver, &boot_param);
 	if (err)
 		return err;
@@ -4337,12 +4376,13 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 		return err;
 	}
 
-	/* New unlocker flow (Scorpius Peak onwards):
+	/* Unlocker flow (Scorpius Peak onwards):
 	 * Boot ROM -> IML -> unlocker.sfi -> OPFW
 	 *
 	 * The unlocker can only be loaded while the controller is in IML. If
 	 * setup started in IML, the boot above has already brought up the
-	 * operational firmware.
+	 * operational firmware. When FSEQ is required, the unlocker was
+	 * loaded before it.
 	 */
 	if (hw_variant >= BTINTEL_HWID_SCP &&
 	    ver->api_lock && ver->unlock_policy == 1 &&
@@ -4355,7 +4395,8 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 	/* IML download is common to all controllers. Whether FSEQ is required is
 	 * reported only by the Read Version after IML boot, so check it here,
 	 * before downloading operational firmware. FSEQ applies to PCIe only;
-	 * USB setup is unchanged.
+	 * USB setup is unchanged. It was already handled above if setup started
+	 * in IML, in which case the controller is no longer in IML here.
 	 */
 	if (hdev->bus == HCI_PCI && ver->img_type == BTINTEL_IMG_IML &&
 	    ver->fseq_download_required == BTINTEL_FSEQ_DOWNLOAD_REQUIRED) {
-- 
2.53.0

