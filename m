Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532350;
	b=5cCj9g9kNkUmFhC4G1bs5wxbtfNWpq1y/wRqBBHRYoXyyepJqRJWAgmeROIsfNLpgt0O
	 NxhIvL+GlhIrNShDMN2Ly5Me01726HXnCRGXyPZX9jhlMZ3G8RgLeHaW66fFnhUq/vTej
	 izmgn5Wk1VWM8/ameEp+hWPJFACZbpzUFx8Z0QfxJosLIUxfI3QQzO8W+Lqb9YSIF7ECr
	 sovYfBdumdr9Mmus1JPnQgPRJ1SMwses9RwTEtEKqC/BhU2JnXVWQZHwUtQ9E7xGWrQpP
	 VLjPY8jlxieYkM5H3xWW7NXFm4RXreaulHIq0FVTo0T0aNZS+jUI8g37VAUcePxj+pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532350;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=r1KCuQHNJIbN85/3TX7izoB+JkKSUDtjGn7xITtqWsk=;
	b=QwjIlzU2+qtNF+kWQsJzUWnVz0nWcohgBMmIORuDoven7QpMhnjglDY7dMIreS4EGJvD
	 7Ui93FAoXp8BhqLzrLBzkQ3ibEM3u73XmT0LCJtzh2lDHOfZvSj5ZAbSOlhZA55M5COu9
	 ZKnPWkdMUZqEAk7V/qdIQ9YnylgAvDHrsbesCGdJ9ebafmoPxHNgAEL0Sn7ZkIZttyfZg
	 PHPLTk75NYq/ydfsZI2DsVyuL+m3S1UspV8DEVnoO9jR5HVW+QS1qn4A+cMWs7+aNgTMF
	 OI2AkjrUYXY/VueM0cb6jl97xntmMXO5U82JdpoePKHCq4DcdTQKyuFitg+hKMsf7VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G317kXzL;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D0D606A31D;
	Thu, 17 Dec 2026 18:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G317kXzL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797532349; x=1829068349;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=YYpbTytscvU88oYAttQjARJNSVppjvEUZO2R4DJc6no=;
  b=G317kXzLdminx8m8r6szkE7e0bIpsc4DlofRGTcov8PXRkrGTDaPzeKp
   aeI/rjG47YqrE1JIcqDT73ihLNg8XQwn2M0IpHopHSPqjy1539wKOtcMB
   CxOlIiENOoBn7njKjSuivGoMor+CFPG53EYKxF/k4+DoVFfNng4uIC+z8
   sjP9Y23TvDXg82FYx+Yr3U8TRgzNEKTGcmQKonHw12E1TN0639b4op6UG
   igJ+6ZLB91nBeYTXHq0Nuv497BeYOBqRwyqKr7ftxwqUzLrudcxAwjH6v
   JI5Ek6RgydIEt5HfZ+7sLwRkMBMu86sBN5FmVEsyRO6ErDinPXAbPXDOB
   Q==;
X-CSE-ConnectionGUID: HV/24/WtTji4L/yBtVwpLg==
X-CSE-MsgGUID: vw/7YhqMTQOH44GlSbHEFw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="174847"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="174847"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 10:32:28 -0800
X-CSE-ConnectionGUID: udabi0OZTrGtTRR5ToENxQ==
X-CSE-MsgGUID: iBooHCBKSLuMR2cotfyq9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17663698"
Received: from unknown (HELO WEBAPTLH032.iind.intel.com) ([10.49.96.116])
  by orviesa006.jf.intel.com with ESMTP; 17 Dec 2026 10:32:26 -0800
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
Subject: [PATCH v2] Bluetooth: btintel_pcie: Retry dbgc buffer allocation at minimum size
Date: Fri, 18 Dec 2026 00:02:22 +0530
Message-ID: <20261217183222.7997-1-ajay.k.v@intel.com>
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

A failed dbgc buffer allocation fails the probe. Retry once with
a single fragment of the minimum buffer size from the buffer
allocation TLV, or 32 KiB without YoYo.

Also report the allocated fragment count and size back and use
them for the firmware fragment table and the dump path instead
of the request.

The tlv parser compared the minimum, which is one whole buffer,
with a single requested fragment. Compare it with the total
request instead.

Signed-off-by: Ajay KV <ajay.k.v@intel.com>
---
 drivers/bluetooth/btintel_pcie.c       | 125 ++++++++++++++++++-------
 drivers/bluetooth/btintel_pcie_debug.c |   8 +-
 2 files changed, 97 insertions(+), 36 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index aaec2dc650c8..4ef0079fbf83 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -291,6 +291,10 @@ static inline bool btintel_pcie_dbg_to_wifi(struct btintel_pcie_data *data)
  * @frag: pointer to fragment buffer array
  * @buf_index: buffer index (for error messages)
  * @buf_count: number of buffers to allocate
+ * @per_buf_size: requested size of one fragment, in bytes
+ * @min_buf_size: size of the single fragment to fall back to, in bytes
+ * @out_count: receives the number of fragments that were allocated
+ * @out_buf_size: receives the fragment size that was allocated
  */
 static int btintel_pcie_alloc_dbgc_buf(struct btintel_pcie_data *data,
 				       struct data_buf **buf,
@@ -299,8 +303,12 @@ static int btintel_pcie_alloc_dbgc_buf(struct btintel_pcie_data *data,
 				       struct btintel_pcie_dbgc_ctxt_buf *frag,
 				       u32 buf_index,
 				       u32 buf_count,
-				       u32 per_buf_size)
+				       u32 per_buf_size,
+				       u32 min_buf_size,
+				       u32 *out_count,
+				       u32 *out_buf_size)
 {
+	u32 try_count, try_size;
 	struct data_buf *b;
 	int i;
 
@@ -311,33 +319,67 @@ static int btintel_pcie_alloc_dbgc_buf(struct btintel_pcie_data *data,
 		return -ENOMEM;
 	}
 
+	try_count = buf_count;
+	try_size = per_buf_size;
 	*v_addr = dmam_alloc_coherent(&data->pdev->dev,
-				      buf_count * per_buf_size,
-					p_addr,
-					GFP_KERNEL | __GFP_NOWARN);
+				      try_count * try_size,
+				      p_addr,
+				      GFP_KERNEL | __GFP_NOWARN);
+
+	/* The requested buffers are one allocation, so a failed one leaves
+	 * nothing behind to release. As on Windows, fall back once to a single
+	 * fragment of the minimum size when it is smaller than the total
+	 * request, keeping a smaller trace buffer rather than none.
+	 */
+	if (!*v_addr && min_buf_size && min_buf_size < try_count * try_size) {
+		BT_WARN("dbgc buf %u: %u x %u failed, retrying with 1 x %u",
+			buf_index + 1, buf_count, per_buf_size, min_buf_size);
+
+		try_count = 1;
+		try_size = min_buf_size;
+		*v_addr = dmam_alloc_coherent(&data->pdev->dev, try_size,
+					      p_addr,
+					      GFP_KERNEL | __GFP_NOWARN);
+		if (!*v_addr) {
+			BT_ERR("Failed to allocate dbgc buf: %u DMA (tried %u x %u, then 1 x %u)",
+			       buf_index + 1, buf_count, per_buf_size,
+			       min_buf_size);
+			return -ENOMEM;
+		}
+	}
+
 	if (!*v_addr) {
-		BT_ERR("Failed to allocate dbgc buf: %u DMA", buf_index + 1);
+		BT_ERR("Failed to allocate dbgc buf: %u DMA (tried %u x %u)",
+		       buf_index + 1, buf_count, per_buf_size);
 		return -ENOMEM;
 	}
 
-	for (i = 0; i < buf_count; i++) {
+	for (i = 0; i < try_count; i++) {
 		b = &(*buf)[i];
-		b->data_p_addr = *p_addr + i * per_buf_size;
-		b->data = *v_addr + i * per_buf_size;
+		b->data_p_addr = *p_addr + i * try_size;
+		b->data = *v_addr + i * try_size;
 		frag[i].buf_addr_lsb = lower_32_bits(b->data_p_addr);
 		frag[i].buf_addr_msb = upper_32_bits(b->data_p_addr);
-		frag[i].buf_size = per_buf_size;
+		frag[i].buf_size = try_size;
 	}
 
+	/* The caller caches these for the firmware and the dump path, which
+	 * walks that many fragments of that size; stale request values would
+	 * read past the buffer.
+	 */
+	*out_count = try_count;
+	*out_buf_size = try_size;
+
 	BT_INFO("dbgc buf %u allocated: frag_num=%u per_buf_size=%u total_size=%u",
-		buf_index + 1, buf_count, per_buf_size, buf_count * per_buf_size);
+		buf_index + 1, try_count, try_size, try_count * try_size);
 
 	return 0;
 }
 
 /* Returns false if YoYo is enabled and @alloc_id is not configured */
 static bool btintel_pcie_get_mdbgc_cfg(struct btintel_pcie_data *data,
-				       u32 alloc_id, u32 *count, u32 *size)
+				       u32 alloc_id, u32 *count, u32 *size,
+				       u32 *min_size)
 {
 	const struct btintel_pcie_buf_alloc *ba;
 
@@ -345,6 +387,8 @@ static bool btintel_pcie_get_mdbgc_cfg(struct btintel_pcie_data *data,
 	if (ba) {
 		*count = ba->max_num_frags;
 		*size = ba->req_buf_size / ba->max_num_frags;
+		/* The fallback is one fragment of this size, not a split */
+		*min_size = ba->min_buf_size;
 		return true;
 	}
 
@@ -353,6 +397,7 @@ static bool btintel_pcie_get_mdbgc_cfg(struct btintel_pcie_data *data,
 
 	*count = BTINTEL_PCIE_DBGC_BUFFER_COUNT;
 	*size = BTINTEL_PCIE_DBGC_BUFFER_SIZE;
+	*min_size = BTINTEL_PCIE_MIN_BUF_SIZE;
 	return true;
 }
 
@@ -365,7 +410,7 @@ static int btintel_pcie_setup_mdbgc(struct btintel_pcie_data *data)
 	struct btintel_pcie_mdbgc_ctxt db_frag;
 	u32 frag_size = sizeof(db_frag);
 	void *frag_v_addr;
-	u32 buf_count, buf_size;
+	u32 buf_count, buf_size, min_buf_size;
 	int err;
 
 	/* Allocate fragment context structure */
@@ -387,11 +432,8 @@ static int btintel_pcie_setup_mdbgc(struct btintel_pcie_data *data)
 
 	/* Allocate DBGC buffer 1 */
 	if (btintel_pcie_get_mdbgc_cfg(data, BTINTEL_PCIE_ALLOC_ID_DBGC1,
-				       &buf_count, &buf_size)) {
+				       &buf_count, &buf_size, &min_buf_size)) {
 		db_frag.buf1_index = BTINTEL_PCIE_MDBGC_ALLOCATIONID_1;
-		data->mdbgc.buf1_count = buf_count;
-		data->mdbgc.buf1_size = buf_size;
-		db_frag.buf1_count = buf_count;
 
 		err = btintel_pcie_alloc_dbgc_buf(data,
 						  &data->mdbgc.buf1,
@@ -400,18 +442,20 @@ static int btintel_pcie_setup_mdbgc(struct btintel_pcie_data *data)
 						  db_frag.buf1,
 						  0,
 						  buf_count,
-						  buf_size);
+						  buf_size,
+						  min_buf_size,
+						  &data->mdbgc.buf1_count,
+						  &data->mdbgc.buf1_size);
 		if (err)
 			return err;
+
+		db_frag.buf1_count = data->mdbgc.buf1_count;
 	}
 
 	/* Allocate DBGC buffer 2 */
 	if (btintel_pcie_get_mdbgc_cfg(data, BTINTEL_PCIE_ALLOC_ID_DBGC2,
-				       &buf_count, &buf_size)) {
+				       &buf_count, &buf_size, &min_buf_size)) {
 		db_frag.buf2_index = BTINTEL_PCIE_MDBGC_ALLOCATIONID_2;
-		data->mdbgc.buf2_count = buf_count;
-		data->mdbgc.buf2_size = buf_size;
-		db_frag.buf2_count = buf_count;
 
 		err = btintel_pcie_alloc_dbgc_buf(data,
 						  &data->mdbgc.buf2,
@@ -420,18 +464,20 @@ static int btintel_pcie_setup_mdbgc(struct btintel_pcie_data *data)
 						  db_frag.buf2,
 						  1,
 						  buf_count,
-						  buf_size);
+						  buf_size,
+						  min_buf_size,
+						  &data->mdbgc.buf2_count,
+						  &data->mdbgc.buf2_size);
 		if (err)
 			return err;
+
+		db_frag.buf2_count = data->mdbgc.buf2_count;
 	}
 
 	/* Allocate DBGC buffer 3 */
 	if (btintel_pcie_get_mdbgc_cfg(data, BTINTEL_PCIE_ALLOC_ID_DBGC3,
-				       &buf_count, &buf_size)) {
+				       &buf_count, &buf_size, &min_buf_size)) {
 		db_frag.buf3_index = BTINTEL_PCIE_MDBGC_ALLOCATIONID_3;
-		data->mdbgc.buf3_count = buf_count;
-		data->mdbgc.buf3_size = buf_size;
-		db_frag.buf3_count = buf_count;
 
 		err = btintel_pcie_alloc_dbgc_buf(data,
 						  &data->mdbgc.buf3,
@@ -440,9 +486,14 @@ static int btintel_pcie_setup_mdbgc(struct btintel_pcie_data *data)
 						  db_frag.buf3,
 						  2,
 						  buf_count,
-						  buf_size);
+						  buf_size,
+						  min_buf_size,
+						  &data->mdbgc.buf3_count,
+						  &data->mdbgc.buf3_size);
 		if (err)
 			return err;
+
+		db_frag.buf3_count = data->mdbgc.buf3_count;
 	}
 
 	/* Copy fragment to DMA coherent memory */
@@ -463,7 +514,7 @@ static int btintel_pcie_setup_dbgc(struct btintel_pcie_data *data)
 	struct btintel_pcie_dbgc_ctxt db_frag;
 	u32 frag_size = sizeof(db_frag);
 	const struct btintel_pcie_buf_alloc *ba;
-	u32 buf_count, buf_size;
+	u32 buf_count, buf_size, min_buf_size, alloc_count;
 	int err;
 
 	ba = btintel_pcie_yoyo_get_buf_alloc(&data->yoyo,
@@ -471,13 +522,12 @@ static int btintel_pcie_setup_dbgc(struct btintel_pcie_data *data)
 	buf_count = ba ? ba->max_num_frags : BTINTEL_PCIE_DBGC_BUFFER_COUNT;
 	buf_size = ba ? ba->req_buf_size / ba->max_num_frags :
 		BTINTEL_PCIE_DBGC_BUFFER_SIZE;
+	/* The fallback is one fragment of this size, not a split */
+	min_buf_size = ba ? ba->min_buf_size : BTINTEL_PCIE_MIN_BUF_SIZE;
 
 	BT_INFO("dbgc setup: frag_num=%u per_buf_size=%u total_size=%u",
 		buf_count, buf_size, buf_count * buf_size);
 
-	data->dbgc.count = buf_count;
-	data->dbgc.buf_size = buf_size;
-
 	/* Allocate fragment context structure */
 	data->dbgc.frag_v_addr = dmam_alloc_coherent(&data->pdev->dev,
 						     frag_size,
@@ -494,9 +544,6 @@ static int btintel_pcie_setup_dbgc(struct btintel_pcie_data *data)
 	memset(&db_frag, 0, sizeof(db_frag));
 	db_frag.magic_num = BTINTEL_PCIE_MAGIC_NUM;
 	db_frag.ver = BTINTEL_PCIE_DBGC_FRAG_VERSION;
-	db_frag.total_size = sizeof(db_frag.num_buf) +
-			     buf_count * sizeof(db_frag.bufs[0]);
-	db_frag.num_buf = buf_count;
 
 	/* Allocate DBGC buffers */
 	err = btintel_pcie_alloc_dbgc_buf(data,
@@ -506,10 +553,18 @@ static int btintel_pcie_setup_dbgc(struct btintel_pcie_data *data)
 					  db_frag.bufs,
 					  0,
 					  buf_count,
-					  buf_size);
+					  buf_size,
+					  min_buf_size,
+					  &alloc_count,
+					  &data->dbgc.buf_size);
 	if (err)
 		return err;
 
+	data->dbgc.count = alloc_count;
+	db_frag.total_size = sizeof(db_frag.num_buf) +
+			     alloc_count * sizeof(db_frag.bufs[0]);
+	db_frag.num_buf = alloc_count;
+
 	/* Copy fragment to DMA coherent memory */
 	memcpy(data->dbgc.frag_v_addr, &db_frag, sizeof(db_frag));
 	return 0;
diff --git a/drivers/bluetooth/btintel_pcie_debug.c b/drivers/bluetooth/btintel_pcie_debug.c
index 47ceb422b7ed..07f7a33328b8 100644
--- a/drivers/bluetooth/btintel_pcie_debug.c
+++ b/drivers/bluetooth/btintel_pcie_debug.c
@@ -395,12 +395,18 @@ static int btintel_pcie_yoyo_parse_buf_alloc(struct btintel_pcie_yoyo_ctx *ctx,
 		return -EINVAL;
 	}
 
+	/* req_buf_size is the total split over max_num_frags fragments, each
+	 * at least 32 KiB. min_buf_size is the size of the single fragment the
+	 * allocation falls back to, so it is never split and must itself fit
+	 * within the request.
+	 */
 	if (!max_num_frags || max_num_frags > BTINTEL_PCIE_MAX_BUF_FRAGS ||
 	    min_buf_size < BTINTEL_PCIE_MIN_BUF_SIZE ||
 	    min_buf_size > BTINTEL_PCIE_MAX_BUF_SIZE ||
 	    req_buf_size > BTINTEL_PCIE_MAX_BUF_SIZE ||
 	    req_buf_size % max_num_frags ||
-	    req_buf_size / max_num_frags < min_buf_size) {
+	    req_buf_size / max_num_frags < BTINTEL_PCIE_MIN_BUF_SIZE ||
+	    req_buf_size < min_buf_size) {
 		BT_WARN("YoYo: buf allocation id=%u req size=%u max frags=%u min size=%u",
 			alloc_id, req_buf_size, max_num_frags, min_buf_size);
 		return -EINVAL;
-- 
2.53.0

