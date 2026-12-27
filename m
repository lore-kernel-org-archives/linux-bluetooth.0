Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798367199;
	b=Bpa0qHtGFNUSAvuHd5atUhMfo70Xne0GLhmW66rDCURA62jZ3TFDqmmezBJVjWnW55MK
	 0KQogEDFpNV0sLQWyvb9VMjxhcLz+DXhbSz13lqXoDLHkAEJF6oElT+diIui7DEEd/RMM
	 KsaenKUlRcEaLyHt2SNhibDMwF2t6S2Cd5rPM/UMeZSGvDxZIrD3bEyRFwrUP71bKiTqt
	 JO4fHafRA3j7HSw9D1RXkrqQfAJbi3U6L+jK8CHi9u/9CLbts5v4o26l07MhWewPcDeJR
	 ZIeGcO7DYxVK+OgxdaCk6MD+xUEKAU/NmKT6m/bYKHC5rbUKBOEs/chJMNKqo2U18vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MHbc8SBsF+6UU6cXP1xjJLraMRRahI9qAHnwjXUqov0=;
	b=D92C7uAzL7yOHa+aHzmrdAGlMRyXXP0dVgo2kNNyjEWftuXt73hhf/GKUwquE7fg9Alq
	 PtdYLGaVxFkg6YWwIi8ztQ+1Xra6nwAVB9kWACxjHG6KOgc7LOokzhoEJxWyQlIaPyYty
	 2oRW1QKn61fHwrIlvpm4m5e7062XCeC+AgDzUCn36YRz++oVIR3pbr1zm6p86RzefdXnZ
	 nZie68tt5tAy/jKgto42S/ctZXeOwt7xWIkOkpxHSsFkQatUir5EEWiFOgIECoP1weY7F
	 og70yVS5bcGlpzPFfWs6GwpEr+FUyMaNu41mR2mmHPnbCVgZs4lCRxtfccIVYLmFGlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="V2/j2TdJ";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B24606A322
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 10:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02B24606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2/j2TdJ
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f076c2b102so411474f8f.1
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 02:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798367197; x=1798971997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MHbc8SBsF+6UU6cXP1xjJLraMRRahI9qAHnwjXUqov0=;
        b=V2/j2TdJ9ZPo10YVAjhIDhImsCU+Z/oWrpg7DrPUJquAXi5Jh8EuHB5Lu49rcA6Q3M
         h1meBrDZYTMM+Gel9/Ydj7QBiTWSqjJlANBQLfZkSQdl2LsPfey71RDKHA1MTdpu8/iB
         cGbWSUok1PNRY67z8qczQa949MitScYKo1bSI36kVECNYe+NulLEM0SLiaGMQpAKETxh
         F8aqkHUrsa9vP9C/tj+RcB7CuSI0bGLOYp+z4GmdldlBeYmjl8st4T9HJ630z62SYB4C
         7julPLnKWgVcAYnBWIYSaDdxLUzFAkKlDZaY+IRymXCWfWT5WMq6EunG82W4MjZt0G+r
         vSWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367197; x=1798971997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MHbc8SBsF+6UU6cXP1xjJLraMRRahI9qAHnwjXUqov0=;
        b=0DgFFeaDOV/f0oE7xbsIqnSkVu2RUakd+eRRjXsF44weAS66+/ipeOLubDhCdWXCt3
         58BbDglVcPcHBKznNYgRkonDDFNik4CmTKSoSjIm9AaSPQsusx114qeLt840YFTh63hc
         IPfQVP95jPSsntES2wyPCCXLz/lXf1n0/s9N9KP4Fd3VJi1vdZcSQGbUQWJUMkvgP6Rh
         S09cKwfgjlo51c+Xd/gBlkf0/thUF3E4Gcbk6M0OVqZXWgP6CkemtrcyXeqXkCA5Yj4W
         ssB94FO/4WPaZlGaLDvdkhGQPSFt/K6NT6VngKE+ECuNxT3GNoMFa2d16H9CZTYRQ/wZ
         TSiA==
X-Gm-Message-State: AB4q+uHU2UAJdX4pqPsWUCuEX0hLSfOrDPGLe9w5D9sBVXkQ/6cSbq8a
	2JzQ+HkMjC+gXOurDWqnCzcdtb9IQmMGSdRaCA7yl4WEQyMzD358/IPWo+179ciQ
X-Gm-Gg: AZFdTZdW/1onQRfpwl882yXnBEIPfZsZT5EhIRWjMXdMRGCMw4H9ALcYwRD6rU0sacY
	D59aaQzRAwsY4efJmJsEGFSYWIO52hrX1bmkpTISUmZWpRVbo4TBFIn6hLSni8s/vfxB9vLvbjv
	pgE849l/V6r4RpRVb49s3XTuWcAVMIVBT8UtFZaODg+CzNmRqdL4cf+QHPjQ41eM52LRI/LCx+Z
	lf9CJtu4p4trjLEsa9a/0GI428z7Iv+dkaGAwo/1knXASiAyahVjwpdGKMGE1vEP84kYm0wS0rD
	W6kYdUvJMFSeQXvNlEezSjaI9MmwaMVAKSImu+wqwTypGbi7quXFn7Irwt8d1zklarcj5y4R2l7
	Vev7E3lsMtw+3DYqhDTAn9v8QXvKMBaNGDUYUsKudcH2pIjUbXjxb2cnRVdY3cwK1MKVyF/xboJ
	fWEoWTuXFV/F9NFg6CFwYadG2jaIreJiVGeSuq5gk+74GBTeEqcLXpDkt7PeIeFzg/lKybR5Eim
	99SnaGhD0MgBrKL4u6qAkZ+QCWGD3jayC8w1PG43m/hY/Yco2Y4nA8C1vLE3K6wA/CaG0unJyHq
	SXM1RaWIcEShxcIjqSu6F9NzRVAJLMuf6bMeQJ8pg6XCDL87p2mQsJdSkjR6cTZSZ0E0XWL2YAK
	H
X-Received: by 2002:a5d:5d85:0:b0:4f1:566d:e6cc with SMTP id ffacd0b85a97d-4f1566de76fmr13240853f8f.1.1798367197301;
        Sun, 27 Dec 2026 02:26:37 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b387:6e00:9abb:9b4e:2a14:9e95])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm35638844f8f.33.2026.12.27.02.26.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:26:37 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v4 2/6] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Sun, 27 Dec 2026 11:26:19 +0100
Message-ID: <20261227102623.3485585-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261227102623.3485585-1-rolandschober1968@gmail.com>
References: <20261227102623.3485585-1-rolandschober1968@gmail.com>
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

Add the HCI definitions of the advertiser side of Periodic Advertising
with Responses (PAwR), from the Bluetooth Core Specification 5.4:

 - the LE feature bit of the PAwR advertiser;
 - LE Set Periodic Advertising Parameters [v2], which adds the subevent
   and response slot timing to the periodic advertising parameters;
 - LE Set Periodic Advertising Subevent Data, by which the host hands
   the controller the data of the next subevents;
 - LE Periodic Advertising Subevent Data Request, by which the
   controller asks for that data;
 - LE Periodic Advertising Response Report, which carries the responses
   received in the response slots of a subevent.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci.h      | 58 ++++++++++++++++++++++++++++++++
 include/net/bluetooth/hci_core.h |  3 ++
 2 files changed, 61 insertions(+)

diff --git a/include/net/bluetooth/hci.h b/include/net/bluetooth/hci.h
index 89881285fccc..3d69255a15a0 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -680,6 +680,7 @@ enum {
 #define HCI_LE_ISO_BROADCASTER		0x40
 #define HCI_LE_ISO_SYNC_RECEIVER	0x80
 #define HCI_LE_LL_EXT_FEATURE		0x80
+#define HCI_LE_PAWR_ADVERTISER		0x08	/* byte 5 */
 #define HCI_LE_CS			0x40
 #define HCI_LE_CS_HOST			0x80
 #define HCI_LE_SCI			0x01	/* byte 9 - Shorter Connection Intervals */
@@ -2315,6 +2316,37 @@ struct hci_cp_le_set_host_feature {
 	__u8     bit_value;
 } __packed;
 
+struct hci_le_per_adv_subevent_data {
+	__u8    subevent;
+	__u8    response_slot_start;
+	__u8    response_slot_count;
+	__u8    data_len;
+	__u8    data[] __counted_by(data_len);
+} __packed;
+
+/* What fits one command next to handle and num_subevents */
+#define HCI_MAX_PER_ADV_SUBEVENT_DATA_LEN	253
+
+#define HCI_OP_LE_SET_PER_ADV_SUBEVENT_DATA	0x2082
+struct hci_cp_le_set_per_adv_subevent_data {
+	__u8    handle;
+	__u8    num_subevents;
+	__u8    subevents[];
+} __packed;
+
+#define HCI_OP_LE_SET_PER_ADV_PARAMS_V2		0x2086
+struct hci_cp_le_set_per_adv_params_v2 {
+	__u8    handle;
+	__le16  min_interval;
+	__le16  max_interval;
+	__le16  periodic_properties;
+	__u8    num_subevents;
+	__u8    subevent_interval;
+	__u8    response_slot_delay;
+	__u8    response_slot_spacing;
+	__u8    num_response_slots;
+} __packed;
+
 #define HCI_OP_LE_READ_ALL_LOCAL_FEATURES	0x2087
 struct hci_rp_le_read_all_local_features {
 	__u8    status;
@@ -3401,6 +3433,32 @@ struct hci_evt_le_big_info_adv_report {
 	__u8    encryption;
 } __packed;
 
+#define HCI_EVT_LE_PER_ADV_SUBEVENT_DATA_REQ	0x27
+struct hci_evt_le_per_adv_subevent_data_req {
+	__u8    handle;
+	__u8    subevent_start;
+	__u8    subevent_data_count;
+} __packed;
+
+struct hci_le_per_adv_response {
+	__s8    tx_power;
+	__s8    rssi;
+	__u8    cte_type;
+	__u8    response_slot;
+	__u8    data_status;
+	__u8    data_len;
+	__u8    data[] __counted_by(data_len);
+} __packed;
+
+#define HCI_EVT_LE_PER_ADV_RESPONSE_REPORT	0x28
+struct hci_evt_le_per_adv_response_report {
+	__u8    handle;
+	__u8    subevent;
+	__u8    tx_status;
+	__u8    num_responses;
+	__u8    responses[];
+} __packed;
+
 #define HCI_EVT_LE_ALL_REMOTE_FEATURES_COMPLETE 0x2b
 struct hci_evt_le_read_all_remote_features_complete {
 	__u8    status;
diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index c3ea666960e8..4ec623bbbdad 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -2164,6 +2164,9 @@ void hci_conn_del_sysfs(struct hci_conn *conn);
 /* Periodic advertising support */
 #define per_adv_capable(dev) (((dev)->le_features[1] & HCI_LE_PERIODIC_ADV))
 
+/* Periodic Advertising with Responses support */
+#define pawr_adv_capable(dev) ((dev)->le_features[5] & HCI_LE_PAWR_ADVERTISER)
+
 /* CIS Master/Slave and BIS support */
 #define iso_capable(dev) (cis_capable(dev) || bis_capable(dev))
 #define iso_enabled(dev) (le_enabled(dev) && iso_capable(dev))
-- 
2.47.3

