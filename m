Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638878;
	b=BnTTAhzufqfD1rsjC5eYzBgz7DJuAfM8aSGBRMm4oRd/G8uBL/zvZ9PB1VnKcerXRXte
	 4rW3JXubaH/BMxhzgCs2uCS033Y8/iHbKC1E6kKhhlFXsHM8VJRRH//2WYkgtpr72/+fs
	 ww1XzWWG9yROJFyBfGRkiGX1EU8Oy1lmA0Vqly30L6AHqC6fXMcQL8v1PkykgEPRwYOzJ
	 FGhEegsL1tHqUeU7bHW+tMz8klSL276PiKe3Qs+lBuCMTSUV9snZp6DO8CMJrTeH4kd+x
	 TNETLKKOwZmQhuIBQ4ig8Znbe0xG1fdAt52e+6Xtpku1adAkL6yRy7BLiYJ0JkowU0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638878;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=74Ubs8f1fedBR4NDgqv5V1vTJArFHWYyN6TVQP5LrZ4=;
	b=UXbCUWTGx3iDJhq8w9uqIzvbItisZaEPGFBUAl9+tNdBkgtHE0SAUg1ZRQGkLDkjinQB
	 fE/d7viry+A/Bbdrifbz1LyGfQQc01rGvc+9Yx4p/QTXmzyr7XwsPTwqS0pQSH3JAz8LN
	 sWEfREpLliO/2nZ6V3awptB46LWcM4UJ+GfibyE3zwGC8b3e3BZf2BMyWMSDnwnIZvUo1
	 CsTyNRdmhhy6tzK8Gt04cdPoTrFw2XUaOSTGUOya+8r9WJXeNsxciTt7AnI4Z74x1hSMr
	 UTQWYPTjCud7tD/L1wz1Jfyn7aluQMlSZvKAKwIPTLkX91hCFV+qLxaXPwKv1r/KndA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EjM9Am7E;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE343606A682
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 13:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE343606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EjM9Am7E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798638878; x=1830174878;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=74Ubs8f1fedBR4NDgqv5V1vTJArFHWYyN6TVQP5LrZ4=;
  b=EjM9Am7EEOAbqJ5k1Zg38nlrG5CFpgJif1GdGCJ5YPcaCIU0LKwhSSTe
   rK++4kUMTXNqjMKsplY9iHYWQ9FFm9Y5vQ4SWPitdWvMNO/uUo3M4apWw
   0Oc6F7q7J/zAaCYYTDNMVsDGtWdp2nF25KmZ1xjzZl14ab1JKWkOBLzA/
   ATdhS9Ol0AiPege52RupKY5cgbt45CGzGAe+CM99Qu157iTT2q62X4gC2
   xxgG0bcunshJByeXytpJQYhMP+H/2HdKu6E9IvMRIzV+LIuHSmdjcF3XA
   TWQcU6/GhXTMnSGyde4+prLpPHliD7erQzjOAbIJSzj8/2UCaSCDfV8kc
   g==;
X-CSE-ConnectionGUID: eJnbog1vSb2GAlY1Br1VYA==
X-CSE-MsgGUID: 2B8cROcGS8SDYVeVF+KQFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7463401"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7463401"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 05:54:37 -0800
X-CSE-ConnectionGUID: YWBOsBLDTfO5ftS+BUPeqQ==
X-CSE-MsgGUID: /RhVHciVS0G+CSe8jQIRjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21007532"
Received: from weba0534.iind.intel.com ([10.66.185.45])
  by fmviesa009.fm.intel.com with ESMTP; 30 Dec 2026 05:54:36 -0800
From: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: kiran.k@intel.com,
	chethan.tumkur.narayan@intel.com,
	Sai Teja Aluvala <aluvala.sai.teja@intel.com>
Subject: [PATCH v4 3/8] Bluetooth: btintel: Load the unlocker only while in IML
Date: Wed, 30 Dec 2026 15:16:49 +0530
Message-ID: <a72a9bbeb912c57ea3ef321ad8b0434c0074826b.1798594846.git.aluvala.sai.teja@intel.com>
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
index 9ccdeb89c020..cd07ba9023af 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -4089,9 +4089,14 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 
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

