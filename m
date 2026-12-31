Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725813;
	b=bZ33aybA3LKFn3fbMH2YphRAU76O/ETb1qaJECPKsjv1vfYcFKzl6oNDE4vb8EhnPhAw
	 Re8S7W5olH5qy48CmtAUGjwCN6YXWufMkG+IjszWXVL3/3MK5nxYGg6kzilE+kRQQqfwL
	 gSzKUq3Kv5JFL49345nAfGul15ZrGFzd6EWDcK2m7ovxhaoEmT41aIA9PIReQPawEck+x
	 UjxZx6sL4cppioh1GXQmtQQbh1QnV3bZbE7hC3ngHTYwmvFYAz6fYb3FJX1belTlzQJpU
	 98+heuxtodvUfOn3SA/hP2oXH/pv2mrUSY7FwjmoXy207cRiz5u7i/EJeulRtMedNNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725813;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wZAffzOi1hyDgE21KqCgNFTzuckiNY53xbqPyQLxDNI=;
	b=IC7eDamgiSoAf3Z9bDtNNlRuTxkaEztLR//DEMAQLlaKd262lBtr2HDlrGk0Jbo3AY2K
	 I9ypGvtFQtzMtGrCFoS61ORadDbm73JLKHw7oZnJXrizZ6Bb+JHyFgFj0OMCKtpgeU0GB
	 b8s6EhREiJIQXfO9DOEuesEk+sYdR5OYErFBLf6KTINQJqweRpkgUEOs4vnen9wM8onEk
	 LUMevWfpnDMCduePzcNkPtWBSxWIlZZCS723cIljqj0ArOC2lZgIaiI5tXdWqq108rIsc
	 VACjXaVbvKsPEhMgQOmxavUIQVWh+vlgKAsm9eCFyw8p4nttct7XLmxuUQ7guf9b1rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XwYKMAH9;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C325606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 14:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C325606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XwYKMAH9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798725813; x=1830261813;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=wZAffzOi1hyDgE21KqCgNFTzuckiNY53xbqPyQLxDNI=;
  b=XwYKMAH976X0sJryanw5vMIHUxupRLiTP+y1Hpksus95QoXj0Oky4+7i
   FATQrs6F8rlMlCF4B/hNrRjpeTv2eEcklXSEcPaEwFNuovxjh7uu8xPth
   ebfcW2tgdubQerrGgeldvLKYach+1s2YFQ5ZBPyqEaP2CIa0AurhZKpIY
   ozQ1KA9OXl9vZErs4/+pt+gFH0F60XsBUlPnDHYMazd0R6qWb+XHuof++
   IYBNaVgU7Xt6Aouvezp0RvNTe2rzVWTmOdME6HAIbRRj4mdONo9RstLg3
   y5nPOv5XxekfMFCwgY/HswB8nZyIS/hQpQ9Rzc8eIH0tRA7E7SSOnVxEz
   g==;
X-CSE-ConnectionGUID: s6PIKXZ2SRiooDOLCSXVCw==
X-CSE-MsgGUID: KFBoC+7NS5+OSay1ED61yw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7542731"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7542731"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 06:03:33 -0800
X-CSE-ConnectionGUID: iefFBPn2R96tM0LqUpWcbA==
X-CSE-MsgGUID: +PmIJMfrRheETBGRgYUmAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20562234"
Received: from weba0534.iind.intel.com ([10.66.185.45])
  by orviesa005.jf.intel.com with ESMTP; 31 Dec 2026 06:03:32 -0800
From: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: kiran.k@intel.com,
	chethan.tumkur.narayan@intel.com,
	Sai Teja Aluvala <aluvala.sai.teja@intel.com>
Subject: [PATCH v5 3/8] Bluetooth: btintel: Load the unlocker only while in IML
Date: Thu, 31 Dec 2026 15:25:44 +0530
Message-ID: <be59660e83613ddb85197b2d27a7dd1d7056b109.1798710844.git.aluvala.sai.teja@intel.com>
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

On Scorpius Peak and newer the unlocker is loaded after the IML boots and
before the operational firmware:

  Boot ROM -> IML -> unlocker.sfi -> OPFW

The check runs on the version read after the boot, but doesn't test the
image type. When setup starts with the controller already in IML, for
example on a retry or when the driver binds to a controller left in IML,
that boot brings up the operational firmware, so the controller is no
longer in IML when the check is reached.

If intel/unlocker.sfi exists, btintel_try_load_unlocker() then asks
btintel_prepare_fw_download_tlv() for the unlocker. With the operational
firmware running, that function requests the IML image instead of the
unlocker, so the unlocker is never sent. Depending on the IML image, the
download then either fails with -EINVAL and resets the controller to the
bootloader, or reports that the firmware is already loaded, and
INTEL_UNLOCKER_LOADED is set without anything having been sent.

Only run the check when the controller is in IML.

Fixes: 154a6e79ad38 ("Bluetooth: btintel: load unlocker.sfi to allow unsigned firmware")
Signed-off-by: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
---
 drivers/bluetooth/btintel.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index 8245bb839b94..2d58e1e3f182 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -4090,9 +4090,14 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 
 	/* New unlocker flow (Scorpius Peak onwards):
 	 * Boot ROM -> IML -> unlocker.sfi -> OPFW
+	 *
+	 * The unlocker can only be loaded while the controller is in IML. If
+	 * setup started in IML, the boot above has already brought up the
+	 * operational firmware.
 	 */
 	if (hw_variant >= BTINTEL_HWID_SCP &&
-	    ver->api_lock && ver->unlock_policy == 1) {
+	    ver->api_lock && ver->unlock_policy == 1 &&
+	    ver->img_type == BTINTEL_IMG_IML) {
 		err = btintel_try_load_unlocker(hdev, ver);
 		if (err)
 			return err;
-- 
2.53.0

