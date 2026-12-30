Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620878;
	b=FthObgfOaiBJAES5ysGUeUEdxjd8D6dCzZKwARvo/kxWRZ6up6k2ZlJX/UKvpzjcOyiy
	 aBGe25ioP2d+poqmXe9162PfeFMGs9fDcts7CkUBDxVUPqAn07hb8m3MT91y0jGyhNfY5
	 gMFCpwFxYkuHyRMNFTcAwNc8tsgLvyMSTJysGxMjRhh4tCBTtbaS9kV1SlRCD2gIwwNLZ
	 HXYWBs/rnNmIAh/RNRZacAY9VPdj+JJyYC1Qx1Xra7BVI4SiGeBXIQBmU6ijqKQ3TcdOu
	 ZwtoD3ImE3LPguKtTXLQLckguBBzT+Z3x6KtJSKzWG1ug8a/p3Dkezx2k/6R8Ch77Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VKFHAlKki1J5oKGpCvKOWkhZeP1R0uhgPUA/ledI7gg=;
	b=5bySq9B/ZjrxOuApfyrcETXkQE7AvWxDiyaQVdRTCniNXcbCFTI49BBy/vvhxE9TxWQw
	 k6gFcInaXiFfZU/QB++Pm4JwP4+0gFrJytYWQ5/XqdzzpOZ9zF+vRJJjUJp3S9QQlbGoI
	 SIZ8BEkP9JCjik8KkxwBWN+jP0YsuqTCLiKAO2ve/spmuJIqBSYs4vNOXQi//8e4/BxdV
	 n1kbhlnbuGbTI6ugVYYdNA0SGo+/3y45vHHQi2L6Zvk5o8DboRu85aW4J6o85wSSk7cPR
	 sY4UNIF2yHr8Jn6T0gv/dKq25qhQj9ode/UlM5MKPs3RePbJzElIovtyvA7xBWG3eWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cyvXOn3V;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03CA606A335
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 08:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D03CA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cyvXOn3V
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdd03bf9e9so4884865e9.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 00:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798620876; x=1799225676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VKFHAlKki1J5oKGpCvKOWkhZeP1R0uhgPUA/ledI7gg=;
        b=cyvXOn3V/Br3yFR0mq/OxqOWf7NkQuXRUm+VvCgc+eGWlMVLCQkieJViWTXx4y5MbW
         6yPKZsmyumwxFQV/O+RhWd4u3RUPhJa5poMGybe+0Y7hxs4UPWlqTGcuSl92KWmQzf77
         sswW8Ka+RABZiKIpZEvQ5BihoaEgrHVDa0WXN7DICtxnZhEY/3XYxvvhVRDdIyQuzuHK
         euj/3ixblTGNvGNG4DRYMwDRL0bEpfQwoYqlIA0+HllWLsLzPE9tDUu5q5264hwtnWfH
         +2xlXAFYjMWY2VQPZwDioKoXbowhzM1oz4Udl/UThDW9GYPltjRQOq01JcwLIzeDEKHu
         BNCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620876; x=1799225676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VKFHAlKki1J5oKGpCvKOWkhZeP1R0uhgPUA/ledI7gg=;
        b=w3XrB/dLu9C4gQ993Pf686tYBepyxu4CWoxU9mK0R4dyCODxJqEnyvotG5Qa1DCTIW
         +nUUGnlXyRPeaNTuc/USIzweVEE35tKWIy/4t3Di0N9UoZpIJgK4qzx5GL/BlWfXhJTp
         L2RZ5CBkS2synre1TpdeuZZpfuXSgkmwdbLMPapqgH3EtTW1OSiHmxoB4PYc4gDm6g9y
         KRwLvIv0x8ZnGkE/EhgnweaXkUYg/6uvs3WF1YbjVXKukW/IZC8Rn07eLl2UnnFeDEGm
         SE6bevw9seeTWPkgn0DL7l2x3PnEvWYYrtenJp/HfID5t77xXld3vS1/LwAnYfyxOw3D
         PvQA==
X-Gm-Message-State: AB4q+uFi73zy/a3AsEX4h9FH/QVqN7NG3MeS5nTheQrxThdo4c8rG7At
	Ed/SfDqOTvzEPcqRPx1gv0joFoxUehBK9QML9WhEqS0ftYEPyKm1qE0G7CKwgA==
X-Gm-Gg: AZFdTZemaWqbTH0aCISgRhNDknjeaamLIZBhEvQY7DYWIfaxpj1BotpTiF7OsnIzjou
	FLMNzRcFStMz0H7iVjK6pzDyefmjnbzZuOTO42WhQRR0UTfhM+xsChXiPWmc4AflaopBFYatEvU
	wSWYhFHYXDassp7X5TJ1E5PLyr3tiniLB3ZIX9VhKJSUtSdInOOsN4YLABnWLHxMj2QwAdY2WwC
	2JxCAtYiN92Hmo5KG28HuHnsZ0Zz7ydurv8WQRM1kAUZAwOms6JrD3DDy3XmmijHnu88aTHbv9P
	Cz3C7PILxLlffYbd1Q8y9KBKH5ytnSzUYlNuNI+PbHw+ITXWqjscjJR28yEHPvczUN6ayocn8bL
	4Pq6TfpHS1mKRctZhewNmXtnov4dI1repFWg9MyIuuu0mFFmQt8pgWGYWLSt3K2W3+MKXQ1TX51
	e9qQkmwePI56Ckm5v2zOwBopBZ0r/VIyOOw203iRvPtPmLWeaZXkQKWqd6L02e85D1RjDbqYKhi
	b+MgvPBTwhLFC+dvdH+rKsHYpWtRhR1rPr5lx8QnUK0yd0kU+be+kYhrLdhyDRMzFIt7oKcsvrx
	sefhpMhk5RMlCaOXU4d24sxIAVKz8MWE5GhrKLMrJ33whUdf0OeG6Ead+BX8aMr7JTOMBFQK5t1
	6
X-Received: by 2002:a05:6000:4905:b0:4f1:502c:cf52 with SMTP id ffacd0b85a97d-4f1502cd029mr28252777f8f.5.1798620876026;
        Wed, 30 Dec 2026 00:54:36 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3bc:7f00:2919:6681:3446:5e6e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm52831309f8f.13.2026.12.30.00.54.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:54:35 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v9 1/6] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Wed, 30 Dec 2026 09:54:17 +0100
Message-ID: <20261230085422.1462650-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230085422.1462650-1-rolandschober1968@gmail.com>
References: <20261230085422.1462650-1-rolandschober1968@gmail.com>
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
index a189f264ddfe..762c9d052cba 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -679,6 +679,7 @@ enum {
 #define HCI_LE_ISO_BROADCASTER		0x40
 #define HCI_LE_ISO_SYNC_RECEIVER	0x80
 #define HCI_LE_LL_EXT_FEATURE		0x80
+#define HCI_LE_PAWR_ADVERTISER		0x08	/* byte 5 */
 #define HCI_LE_CS			0x40
 #define HCI_LE_CS_HOST			0x80
 #define HCI_LE_SCI			0x01	/* byte 9 - Shorter Connection Intervals */
@@ -2314,6 +2315,37 @@ struct hci_cp_le_set_host_feature {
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
@@ -3400,6 +3432,32 @@ struct hci_evt_le_big_info_adv_report {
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
index c3acafaaeb7f..00f310265bcf 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -2163,6 +2163,9 @@ void hci_conn_del_sysfs(struct hci_conn *conn);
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

