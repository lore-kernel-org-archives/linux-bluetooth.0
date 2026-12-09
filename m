Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824758;
	b=PzqSMPRSffCs6izqZhSoF2zFAiD1cpIwBPeG97aw37Mcd8TuSOIwP6NbGDRvytYm09NW
	 D0GzUM0vH/yJ4m4zv+rs87FoHmzRjNkModWu8Be42SleicjKxqkrVek3UBTiqCJaTD6HL
	 yjP+E5DwM14P6ntz7yiIQq4JfLhT9xm1EmgPWcFg37tNMzE+3n15WRHbbBfWFMeLCEO7t
	 09ZAdeHiZCewKvf4qtl4/ULXSc7h+aByxnpR+e0CNeqEa6iAaGkDG4XvcKectnGtdRjww
	 mgFC63xIydaOonySyawktFt2pbKgzLWly/aySA2jaBUN6w0oxKSpR4mQM6mSFleVZrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
	b=sZW2qp8bux1dGsXsXooWrtDHoNKvyccWftjrnJd9JchcUjp72S8S6YUMplu6iAIo/LjP
	 9eloNU1+KDNkpqQ8S4FncvbEM7Y6aVS02IexsjQRj/gAR2AnkG/5dNqpn9DXK137H1fb4
	 e0UrJoBLJgr9A/+XhBfmy4VsvOOcKvOd0xD7mCrm8Vq8MCZHvKoifI+9cQQfC1PvNXsfi
	 cNJalvweZJKrfn0GxErVoO6EVYl4RMah6WnhNOB9GUeAr/YpQ4LSq1SHMD+9pDUeNwgqD
	 nY0s0WZhyDmw/AJRn83kmIA6yymF/2hGrmZkNaRDgbeHAELMZnwGa0jW9d3xsy4X/2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjSVJKoY;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA212606A33B
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 13:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA212606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjSVJKoY
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48ff6bd58b8so71554f8f.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 05:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796824756; x=1797429556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=jjSVJKoY3oi7rpk2eY3fCCqjawA8kAoWr6hb08xI4f2aI9Z/FmMXGW146KAkC+FAjj
         XylhQR2PneN5MXrnufV8v0NmzMo6PZQU1NSn08NH/SBH3ljprCmYcvteh5/FJuDrlmPi
         zpZ+nSNV+8WZlMhwh5eL8HOXlCV7M9U2uMZzvR5Uj3+YMx7c7jNanHizjLJztMwqk58q
         njdp6rpZE/wAOdhfNmXzmxwQokVG/6+c/plXL2VLPly0TLQn16w8bwcy4UZgGvUKqwBF
         42KExGpmoIq2XicoizJxlrmjjr3MIfzmHkU4BcK6XPy1AQRwZxEkJR0HTsenYiF9uvDe
         FR9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824756; x=1797429556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=0UyHolHDlneLg2Iag9QsKjx0dyHg5ltiP6O5/gcO3TCU4OwCYYNmU7Zjx43+ZVdWK2
         fF3XjGo5zTsKl4PWH86j2KDO9rKKq0O5rJwQeAtVTNJ/EAJ91CAVsv/HY9gvhlLERRCs
         Vh3wQIyn4wsA4n74kMPEBh3YHNB4aTXQS13GWXdRmiYRG76OpYNt6ZQeTXffvvYUDV/E
         6uNcFybi8gMVUf+kZIkr6KQZODgsTfbaGdA4kBD4QVyAWE/GIiybUwMDp1CYkayKF4xf
         +BZkX5J0zwV8gtoiVwiCQ5FzjqqPfkhlVtJA6T2OzELjSSQYCa1m7bpqAl8cVuZi7YK2
         jTvA==
X-Gm-Message-State: APuU4Z8GUhNe7uFuqxwouAWn794yRB/dxk2FSvP4ZdO/2jhzUkxnAOkI
	OUyxga8Bs+FoORduVxF3ZPGIzJkr74FskWfqscYQGcLXyhlG5W1kqJgXusS8VrxPxqo=
X-Gm-Gg: AZFdTZc5N8f7B4zNrYDn1GcdUz2UJ+RPoXAp0D8udG/cw1nrZq6pS3vPTCCx6VqbU8o
	q8VS7+MrFDxPQNEs6qo9F3K8ArfNYzzxub5LaAJdhoAAqS57v2U4oCvs6PUhC4zA2ku2MyN0x+u
	Goxyop638l8f8AkZtnae+aukAgfer59R8d9HBasPfqWS0oRigy/gu904F2NNWyi3IMeW1AlobFx
	+6AphoxLCHb5eYlWtPWuseJ5I2tCuJ2O8UKHq8QDheMcj1b1NrsXz0PcWQsKMm9ZmtrMVT68uB4
	a7Q2IWMHnMI+Nh2KafnC2ODAf+Xym0YJKnEMWd1P1qmjA6AQQdHMIeeXIYjePOreY0QMOLTSmKh
	9xJa08As8lCbTnTE6VEb775T7r1WB85rcw2EJrW5qWbUCsy5G+BQkuyK7u3PQxssv9BXZ2z5RiT
	bRnxw20F8+QydeJWzUV/Pl+jwbzp4hmbtN3TViEyntuGf2Mj0SnOk855bA63ImJ8YzBddxtzzhS
	xXtKZ0IPhTi5s5zmpg4JZY9cpR2jCu+GyI/b8KxSflX9BljjkR2PVgI+9djVxdlC0oFa5+WG0wE
	rLakzbGBRZ9jQrEtT/hzCWv4BXrEHJyBmj+aZR7P/GpUq5fogAfI
X-Received: by 2002:a05:600c:a012:b0:4bb:a9f6:8bbe with SMTP id 5b1f17b1804b1-4bc11e2c181mr27192745e9.0.1796824756217;
        Wed, 09 Dec 2026 05:59:16 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c22:9fef:ea71:3360:4de9:2d77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11ceaa10sm36897445e9.6.2026.12.09.05.59.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:59:15 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v8 1/6] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Wed,  9 Dec 2026 14:58:42 +0100
Message-ID: <20261209135847.692804-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209135847.692804-1-rolandschober1968@gmail.com>
References: <20261209135847.692804-1-rolandschober1968@gmail.com>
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

