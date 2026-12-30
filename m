Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638885;
	b=QQ+X/rl3v4Ha7EIZo1RBDdh0owRWkV/Jb7hJOojlfeNOVjb8VUePrmxrQsg8BFv9i7rN
	 xpzfji0vG2ZvTZLq2eQNslhceljq3hJslwm6WyUl5GAnZhkx52rE6rrGqYfNTbONrHTIR
	 xd+fRF/o1Fh1G2k5a5x+cDnA22+kjE+sPYjl5VfSxmZpRDkHD7BXAK3so8PZvgZyQlqbY
	 3w2K4PIldK2Re2EmoJjXt+B+rd9J/U3iDRgbP/nBn0kzBFmW6xHF593tSmojtndgAgIIy
	 yn5O+QBfzwErM+Bsj79bn26xtdWifmRHOnLOjPr0WS+XcTMah2FZ1Q0KG3zANom7Usg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638885;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=trDfA+IOpWVZKW5LWtD+Xz72TnH68WIqvqMqUKR3eAE=;
	b=TpKLWY1ocaB8Uz/0FtY6AseqAe1rcvENUTyzhpBBQAKZdiayQOfKgKZ007fL5/nT+ZFW
	 iXrk/Kc1esexoPLL48DCTShEcpzJiBrH070eZ/zXQYsusgrioWgXl8+oOjRg7JhCuDs7K
	 IvqrTNOKvb8TulemF0KjBu+BNgTZFZ7Go4D3KoEnuGlxtXGBeBpSeQ5hGRlr7py/iYwFD
	 2zONSxS+CzI5eDCPtjWf/+CzUc1RMmNvdZ9QX214RJrTvCpxnTgPnSXRAiG877geCCjkm
	 ELJflezGuhTZDcTROH9UgAT2fHkxv2yyl7+gTMt5l9hvK4WbmdKgJFg3IHGS8mbRy8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OzrkWiFW;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A75606A684
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 13:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51A75606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OzrkWiFW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798638885; x=1830174885;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=trDfA+IOpWVZKW5LWtD+Xz72TnH68WIqvqMqUKR3eAE=;
  b=OzrkWiFWRN43uhsOgiaPf8/Kf1RtxW/iMGNNGdFkAO1M/AlMVEt11j72
   WgvemMN3YxCmXO5J7vMxOvDKItje0Q0RvJv6YdDdm9pIbXQrxQ/Xviy/B
   V5U9Z1+bzsGwxGOQEgwT0fQWEN2t3W/aviGF2CeSGUKyn9T/lGVgi1qBC
   MHGzAu3C5TUsKyVhGzZrBGdD4HBcjohJDv3ZULiPlBOxcjqB5F8tzcMJt
   8vpu964XBpQcGUtOBqbChTkzS7SYNxE6f9TcTSS34nTKr0V1cvLydvX5l
   +qQd6rF97P/Hhs7FARm873jTATJ0m28O/2mehSqHr3t9SpvHl0n2jqtak
   Q==;
X-CSE-ConnectionGUID: 0VEN95rfStaSSNuxPaCAvg==
X-CSE-MsgGUID: dEnFGm5bTiC1z1MnaBF26g==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7463409"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7463409"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 05:54:45 -0800
X-CSE-ConnectionGUID: gn4fPvczS1aXPPI+aNQJcw==
X-CSE-MsgGUID: GvehJxN9QY2Kv/uqkr0JCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21007587"
Received: from weba0534.iind.intel.com ([10.66.185.45])
  by fmviesa009.fm.intel.com with ESMTP; 30 Dec 2026 05:54:44 -0800
From: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: kiran.k@intel.com,
	chethan.tumkur.narayan@intel.com,
	Sai Teja Aluvala <aluvala.sai.teja@intel.com>
Subject: [PATCH v4 8/8] Bluetooth: btintel: Run FSEQ when setup starts in IML
Date: Wed, 30 Dec 2026 15:16:54 +0530
Message-ID: <0df1fb446f03ef71b4126dc781afe2beac815af5.1798594846.git.aluvala.sai.teja@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798594846.git.aluvala.sai.teja@intel.com>
References: <cover.1798594846.git.aluvala.sai.teja@intel.com>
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
long as the controller is still in IML. Only a controller that went
back to the bootloader has lost the unlocker; in any other state the
flag is cleared as before, so the unlocker is loaded again if needed.
Controllers that load the unlocker before the IML do so ahead of this
point, so FSEQ always runs after the unlocker.

A retry that starts in IML does not boot the IML again, so the DSBR
command that the first pass sends once the IML is running is not sent
on the retry.

The unlocker load after the IML boots only runs while the controller is
in IML, so a retry that starts in IML loads the unlocker once, before
FSEQ, and not again after the operational firmware has booted.

Signed-off-by: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
---
 drivers/bluetooth/btintel.c | 47 ++++++++++++++++++++++++++++++++++---
 1 file changed, 44 insertions(+), 3 deletions(-)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index 50e9816d59b4..8e4286f90320 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -4257,6 +4257,7 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 	struct btintel_data *data = hci_get_priv(hdev);
 	u8 hw_variant = INTEL_HW_VARIANT(ver->cnvi_bt);
 	bool top_reset = btintel_test_flag(hdev, INTEL_TOP_RESET);
+	bool unlocker_loaded = btintel_test_flag(hdev, INTEL_UNLOCKER_LOADED);
 
 	bt_dev_dbg(hdev, "");
 
@@ -4276,6 +4277,14 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 	if (top_reset)
 		btintel_set_flag(hdev, INTEL_TOP_RESET);
 
+	/* A retry that finds the controller still in IML hasn't lost an
+	 * unlocker loaded by an earlier attempt. Only a controller that went
+	 * back to the bootloader has lost it. Otherwise keep the flag cleared
+	 * as before, so the unlocker is loaded again if needed.
+	 */
+	if (unlocker_loaded && ver->img_type == BTINTEL_IMG_IML)
+		btintel_set_flag(hdev, INTEL_UNLOCKER_LOADED);
+
 	if (top_reset && ver->img_type != BTINTEL_IMG_BOOTLOADER) {
 		bt_dev_warn(hdev, "TOP reset needs the bootloader, doing PLDR");
 		return -EALREADY;
@@ -4294,6 +4303,10 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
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
@@ -4311,6 +4324,32 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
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
@@ -4334,12 +4373,13 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 		return err;
 	}
 
-	/* New unlocker flow (Scorpius Peak onwards):
+	/* Unlocker flow (Scorpius Peak onwards):
 	 * Boot ROM -> IML -> unlocker.sfi -> OPFW
 	 *
 	 * The unlocker can only be loaded while the controller is in IML. If
 	 * setup started in IML, the boot above has already brought up the
-	 * operational firmware.
+	 * operational firmware, and the unlocker, if required, was loaded
+	 * before FSEQ.
 	 */
 	if (hw_variant >= BTINTEL_HWID_SCP &&
 	    ver->api_lock && ver->unlock_policy == 1 &&
@@ -4352,7 +4392,8 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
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

