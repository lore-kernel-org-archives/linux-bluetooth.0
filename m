Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890351;
	b=Jy+hYt/35cz3N7qdO3Hx07v9KfRQ6eBiae1q/1vO+8wepFoi3e3FSHddvFE1XlD3YgHn
	 VPyJuwlZe77JRVeo1XN+2eOQnLycSmJkWhQA35xAHaLtFZk9hkxv6PC5/pFZ5pFDphtrY
	 /WHG2zBtmrwu9+YUlpicr4lUQBDp/YvXD0Inx5vK7sYDhpO+vvKWS1DZ6lO0NR6JyKvR0
	 Z4xGCHdfS9Z7oMbyY0bz4NdQ6uI4/k2YP8W5YYVvRUM0YfKk6ohsAY+iITg5UCTLk4JyA
	 kSEMiu33W9IYRW/q8oNMBqHVhldAXETEgtwfhEHLK/XIoX/H4zk/vzf/YnJkVgsVTZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
	b=Ix5/FKlz/tWvzvivccIXgWWZ86rvBdN1AlJpDdz2yp4152QXNplusDRGiTzMeapx4Ixj
	 GXMoqIHJGI81/kniDJnP8yTbEzGIc3CbRYNz9MFOlt4qbMxhoZJ8duOYY7GljSYrVsaVH
	 EsBmtkn+4gz19DPIfm/xfqmvHxGSJcRFY4WPrDrM1QVKnj/5wzJwVazUtIzA0wH/qG16s
	 xh7FQ6jtbeThE+I7Cf61qiEwb5mNqUlBa7qM0cbYdpE/tOEnt6ccUbGFZXwERifiMmq5O
	 kRKuqv/cdadQbH2ldp6IyuvcflyZ62S3Y6nRbO1E3uc2tujG3M7ps0QD46JeOOJAfaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yU4Y7/HL";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D23606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8D23606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yU4Y7/HL
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb5f0c5348so788505e9.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 00:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890349; x=1797495149; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=yU4Y7/HLJ6mhlIYLAeNbfnb3mrqdZjzUJvLGEYu7kkZd6PJvnsJnMF+ec2bud6NGf9
         MFVT9jnJUZw/c2LJ+fJGQ315ghDPJstEs9kcveLujrN13d+ODwiEFBzUGOEwwpt4V2/9
         TAr4IVTr4LeCd0ImBHfP9aofeaDu/u/BiQX1/JmMLPkk5C0tYbnlVT/Nt2cYomLdSagg
         yus4WGFxfbLCGXWaTcEC6uXPWsPqUQaMNSfH7IRVktXr8eBKKctNwg4AfveBZ/TO44ZM
         DIxt/Cz/ZXpQiJePWu6CDZfndwom6W72x1Ygaxm8kD+XTPpN2ZvwiNbWGfQDqJhxUq2b
         dPhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890349; x=1797495149;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=t1pGylfJ6c+UDwgSTTBo//muBuFawluV1vB/pGQL9wG04lTF/qpuSOClL3IQoJeH8P
         Xs48kHGIj52VngvdJj6wuyaVceO/JnJJzSOESlqeG4tf3cbJPTpbylHBB6IU8XTCrGwv
         0EF8I9cGkSg/6pwXECDyZwqZ7MNLWFHOzBXxuNzHOxjzj7CejipFAOTEufBbW7OL54hl
         Y0qAm3pgVT0t+vueHPM4YanTYyXK4KzZTP7yyKyFRkQQ1VxTzm0IR6VEZzvknOfZgqV3
         3u7sMH+yTdU7QkRRwMjMrq712btluB5r6j9u903FowfTt/8DQlwC+loLRMFCEvLq0TcP
         3wtw==
X-Gm-Message-State: APuU4Z/EQ4zcZ53z9wtEZqoMD0IZPX1BQfy8CoCwCG8ijS5vQJf6eH7/
	fluo1CdSw8ByZzbE4hO4Qy9xgKWX77i+5z3lPANdU4vRL6LgoDaKplyETu38vMT2fD6Qrg==
X-Gm-Gg: AZFdTZclXNaPJ27VAE4x1GS/ya3Ct7ry5Esllju8q6VNfxnNKM8+NhjE+qXSafy9OY8
	spYjBVoDNhP5OL1s2qYJv3wrlGhaRPAdexBjfUYZrOcqmDQrxi9nu23cNrkJNR0DrRWR+ykNbIW
	DMXI87GsB8tbWF7kVpzisWy5OvgYDEgEKk9PrzYehwoUv0sKlCK0n0DpM1oAuVU934nN6c4bm9U
	gt/pfP68SSH9qU5W8Q8Fu1tosNZ3FQCeq35DUZwgQVQs/cDQwn8AK9T5/oBrxQ9rG2SicRTkdzN
	IpIrz/4wfjTV+jneSrfIn4yExxPS5I/ArHKdcJ8Yl3IDxvh/DxMmvl9W9pRckJTbLOwOrYIozUD
	UdnwhXC6DTZSlMEqVOzupbF7KvIDHTxgmg5ZAJcBmd2gIDObtw/0FyaMUT+hArNNo4tvy79JhFX
	kSEINymFZlWdbJbrShzZ+TQ3BhOmBHk4mrwUAxVGFSrzr/vCt7XgEpSDfftzYcx7bdudifh1Hrl
	8CDoXVU4yErijP+mYh8Nw83WK99DKpjwOx3Agrm8xithfua3gI7S4vaeWtrm+3Rsriq7ao1g8Mm
	s6W/zJtyl3gbKdgZGbz/brjd+HKnQLaoCE0=
X-Received: by 2002:a05:600c:e557:20b0:4bb:bf7e:e264 with SMTP id 5b1f17b1804b1-4bc11ef00bfmr39712175e9.2.1796890349242;
        Thu, 10 Dec 2026 00:12:29 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aaf2cbasm30023215e9.4.2026.12.10.00.12.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:12:28 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v12 1/5] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Thu, 10 Dec 2026 09:12:11 +0100
Message-ID: <20261210081215.472994-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210081215.472994-1-rolandschober1968@gmail.com>
References: <20261210081215.472994-1-rolandschober1968@gmail.com>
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

