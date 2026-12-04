Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367568;
	b=Z+cSESOjJAehG7bR/8VqjRXYEZRsd+EbqMR5Tskz2dUv9YKBEA7F008kDxieUMveEvON
	 Y3wrjk1LD65J9m9CoaSUBRLtSvrYVp7jgReVC9JzdOBAu2Ohau6YUNGNs+RozQVKmlsY2
	 GQAgZ0atMkt6gFYmLWBPR7Ywm8aJXNFTP31Ug02eCm5yWlsEWt1GRey6oxQ2P9u8BQr9v
	 sHsejow0gg2ty8dU93MlK4KwJ3AfiA/wkz6G6GPVcrRLW6p3N4syjebg+U+Oa2robKJC6
	 ySIGkrk+cf3mrseNUfLgMB2IzzLOKTohUIU3W0qw1BOG/zJuFEvhYgCFuLyu1LgU7yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367568;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=e7RwomvLqJdC/XTF/fsPwXFoWjXQx6rM9Ld5mnIiZXg=;
	b=N/EV97BP2AkwdPEmlO7dCTVMG3TunaUowz2gfYekYI1ybyWE9c15nYVqjT0vq0h41F/w
	 aR0ZFa1HMrHF+oduUlDi6vYsZCZzH9tR839/PcgsenEBou9Ys68wJ5LCoiMWzLlkP9GLc
	 O8+cT0O9FPym5rdtpC1fJcatkMUw6YNw4LfAsM/G94kUty3Rk4KYZ+0fuoTqKRBS1FrjY
	 LHs22/riq1XG4i/qIRiG95d4cv65gScmqAYtsewVN9PdHyVwJpMwOXMePrpyXYk2LJ7PP
	 JDb0DaH5PVYyO/zWPfQ8BleTlvXQ4gQoHHqiIbgAjwaccwULXlWiHj58L/m+x06N3Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NU7lQJVj;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF66E606A337;
	Fri,  4 Dec 2026 06:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF66E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NU7lQJVj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796367568; x=1827903568;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=e7RwomvLqJdC/XTF/fsPwXFoWjXQx6rM9Ld5mnIiZXg=;
  b=NU7lQJVjrqqwzUtrtCgYYRQoiHnD5lcc6dIzMQskufbz/U75SjQdSwss
   PmFll55NsljjhlL4e/Q8iPtcwQ7KEaKkMeQ9ejf4Bs3dXxPvria5j6WlP
   rl4cpHOZdhsS6aUkGNertHJwZ3x8a/UmrTpJyKcczp/Eu3vK46vJSLcLX
   8q1sWZcoJQQfzu26uO5sRUKI99G6R6nV8yUcXzLqZTrzNoJMaRotnP5lX
   cJlfraFaR13pWBxVMyilnIEsQl5XjvElUFOtAp1n/R8jjICqxiXamFdJ0
   VgwMGv49RhX5iu3jtA92TZXeb2K+pyoPfJN4YeRPMZCu8ENElwfmIE1xW
   w==;
X-CSE-ConnectionGUID: JVoc492WSGaDo6KHsD0YVA==
X-CSE-MsgGUID: L9Odyc2AQVCSe/QzVlVy+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5351098"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5351098"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 22:59:27 -0800
X-CSE-ConnectionGUID: 8pECNkuzRzOZdjd7uEvXEQ==
X-CSE-MsgGUID: A2VHK/OBQlCQDEbRF8e02A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14172065"
Received: from unknown (HELO WEBAPTLH032.iind.intel.com) ([10.66.250.231])
  by fmviesa009.fm.intel.com with ESMTP; 03 Dec 2026 22:59:24 -0800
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
Subject: [PATCH v1] Bluetooth: btintel_pcie: Rename yoyo enable flag to ENABLE_YOYO
Date: Fri,  4 Dec 2026 12:29:21 +0530
Message-ID: <20261204065921.108324-1-ajay.k.v@intel.com>
X-Mailer: git-send-email 2.53.0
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

The debug INI file gates the yoyo framework behind a key named
ENABLE_INI, which says where the setting comes from rather than what
it turns on, and so reads as if it enabled the INI file itself. The
other keys in that file name their target. Rename it, and the driver
state behind it, to ENABLE_YOYO so the name matches the feature it
controls. The same loader parses the file and the accepted values are
unchanged. ENABLE_INI was added in this development cycle and has not
been released, so no alias is kept.

Signed-off-by: Ajay KV <ajay.k.v@intel.com>
---
 drivers/bluetooth/btintel_pcie.c       |  4 ++--
 drivers/bluetooth/btintel_pcie.h       |  2 +-
 drivers/bluetooth/btintel_pcie_debug.c | 28 +++++++++++++-------------
 3 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index ab24c3c75f1b..03a1654a0766 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -5359,7 +5359,7 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 	data->log_mask = BTINTEL_PCIE_LOG_ALIVE_INTR | BTINTEL_PCIE_LOG_SX;
 	btintel_pcie_fatal_err_init(data);
 	data->pcie_alloc_init = false;
-	data->enable_ini = false;
+	data->enable_yoyo = false;
 	btintel_pcie_yoyo_init(&data->yoyo);
 	/* FLR can be invoked by echoing to debugfs path, so explicitly
 	 * initialized
@@ -5375,7 +5375,7 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 	pcie_configured = true;
 
 	pci_set_drvdata(pdev, data);
-	if (data->enable_ini) {
+	if (data->enable_yoyo) {
 		err = btintel_pcie_yoyo_load_and_parse(&data->yoyo, &pdev->dev);
 		if (err) {
 			BT_WARN("YoYo (BDF - %s): yoyo is not configured (%d)",
diff --git a/drivers/bluetooth/btintel_pcie.h b/drivers/bluetooth/btintel_pcie.h
index 8a2c424c9b9e..f4e804e133b7 100644
--- a/drivers/bluetooth/btintel_pcie.h
+++ b/drivers/bluetooth/btintel_pcie.h
@@ -857,7 +857,7 @@ struct btintel_pcie_data {
 	u32	img_resp_cache;
 	u32	dbg_path_cache;
 	u32	log_mask;
-	bool	enable_ini;
+	bool	enable_yoyo;
 	struct btintel_pcie_fatal_err_cfg fatal_err;
 	struct btintel_pcie_yoyo_ctx yoyo;
 
diff --git a/drivers/bluetooth/btintel_pcie_debug.c b/drivers/bluetooth/btintel_pcie_debug.c
index 24dbe087a3dd..47ceb422b7ed 100644
--- a/drivers/bluetooth/btintel_pcie_debug.c
+++ b/drivers/bluetooth/btintel_pcie_debug.c
@@ -62,16 +62,16 @@ static char *btintel_pcie_ini_next(char **cursor, char **key)
 	return NULL;
 }
 
-/* Loads optional "DBG_PATH=<value>", "ENABLE_INI=<value>" and
+/* Loads optional "DBG_PATH=<value>", "ENABLE_YOYO=<value>" and
  * "LOG_MASK=<value>" overrides from BTINTEL_PCIE_DBG_INI_FILE and applies
- * them to data->dbg_path_cache, data->enable_ini and data->log_mask.
+ * them to data->dbg_path_cache, data->enable_yoyo and data->log_mask.
  *
  * DBG_PATH accepts BTINTEL_PCIE_WIFI_DBGC (0x06, default) and
  * BTINTEL_PCIE_DRAM (0x01, legacy); an invalid or missing entry leaves
  * the cached value set by the caller unchanged.
  *
- * ENABLE_INI accepts 1 (enabled) or 0 (disabled); an invalid or missing
- * entry leaves data->enable_ini unchanged.
+ * ENABLE_YOYO accepts 1 (enabled) or 0 (disabled); an invalid or missing
+ * entry leaves data->enable_yoyo unchanged.
  *
  * LOG_MASK accepts any u32 bitmask (see BTINTEL_PCIE_DUMP_TX and friends).
  * The default enables alive interrupt and Sx logging; an invalid or missing
@@ -90,7 +90,7 @@ void btintel_pcie_load_dbg_path_from_ini(struct btintel_pcie_data *data)
 		       ini_file, PTR_ERR(buf), data->dbg_path_cache,
 		       data->log_mask);
 		if (data->dbg_path_cache != BTINTEL_PCIE_DRAM)
-			data->enable_ini = false;
+			data->enable_yoyo = false;
 		return;
 	}
 
@@ -122,28 +122,28 @@ void btintel_pcie_load_dbg_path_from_ini(struct btintel_pcie_data *data)
 				BT_WARN("Invalid LOG_MASK='%s' in %s, using log_mask=0x%08x",
 					val, ini_file, data->log_mask);
 			}
-		} else if (!strcasecmp(key, "ENABLE_INI")) {
-			BT_INFO("Read ENABLE_INI from %s: '%s'", ini_file, val);
+		} else if (!strcasecmp(key, "ENABLE_YOYO")) {
+			BT_INFO("Read ENABLE_YOYO from %s: '%s'", ini_file, val);
 			if (!kstrtouint(val, 0, &parsed) && parsed <= 1) {
-				data->enable_ini = !!parsed;
-				BT_INFO("WRT enable_ini accepted: %u",
-					data->enable_ini);
+				data->enable_yoyo = !!parsed;
+				BT_INFO("WRT enable_yoyo accepted: %u",
+					data->enable_yoyo);
 			} else {
-				BT_WARN("Invalid ENABLE_INI='%s' in %s, using enable_ini=%u",
-					val, ini_file, data->enable_ini);
+				BT_WARN("Invalid ENABLE_YOYO='%s' in %s, using enable_yoyo=%u",
+					val, ini_file, data->enable_yoyo);
 			}
 		}
 	}
 
 	if (data->dbg_path_cache != BTINTEL_PCIE_DRAM)
-		data->enable_ini = false;
+		data->enable_yoyo = false;
 
 	if (dbg_path_applied)
 		BT_DBG("Loaded dbg_path=0x%02x from %s", data->dbg_path_cache, ini_file);
 	else
 		BT_WARN("No valid DBG_PATH in %s, dbg_path=0x%02x", ini_file, data->dbg_path_cache);
 
-	BT_DBG("ENABLE_INI effective state: %u", data->enable_ini);
+	BT_DBG("ENABLE_YOYO effective state: %u", data->enable_yoyo);
 
 	if (log_mask_applied)
 		BT_DBG("Loaded log_mask=0x%08x from %s", data->log_mask, ini_file);
-- 
2.53.0

