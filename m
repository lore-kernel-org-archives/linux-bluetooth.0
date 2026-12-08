Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735598;
	b=bX/zNZA+7KUP7gVCf1hTKR1dlUEyIMQPNQowbpuKSyevc0b9EZRK5do8GMV+dtmTn9Hj
	 YUkKPZYOmi1cxnfHPSpfxYIp0Sf74HQQSIuFRnJkb++76BE6jE3Mawgwiwq6p+zAcEze8
	 YNMw29CoS+eoXrdm8uCHw68lo/xEeKDb58SlRdEQDPRI6EvcgXFU43iHrKDl3dnnjhNov
	 og/R9uo98RzSCyPfN+z6JFl+TzyfGjUHQRAoRLngXRu1JiFBb4LI7veOrt/ksNzrmCOTK
	 VsQEsspbjwVWseiCrcbQR57sg9uNJhSpHZqrCfarxecnUPUiG5hfz0lO6NspkwAdJgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
	b=j10T90IEt3/PykHaUYb/8Wq4PckfLPl+RGOWDsWwFHSlb6uwPKOrJbENsP0cEtkNiXHg
	 o0fCOmBJpfjuZJVyj/tb+iEwepNZwLh9sFYoLbK9Ez++rbQzIL++ZOugo21OqUhcr/okB
	 xDGZ6XFRbH+P/2fptjmPV0EY9SVi/eHqrQjqplSPHiqAyYn5EBhhhZJVwsqjnSNhZNvmZ
	 cER7J2+p/oyoAu5dYArdIAjwFG88pZGBPh4xpkaycQzUjRb7FVc8yVyd5Fh1FmIzzzl61
	 aInf9qo6Bu9JVvby7APqTZEbOm+UdgeVud2EHQ2XPjBKaQYACl7yt+tL4xnqcRcm7kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZNYN0ned;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54704606A686
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54704606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZNYN0ned
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb76bb36c7so4025625e9.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735597; x=1797340397; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=ZNYN0nedVvFCaG+/Zc0QcxrnJDiVTARwPTRoNWAUkCGkkpN+2p6srLvd7u06axHIFG
         kjVinJfg51KWrVHml0j36flABqNd9ba1iE6YrSdUWgZE5QZlyTLPS/7jMqDH/696Vx0o
         lFkHIjIZb37ndvyPLsdRfzqwMfI5zvhHYzcW6NqW7hXjh7mnw4gLVnuogfTc6sWcRKhm
         nQ6mddaPOGYfMegMbCqTMPqQ57YTEYH3uNQbfMucYes1mxAdnsuToBjNCQY8+vrMFEii
         a3z1zvxi/xDK1uDvNdn3u9Y99kb9i9fpF1Sj8fQomMtXypm96CQbQyIOjJ7UPt6H1Rc9
         TfrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735597; x=1797340397;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=2rEqS2RDnB54jku7q5kpe2rP6Eh71fFcY5Q72ZAk7qhq1tt9c89kkDtEvKewmIL6Jr
         ttJ0hLcbDQFpbboxDsa+FBnAmF6Ek8zmKD6kqINX7DVnSyQXry9oPiiR7VXKe48TlUFY
         W9pXPPt6FlkATgjTwZMAoCt7o03rE8DAnn2YREZr3r9cBdxs0qYNdb39w3vnZnnzLOTJ
         WwDb3VDzPMYmP8cndZcIfDb9HKumIfgJRZHuNsfM+ImHdiclkPD6Qr3rWy0KWD2080HV
         MwW0r1HLdIGHlTtOzvKEGWlNqEl0MZe1eNq/m2yjLF6QqgBT/umnUuaoyj9YoUU+72jV
         vQdw==
X-Gm-Message-State: APuU4Z9lcVPXU5jvg7dYsPJg0Sb11/Sd6ep6uUhu8Ew31fD/GMdagiDS
	pSbV/guLU7tFtIcxfw3ag6VruiYy/Z2xW2EHsfhn+QWAhdgbvpoihLnE0bwB0l71
X-Gm-Gg: AZFdTZfdlQ0YrrN/dIdoKy33B/NSlmu5t16jrf0qHbPhynWkOcSK7+6u2KSBLDhPliG
	9YI9T31JcbK45iazUAdwLY5uvYO3s3cMJg4VL3pxyUt9yXKcQWVUGwx31eg4o+4YCicT4GXYswL
	b3nmd8s1oiWao241jlOI3B6kczqY/fCUtEzQoBk3p0dMIos/G3fh80Njm87JOwOHeoGv9crDaP5
	Z9GinU2f+JRYKwLEkQlU6fI2jfTlR5lR+3JCE0oC+ibPpnbT4h20eaTQHt7iY1gLKCcyH8AH9Xg
	4hsf3cGl+OnmMLAVyLfG4p5OjOhHG6Uqs+64NbL2RO13JQofG7n2PsZD/Vr6RSDZe2q9Q/8Xmrf
	aDD0wRefxxHBMgxYjFcJRkgVWmkgvBPPqPsEshQHlQrNyf9mmkEBeUd64S5NH4J7nBjxi406z3E
	us0Rj230Ie+N2hnRFTPL+e+hZbIjdMvw3EJDsXeMJR0JR98GnuIsGf/eKVHM+16ECZgrLnAQOew
	OUqIV2J7WK5oEiUQsfTNC0cLw+KZTsyDfWhFZK01biwGNUeS8RceGL0teL8BaUIaYdzvVBu/Wkg
	g9nE7hA/d0s6qiPS4wkvLDbLdcO9SMTIrHpdjCs/CqUIwAlkSA==
X-Received: by 2002:a05:600c:1512:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bbf10aa40bmr139557425e9.2.1796735596682;
        Tue, 08 Dec 2026 05:13:16 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3bd:7300:723c:1eeb:d8a5:a057])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c52957sm51694305e9.2.2026.12.08.05.13.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:13:16 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v4 1/7] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Tue,  8 Dec 2026 14:12:55 +0100
Message-ID: <20261208131301.362874-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208131301.362874-1-rolandschober1968@gmail.com>
References: <20261208131301.362874-1-rolandschober1968@gmail.com>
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

