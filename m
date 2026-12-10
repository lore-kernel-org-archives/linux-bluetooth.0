Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912089;
	b=hbmKJYw/RAm2QGnM8XHEAZJ0tbm/x6ofmUQFy3EjPkxJRdDji5jNxOMzx789KQi3l4Kf
	 Zuhbf6coIONx/2ttkemPzs3VtgRWE8UzqbjnkROyyaxVtx8xp6rp7d+DoCw4oLJHsdP83
	 CzLrTXLH9k3IMgLuRpbmr4G+x1WbghI3Xxp83ddg/cyzEsnNN4mggFzX4Xq5uDs6cL+Re
	 YJpUpOQs6Gtn9/c8ymFVlYTG7vwA6kQ55pXqChpRC/Qq4qXBC5amtdNq0bhETgq9M9VPA
	 K/5o0RZvRIBQAsmJ5P9mhwlRNlgzisgpPOMAQKrMSawum6glRkwj2wIZdWGv3f3CKOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
	b=mqBvKyzEjLHTLjnse0VY49aIV5wcxRXM0Nn3XKuAyE504oO6bV4/CKRiyVFz6XIXUO1e
	 MZcIPJL1HxMnw42wrCyc/ciCAre+AIbYXyOjShQsxhnMZlj4QQnbyRj3wMhVNyEeAUkeq
	 o6udUo3F78zS2pn3hzDOCX0VyeOiqhEZpg2YPFH/i3f88T4LBudtSSpACis1wv5A5j9Oz
	 gkDYyXXABCfob8qzF1tny22J7eX7IergqGbNY8/tIZElBiRyMkkeQrz2XphaglOB2gxi+
	 pmI9NH2VyrKVjaeoOygK0P09Uy9olYcqHHc4cSt1BpyIfJa97XUeJjhOAhOoMgyjUmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HrJDKDIf;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E39606A32F
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 14:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E39606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HrJDKDIf
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1a133f2fso289615e9.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 06:14:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912088; x=1797516888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=HrJDKDIfNXhwVNlcz9eu9YeJnjO2ViO3Evur0w9MMwZreEL1f/wq+Qv/uKic0iRpER
         Lswxgp+s5faxCVYLhRL6nMmfEBhVOIopt9bQLFxoM5IOIJDJEJv8V9QShx3BIMf1KFQD
         5auZO0SyLi00LFdL68IZ3fznCZ8l+kmDDbbOrqSXGqj1WBcPFgmh4qlAYIZElDVhpyKh
         xrJYKjYqPT5tRU5JHdOSzjKrtnjeNk31zRaQQThzeRKspyJYMHLoYnLy/QXftLWFCS7F
         EuivIlrk9WfAMyXSbR73sExkraEj6hSmetqnU/m4kq+S2MuwOg8OgitImc24p966igOK
         Z0Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912088; x=1797516888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=iG9Vk1Utmx6eaBkYFaV3J7uHBdudnyqZiCxlWYH8Xf9D1miuZ/ZXqT6JyzxfTaVchQ
         lKSbhSHOPEjmrhNVigmQBK8O50xwXcZlhS8kAK5WXU64BjP5+Hi6tbQKBXhOUSeo120m
         8RG5S4u3STGIPz/C2iQI90SVre/AHYR2URBWMOYcqKnYJ6hCDCFTuD/T1lxdQ7Y3zfcq
         sTEdwdQMF94bpMNMSUkaW/YR5r3prCIA9WgiTPPqSzaR+ihNrCq6W4irJctDNPTJULT+
         3iCT217wxH+hi4mMcNRzZo9oPAh2Op5TMsYgRQqpAMcflbVfL0scYGz4dNdrqqiRRekV
         u3Kg==
X-Gm-Message-State: APuU4Z/tNJUoH8Hm0u61jIEXH5CMD+t+PqaPFw6uDKsEYjuZNhA/S3xe
	3NZN5n4XXt0HTAzzRoMHXWjr5mlv835SajEiQCpXc7tsVERc7DqIlV0e+fCcJZQxm7s=
X-Gm-Gg: AZFdTZdizdEug8N0YaXPQRaBopi3NbExckYzPSUqc1th4ATfEIwqTCkDp8neN+yEU2D
	eZkPdFWsToShwdOjgGfb+bC7k6CnddIoXRpeISTfhfsOVajUThsCEWHrDbsuxgAZAdTSyN4APsW
	TcqlJDo23KK7dEoMpAkx3fWBTJKjLnARM4qc16AXVJZtGsOYY1O7Isr4aH+TmUqPvF7DVeJqenl
	6gwEatt/0ZtZVlf1hs1qgmyc+ma53LOztO27439h8PhdASbnY2SQnTdi9AG9eZ5RTx+R3RTYoKE
	EqmnWkh+krLASizVi9vBFPO6gstTAAD7NfziCltAgQwHFP9njkrvw6G5DkH/aUabABFN08ARpGS
	ougqz5MTxvCKRJMSjqpsL/beyWpXfLsSn1Mq+lQ6ZzktY7yEHd5PWcIGWfJpZwvIb+WqDTi4ytZ
	/u3cbg33IrmvtSh+ODpLszncL5BJLKZgdyh5RpOLn2hFb/8eplthtyJkThCLnVVqudeRhBY7m3A
	UGuVo4mhN3PQbKgfTwSUYl0g6mcefdsYNtlnr7k9ozYuEzqDC9VGjmexB3a8yhPi9Qbw2AtS6Pm
	4R8nilar8Nbf1fwRsQF45feQWdDbHpjaq1A=
X-Received: by 2002:a05:600d:10:b0:4bb:bec2:33ee with SMTP id 5b1f17b1804b1-4bc11ede5a4mr59356515e9.1.1796912087813;
        Thu, 10 Dec 2026 06:14:47 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02567esm63033165e9.9.2026.12.10.06.14.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:14:47 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v16 1/5] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Thu, 10 Dec 2026 15:14:23 +0100
Message-ID: <20261210141427.878046-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210141427.878046-1-rolandschober1968@gmail.com>
References: <20261210141427.878046-1-rolandschober1968@gmail.com>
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

