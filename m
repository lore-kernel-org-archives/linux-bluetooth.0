Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652628;
	b=Zozu6Ae4IMpJFHKDUEUdd7rk7l1kNMHikxiSweBlBC9uJhkLRVfOEjH2jBHQXSMK5NGD
	 ioRFN0GnhUKtNgqTNrb5cIMgCmwtOdlmisvNdBE8RTRfhK3IgeeKtV5pohcRDYHO0jw0L
	 aGpl5m51CcxHr/s85mYx9+wfkLs7CkX6KbtogWyq6Riy6cXxoi3btOsIFZ+oFA1onhsOH
	 yEIfPP9Di5zNIi5aN9eMHHp8aV0TUwP0tHByHwdVTvQPZK9hx/hdDnrj86c9MYYH664N0
	 /WgefiF/mBokpYIg95QmCoEE+dpvLKV0YAUN5sDOffTHJQM4raoRu4okES26vbVwYbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vui48mm/bK7KVd/EHVuCSElOfs6rv0FlwXFNjY3RNqI=;
	b=MCgtKqLyPgEntJJJneeM8U1+gxNtXGNoLz/5+Xf4Q6FfuYmMufwGQXz+9UjPhllqF+4j
	 reOVct0isAPA4ObFJjTQm7Wj4J6xa2ZnM577hYdTj6NJj+0ZPASzcjT7RZ3sPTGxNmudH
	 /EMXOb/6gN0jzQrrSxXJIj+lRjcwgRxo9p3xJkTOT6hmHRFkTUA88DX2aqRCGsHDYmyQT
	 GazxGO0RmixqmTL0ZDX99BxBQN8/kKliND+xPtY/jnAZFEUDN+4Tv36zQ65Kpk0/kItCK
	 L6HTOhfIx8O0oJrJ0aS2pCDiBJIewcEhvuCdsnFyS2Jw9hS+0t5htKrt3av/pI3mF7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AltjgbEG;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111E0606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 14:10:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 111E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AltjgbEG
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a440c9e13aso547905f8f.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 06:10:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652626; x=1797257426; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vui48mm/bK7KVd/EHVuCSElOfs6rv0FlwXFNjY3RNqI=;
        b=AltjgbEGkp4yGJY8dlYxJQJnGGxomMqFZiUdwoov5KreqNFuGlWPmE7XBiqKV/m5Xf
         VeQV0TBV5rExSjvLpsFcVZO14yRD8tWtUyz9W1p5nOWSRCN8yTAf8e07xThyqaJOUNfN
         3QEoe6K9xNROnnLbRegKhjz0YTa2WEroT0AUuQ0OmG46nvuPN28ug3bT2jQVYDctOfRu
         ePy+/fUJuCLGFOzznEvuc0dGzX0NMXg4bmsUYvB/eFOx75GkC2cIICCFeEGMhIRFgsk+
         m0emHhRW/dLuqaDN4wR2nYo3MmYgzUCkpBrhqsdMRlpSKNQJOmSNW4AzqrfsPyUAQaLa
         EIYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652626; x=1797257426;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vui48mm/bK7KVd/EHVuCSElOfs6rv0FlwXFNjY3RNqI=;
        b=JcwlHQoQUVC+tfSyfkMm2Pqt0wegdG+pieQxRT6xkrfNFvYctRBp/nmRQFcgEBHgTo
         bOXkgnrIrn/NcwG1ZyCUjBOh7ybI+eL1AgF5gSZT4ZMSEDP+Lqy0/GzwougpuzShuKCv
         Mw+zPkwhmMXs4pc3oTqIsCmVnNxHLsxd3jC+uFgNr6WpTQ12vTT6y7oK1OYHlNZagisI
         ovmQHwhmApQVV4RwcseKcJE2U165/T4weNPtbpVj3nOOsbFgfU/ba4objwQEx5b7GUC2
         59Aydsj4ArfbKBM97bdpr4+H4mCx9yf9JXieLMBlWWR/f9UayUutueUNPcqUglM3dbID
         RPPw==
X-Gm-Message-State: AB4q+uEebuPhhBf0tPQ0ddPYR2+J2Wegx531Cbk8A0fDVDTFoWpOuooJ
	LDkWfimFlPyB1Ishe33mSYdBN7jo3eVy9iLCnk4Xk0D6s3VjBLpfFjA1csF1dbxK
X-Gm-Gg: AZFdTZfgvwuOvZq5NorqEdBp5/oaFy04ktqEGUgmA93QJHMQ2QI/lGQEmxqfWmxzifQ
	D2icfUXm+I/3jEJFz5x7oIgxmiMBH5fVtBMSE1eN3qNVyLwOqN59SlflYf+wzhvBm7TOe8PLrVV
	HkQ/4QfC2WGs/Y29spFbX4/YMnVfCLDL9RawLf/c7spctrW/r/bsge/BVmzjXrHC2myWIJ93jrl
	5Rj1xciYHdu7HTNEB94zCLV3cLjK/GZg1KI+DC3gK+7HdJVBEPQ/b56R3fQbaUAUlIg9/evulyp
	UEVCiSklLmz0FtpNDEmY/Aa+P1TTRu7mgdT/zU2fv0w0ucepLTX6rK73ZznApKuydwwoQxNy6fj
	UiIyEpirZIAGC2jD2HJHQjLIy/f/RBCtWdp3VTloUDks0J83Bp5v3YQMo9tTLGxU6u5lXNpEjU2
	TjgJDAY6ZdWsTNqFz4IS8rMyDLTSxgv5RiaKwLVN4AadTNwRmNBuaRGWc80Hnb+SNNLJABvLf1y
	DaG/QCS8GcB4snHlzq6MXkluEYAyRl1N9lJgJ7lMHL6bYIUjqAvVKDv0DiMTnka5tWkJghjuJKM
	4Eof/AntotKy6eqdGBXeFfeiN+/oomGh2fE1WzvklRHyTfBYWi+41OYaiafqoTpQg6/lMrs=
X-Received: by 2002:a5d:5f89:0:b0:48e:5d5e:c27b with SMTP id ffacd0b85a97d-4d43007bb4emr15499888f8f.6.1796652626323;
        Mon, 07 Dec 2026 06:10:26 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3a9:da00:24e5:3777:bcfb:6457])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435dbccsm25668072f8f.47.2026.12.07.06.10.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:10:26 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v3 1/6] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Mon,  7 Dec 2026 15:10:05 +0100
Message-ID: <20261207141011.388219-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207141011.388219-1-rolandschober1968@gmail.com>
References: <20261207141011.388219-1-rolandschober1968@gmail.com>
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
index ecc89025e5a6..457feaa7826f 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -2141,6 +2141,12 @@ void hci_conn_del_sysfs(struct hci_conn *conn);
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

