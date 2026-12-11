Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981219;
	b=W7XoHMPEAy0uW+9is8rK6VKeJhUjg97ET6kHSeVh4xJjrDO+UL9dGD6KxHSFbFic2zOz
	 f5Vz0xPZw3oi9hoEH+mn8VFlrU012YczeWhB9nXGKI6t+X5TQFVDWV+selzicRh8h60KY
	 D/pFwoTLsVGrYs0tcdetd8X/c9JRp3SBZAcjRdCQs20JwA174zBE6jhBP7MxVllwwjcYJ
	 r9b+Pwm1FHe9eU2UhyUSRtnR2nN5cxnMuzVLTyrdx0QqohtZ1YsBxkX3A/9hTGcvtBvlz
	 up/kS5v8PEdlkXEabOFuQ1OzUzBwP7AoB3j6g6aY7zviOUHXFxPtP+u63k1Ccg/z3ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
	b=5CoB/ICyBgu3ynzKt0x/x+q+hCTybo4xyg4T3AqUxjuBoh7RIGjtPQTYpP+f156Q8ZkO
	 369PmY2ny3pJ+9qAXwczhO5vYk+U6VyeZS4zKkKVkpwNRjhMQYN7x5CFNrYypLCTRpR0M
	 ZUcwZq+Nd7RbCc2kOgnvyzb8vINAUPR2A0XQ+zKGCRF8XoAzD3k0v7bLJVPbuaMSJSFfs
	 rIuyRg+gYCuzq/9+49f25pya4q+JWGkG0W+2aa5PzU/2yi+VjaSZys84/HHkgo1FG5mKD
	 5tHHLfwD6FXUfFfOQOQcZN2V91hBp3sSDwXOUvlFMUdxAoGFpHKKJg0IVFJEsDAqY8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TFH35VUl;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D07606A31D
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 09:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D07606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TFH35VUl
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a68f888a41so809545e9.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 01:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981217; x=1797586017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=TFH35VUliTRUVs33nCkCbpTeSS4VXOw211gZTitF9tNBjy/YsfSV754aMDtTCcfqJJ
         RRJ5EBtMhOY1djJicVEbTqk86gJhEwRK7GFWCMM4gFe+E90eVxirDBuGq3BDAvs6Q98O
         5H4Xs0BblCUwLoLjbsbgBYq9ebr8nxk4RZ4tJ/sO9MtzW/jOQEDPzpHCqP71Ia1ZfMDs
         z7YJSrREb/phkyKGn6zh/0gFJlCZv9Zdby1RbTyEfkp7WMgHmy3P/ckfTJ6xbfQlPTdj
         /EsifTN1wQFlNPKabOlWhHd0M2vHAZqX/47yCo4M7JaQ9P0rMZCHdID7iPPMSNto1tSI
         Js0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981217; x=1797586017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=Sk2dgXS0M3jZGbQ4GbeopmgmL71CERYbIRs7CKH2VU6iHMmWxpHonUh3UJ4PMZEpTw
         0kGcWiPAqWGKrVCYXEWFRZOLn6o/rRS3wGloK+41jXg4pnALNfI7txnPGlHCH8X1/D1j
         0009yUpGFVvw1RAO/hJ5ojNddjQnozTDMjlBWT54pe3r3vRASoV4NIxjOZJaxeczKZUN
         t7gn/mGlSWK1BmZZ603xCkc7KCB1uoimXwxt+XmVhdCbm/MIxkPGWtLgmaF6X+484ZwF
         XPOCtQRPWS4RwBf7MroCOhUy49aiLMNr95vAYGE/eB4k5CjglR+Vupjn5AD7KCZ4hLyC
         Y82w==
X-Gm-Message-State: APuU4Z/14aZG6sh2MWvAF9xb7sHp3G/eDzhF/mtSTp2loiwk3F0ACdsW
	c/0PaOPtxouU07ubO3Dua84FbCz+6KUHbXMrNSi6umsPS4Uormdzd1VS7Ps6PFdL6AQ=
X-Gm-Gg: AZFdTZfATZIf2SHM5p4Y/4SXLAS66RmWbPsdFhbJFl9UV07XXRd668CVbb7yq7haf7G
	1qImadUxcTKK56mHaAsMOGcDR0afXvKpY4iX/VclJw8dS6KA4h4bh8yqragqSDZY3iwL0bJZIjI
	9+ly0JF6YhT6y/y9ndouck7m8Bu5Nd0VcTJSBEhqBJ0g161pfPEOLoAo5SzV16uFxFHJ4K5dZi6
	KJ5BTKecpIZUT9oG1oTQzrXwAl+qVBdXDU5bn52c+uTyqSfONfNQV3VKVMaXDy1ii8gynCpxoXJ
	24R3WjirvLSR6BR9ST51K3XWZ31WxyGlee9UiT4XRqCXYSk9e91UHn+G6Z1r2bJyARAIsoTui+7
	2mRFZH5rAHbGdYQdN2JyfrfuVrv4yIz4f27aTDtUNdq0rNBiO3+/Uq7lNEmpW8heqgwHhRQGdlk
	fF9djUMEcjjpy9aA2FmixKGvsbexjym/LgsCqJFk/3ZOBv1ZQP7lQHy8c87YTfgXLq36dAjnAF9
	hqUnrOUPqEc88cmLIL2W1SiqgRzSBwwOwhHlkdqU45A+J1qxBjG9Y13qslVgh7bsIOiwFFL17Ls
	wObZk5JKE/U+BdRirZ5UG0P8AVS3ciDaq5Q=
X-Received: by 2002:a05:600c:5909:b0:4bb:7ad8:99f2 with SMTP id 5b1f17b1804b1-4bc277f7bf1mr26721795e9.0.1796981217042;
        Fri, 11 Dec 2026 01:26:57 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm34573635e9.0.2026.12.11.01.26.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:26:56 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v20 1/5] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Fri, 11 Dec 2026 10:26:41 +0100
Message-ID: <20261211092645.139008-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211092645.139008-1-rolandschober1968@gmail.com>
References: <20261211092645.139008-1-rolandschober1968@gmail.com>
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

