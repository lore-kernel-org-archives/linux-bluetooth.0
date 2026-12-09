Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848457;
	b=QkLLoWI5XlX0IY5tcSwZ1SEDxaWB/yFVd4znDTy0K5FhElGXFFX0jgPSqKRtO8A4Zjlj
	 oXiu8fANSSNthX0r6F2m3jat94LN2QATkk1ocOUsVhU8tnR5oWNb51go9IOqc6+cwxX3B
	 o2e7uTdWPVNklzajYLno4MUlCj6WrvpruO/f7CmM62t6xcXFTPWI/uOPkcJu1XcG6KbkR
	 q2I7X0gMyhi5w28cdciqV8FXyKZxR5skXD4u4/U85+f7/7ISut8AAZsYKu1QUJuVQNDDD
	 jf/VRWzO6TRnkddeCUZAS23xWJ5tDthveLXxOJcAPHupwhLsylfVP/MPfdkgy/CA7Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
	b=NAZ1Z6w7CK66OeRiezFqLAEQfUPyRgnddpyhuMAPmkvDvZfIxtq1WShegkVnRi6xHlUw
	 hZS22o6OK0ER9dQukxILk/xL+Su0GZKtIH6DfFplu2jUCbdi+mC3v0VMxdS6YUL2FR+4D
	 o21ZooPAmHs52YWLt40/fY5HwEf96P3g5PdSCnWVsjLibW5GqlKBl4OtrEllABW1oOvRT
	 d8if3PweD7FKtjsWY2e8tnICtNVoXjebMty0ig5AqyJo7taUlQIdzp0G2qgIxNUkiL74F
	 VJ6iOI6DKgZagagFydDI+sVxRI+Q6vhsMp6otj3o6a7A6PGD1KcVfZLyOsZEHFfwNCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aMbwxkgq;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF40606A32D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BF40606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aMbwxkgq
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb67b3a18aso1568495e9.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796848455; x=1797453255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=aMbwxkgqTbLIFaJnvy4eJyL06blrtBO+6nPxpc60lvVCzGaobDCDkSJoNVZ/5DVIOX
         B9a21ho0+g29wd3JapsYbymkiW5Dnc8PsPo0m2VRbcOudi7ohgd9tl9OMAPsC5WSSX1N
         M/jqYSIYlqjym3i8VXY4jCvG02V4DSK6z/BlVx/HdLWfwwTHB7j2q8hN6cEtDJZPfbwM
         I2bjsfTwBTSDn2sVkcSh3aVg/l70MbPXXy5ef4KxznGuD7KuFcw8OAgGMwLxLLF6T9P+
         umrODdfd9RqkXC3XU2VW30RKausFOwXQhlxOx/KgbiRsn2kvnzaAPb40vcvftMHrwCO0
         xQeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848455; x=1797453255;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=WVFwe3oR1uNMKwwQ4NJS3nAV8OYWNpPtfl0Z5Fg9j/y1a0pN9bcbId0C8seTkvcx9Y
         f8o6lEWXxS+pyoqd1Y8YmwyB32uiJYb/XIMf8AR596yBz6tgeNHrFXhcWxmLDfZLI2lN
         /kPmTzq0wLmYzdJ8Xh1n5Hei4Kh/M848l9857DtryHlCMRoqBkv7fg2r9mcU6tgXivWV
         kmcaW9UK+RG8LWNADSRsgMYrCguYD1Gr/5fm0ai67L4I1BuMN1zia7HHhgF0eq6yUk7n
         fYrRin16+MJcB3tAHlrMe6khug9YXGLIRJU6BTbGcr5Tqj28bopjqe+f2m3y2u68azEK
         3qsQ==
X-Gm-Message-State: APuU4Z9iFC/nNL7FXRlWLX7BWQ6YxVOOXVEiB2BmIXh3W2xMdr24iPzo
	x4iZjralXdzVJTgRS4qq5cB4zyKcE2jmPI+SA1T7Oo/UZESnLPf1MKznixZI50CVqHc=
X-Gm-Gg: AZFdTZcKYJAjZVV+z8f5j1gIRx197Tq0HvqPuTtf44jHysAjE2NiLEthDUtnaxYH4Dt
	SqMfFOSC6DDwePidNN6BEJzUMLANXI0FILN90zIdgLl1p8jTdf+gxhNgC1xvPN8DL2GjWTaDQyV
	FQgJNSOnAkG7GBARcv25BanKPBpDzoZeTEXIGBoPnWqWNuYAZ9kMJQc80V6Y4zX6/5rqSXwm9Qm
	Nvm795HST3Rmrp/JQb5aiLl77U21VPe6v7Cek18pZ2IPCf2ws6PVO1AQaCwmasSRPcJzUsf6U1+
	V/0+4gkL5MFhl/56sXR/qY674Ci4j0BJ8Q6wPq4wrBBcMT+pYT4uUgSUyFXtW8w6GjexQLBNaj0
	Mha2Nbtgh+vJ86VXXFJFrXc2wvWlZWJaOUhQRtnQrBv1p1e8ma9nzFTzC5O3hUSzwmvMkss/giA
	/in4BJipJSiCPDZ9JEcFjtfSebqMZSoDu+uouOyYZ+ePZyZd3oy6O2qtiQwiAmETU7290ThZAbE
	Mb3M4J6+OyRuM2DdyaFouphDrJYSu+iUF6fyfHU4Sk05FgcLfwJkuJKlQzgkwgYwAa16ezObhea
	jOMvCtF3PXRXdawjb/3cmNTJjRkwBDRgFCmEAyLehstUYS95smYzsAwW5QF7woBtnLe4gxWvbw=
	=
X-Received: by 2002:a05:600c:6c87:b0:4bb:b631:92e3 with SMTP id 5b1f17b1804b1-4bc11f003dfmr31106465e9.2.1796848454908;
        Wed, 09 Dec 2026 12:34:14 -0800 (PST)
Received: from localhost.localdomain (mail.stadtwerke-dachau.de. [37.156.81.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aaf2cbasm3446715e9.4.2026.12.09.12.34.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:34:14 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v10 1/5] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Wed,  9 Dec 2026 21:33:48 +0100
Message-ID: <20261209203352.199162-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209203352.199162-1-rolandschober1968@gmail.com>
References: <20261209203352.199162-1-rolandschober1968@gmail.com>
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

 - the LE feature bits of the PAwR advertiser and scanner;
 - LE Set Periodic Advertising Parameters [v2], which adds the subevent
   and response slot timing to the periodic advertising parameters;
 - LE Set Periodic Advertising Subevent Data, by which the host hands
   the controller the data of the next subevents;
 - LE Periodic Advertising Subevent Data Request, by which the
   controller asks for that data;
 - LE Periodic Advertising Response Report, which carries the responses
   received in the response slots of a subevent.

Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci.h      | 59 ++++++++++++++++++++++++++++++++
 include/net/bluetooth/hci_core.h |  6 ++++
 2 files changed, 65 insertions(+)

diff --git a/include/net/bluetooth/hci.h b/include/net/bluetooth/hci.h
index ac64780274a5..56fab533ed27 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -659,6 +659,8 @@ enum {
 #define HCI_LE_ISO_BROADCASTER		0x40
 #define HCI_LE_ISO_SYNC_RECEIVER	0x80
 #define HCI_LE_LL_EXT_FEATURE		0x80
+#define HCI_LE_PAWR_ADVERTISER		0x08	/* byte 5 */
+#define HCI_LE_PAWR_SCANNER		0x10	/* byte 5 */
 #define HCI_LE_CS			0x40
 #define HCI_LE_CS_HOST			0x80
 #define HCI_LE_SCI			0x01	/* byte 9 - Shorter Connection Intervals */
@@ -2294,6 +2296,37 @@ struct hci_cp_le_set_host_feature {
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
@@ -3380,6 +3413,32 @@ struct hci_evt_le_big_info_adv_report {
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
index a5a759e8f257..ebe6c8e1e346 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -2161,6 +2161,12 @@ void hci_conn_del_sysfs(struct hci_conn *conn);
 /* Periodic advertising support */
 #define per_adv_capable(dev) (((dev)->le_features[1] & HCI_LE_PERIODIC_ADV))
 
+/* Periodic Advertising with Responses support */
+#define pawr_adv_capable(dev) \
+	((dev)->le_features[5] & HCI_LE_PAWR_ADVERTISER)
+#define pawr_scan_capable(dev) \
+	((dev)->le_features[5] & HCI_LE_PAWR_SCANNER)
+
 /* CIS Master/Slave and BIS support */
 #define iso_capable(dev) (cis_capable(dev) || bis_capable(dev))
 #define iso_enabled(dev) (le_enabled(dev) && iso_capable(dev))
-- 
2.47.3

