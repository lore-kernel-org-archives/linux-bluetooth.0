Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561370;
	b=W2S1f6uvdLsokmbISwFYxrgYghbBICNHzG22eEP+bpXTzZFHhCSjnFwjfre3Mj4pKBKZ
	 SOnv6B8gz/EohK9+Grx1ivtlwsx/IRCjXlGm+ELOlBl87U1AajB/pNcSnT9A6xEcu6cNh
	 2MJEpzK7FiOoUHvuRsnr+ZOP+eftqUSTgQCsGQYXIaZVVh4R8VCCojaEbu0fymdFGHLnn
	 c1o9NRO6q5eYpoOC3qeBOyiha4YL+84uqG8FuzqFk+VcLfFA1T9ILneU2xl+HwgoDQfVb
	 39dozzH6dGsSNEw/2uHyBk+zZYfmCJJeARlvVK0h+nD3t19ksjXwoOQSgp2xwHSQhNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561370;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+/h+dpyYdiVH9PwEf3yjVhbMrISPxEUe5w2xOETB1mk=;
	b=ekQo8VHgX0DnkDUNftEd5EKASImWm/oqV3YKdPs+lKrfcTxqPiyU70ScVMrZpPRSp6Hu
	 7wKACdzNTAkjLTgvIAphhi5QEXzZwrMnSOhzxkQ3QNGsX3VuY2EhPCic43usEgR3G8/at
	 egwNUsw0BrOV1Tq5+hILRpswxsDPwfO3oCfU4vapDeSrQOI6Rkq9C2MaKTSjaAWT51Duu
	 pXYKV4b9PYG0yCxHgtmZAOFT6XoGGXTd+moHrFHQ5f39jHqEX2TfL6I7uv1KaTVGMjhPf
	 PD8NaCHQkwCOzmUcsTEI6SudO31fhF8Su2tTGxyR+VtDUErQ99s/9p5aPq8SDLQDGTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lOSXjiMf;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D3F606D67B
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 16:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7D3F606D67B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lOSXjiMf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798561370; x=1830097370;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=+/h+dpyYdiVH9PwEf3yjVhbMrISPxEUe5w2xOETB1mk=;
  b=lOSXjiMfjXOuALSIbuXDnqLlkAZTb+2Yab3lhvY5vvi+GbhsPCE3/yJf
   gSvveBstXGsPvsQmG6NdCUHSTlfwF3/w4NbpZ3fEjqsTeC2G9pqA36Nii
   O1g7k59tV4d1S2i0HC1utToDragL7S+NymYznFlC96GmuVr4ea1DD9uJX
   sYVBqu/sYtUy6FogZovGagE1CachSeo9cbHS2GLuYtH0qeovqbGQw4bha
   r8eC04XCgU69M8vb0+nXz6azN822HSAxe9LM++V3h36lXP6jqDssfY5Za
   Re0z9DTmahJOz3G4xalBdQT5SAQQyF1FwkoGJgRVkNWiWu7R4XTB3mCBd
   w==;
X-CSE-ConnectionGUID: 9KyZBmIGQMiWnVT8DSlQcw==
X-CSE-MsgGUID: 7nnHnGnmRiG73e0K0TxjBA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7514138"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7514138"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 08:22:50 -0800
X-CSE-ConnectionGUID: tn22x+CESG61h9oPLAcucw==
X-CSE-MsgGUID: lkav8wt3QBiv3hek9cugiQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="20257542"
Received: from weba0534.iind.intel.com ([10.66.185.45])
  by orviesa004.jf.intel.com with ESMTP; 29 Dec 2026 08:22:49 -0800
From: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: kiran.k@intel.com,
	chethan.tumkur.narayan@intel.com,
	Sai Teja Aluvala <aluvala.sai.teja@intel.com>
Subject: [PATCH v3 7/7] Bluetooth: btintel: Run FSEQ when setup starts in IML
Date: Tue, 29 Dec 2026 17:44:59 +0530
Message-ID: <445e4008f00bdd621464b58d1c253ee1a167d81c.1798546312.git.aluvala.sai.teja@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798546312.git.aluvala.sai.teja@intel.com>
References: <cover.1798546312.git.aluvala.sai.teja@intel.com>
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
long as the controller is still in IML; in any other state the
controller was reset and the flag is cleared as before. Controllers
that load the unlocker before the IML do so ahead of this point, so
FSEQ always runs after the unlocker.

A retry that starts in IML does not boot the IML again, so the DSBR
command that the first pass sends once the IML is running is not sent
on the retry.

The unlocker is also loaded after the IML boots on Scorpius Peak and
newer. If it was already loaded before FSEQ, the controller now runs
the operational firmware, so skip the load there instead of loading it
again.

Signed-off-by: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
---
 drivers/bluetooth/btintel.c | 53 ++++++++++++++++++++++++++++++++++---
 1 file changed, 50 insertions(+), 3 deletions(-)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index 9714b0da3a3b..da91fd0ee792 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -4257,6 +4257,7 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 	struct btintel_data *data = hci_get_priv(hdev);
 	u8 hw_variant = INTEL_HW_VARIANT(ver->cnvi_bt);
 	bool top_reset = btintel_test_flag(hdev, INTEL_TOP_RESET);
+	bool unlocker_loaded = btintel_test_flag(hdev, INTEL_UNLOCKER_LOADED);
 
 	bt_dev_dbg(hdev, "");
 
@@ -4276,6 +4277,13 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 	if (top_reset)
 		btintel_set_flag(hdev, INTEL_TOP_RESET);
 
+	/* A retry that finds the controller still in IML hasn't lost an
+	 * unlocker loaded by an earlier attempt. Any other state means the
+	 * controller was reset, which drops it.
+	 */
+	if (unlocker_loaded && ver->img_type == BTINTEL_IMG_IML)
+		btintel_set_flag(hdev, INTEL_UNLOCKER_LOADED);
+
 	if (top_reset && ver->img_type != BTINTEL_IMG_BOOTLOADER) {
 		bt_dev_warn(hdev, "TOP reset needs the bootloader, doing PLDR");
 		return -EALREADY;
@@ -4294,6 +4302,10 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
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
@@ -4311,6 +4323,31 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 		}
 	}
 
+	/* A previous setup attempt may have failed at the FSEQ stage and left
+	 * the controller in IML. FSEQ must still run before operational
+	 * firmware is prepared, so handle it here for that initial state.
+	 * The unlocker must be loaded before FSEQ. The legacy flow above has
+	 * done that already; otherwise load it first unless an earlier attempt
+	 * already did.
+	 *
+	 * Without FSEQ, or on USB, a retry that starts in IML takes the same
+	 * path as before FSEQ support and no unlocker is loaded here.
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
@@ -4334,11 +4371,20 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 		return err;
 	}
 
-	/* New unlocker flow (Scorpius Peak onwards):
+	/* Unlocker flow (Scorpius Peak onwards):
 	 * Boot ROM -> IML -> unlocker.sfi -> OPFW
+	 *
+	 * If setup started with the controller already in IML, the unlocker
+	 * was loaded before FSEQ, or by an earlier attempt, and the flag says
+	 * so; don't load it again.
+	 *
+	 * Apart from that flag test, this check is as it was before FSEQ
+	 * support: it runs on the version read after the boot above and
+	 * doesn't depend on the image type.
 	 */
 	if (hw_variant >= BTINTEL_HWID_SCP &&
-	    ver->api_lock && ver->unlock_policy == 1) {
+	    ver->api_lock && ver->unlock_policy == 1 &&
+	    !btintel_test_flag(hdev, INTEL_UNLOCKER_LOADED)) {
 		err = btintel_try_load_unlocker(hdev, ver);
 		if (err)
 			return err;
@@ -4347,7 +4393,8 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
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

