Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975059;
	b=Cwy+QPBHlutdkx+wYOHNGwKWZp2v26Ujszz9zXEHQPZ/40ZTN8i6AwlRqjYSQJQpae/X
	 GuAWZ/rEWQy5OS23/CZ0fGUWawe6GIunaD4sKGqPYPAHDuD+fO/IjJAG/pbdEEU0ZZ6zw
	 CrK9y8gbUcDr+5Q6hCUt9wOJOcTyhpr8NvTkYZhQD/MtoSOAla9y+NxsUqUOZkAvqSMLo
	 30U0pPtoTszsbcxIB3opXYUY/yaRyIYbkvkIT4jDpRhiFLO2x6Z4i1PlArC+pnMmiTQ2Z
	 IT7TAUUgAQWS2BpsahQ4BVfWghVm1mM0tFSPg9eYSpcmBLQ5wGzJFumq6fKQ3t6d9PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
	b=TBqbzhlAiZ0lbDHMPxBhy+460wtsrCsucKR3VKROFvQCkZVLrvNG4ptsi8javMmSgIzJ
	 SzN5hvCR0vmNaTlX8N9xZIvxcWCm+Hu63cLuDaqwqFA3TsQ1MqyKa73ArZsapeIjrh8q6
	 ik/cl0ir+D+bUUshAtZaLV995vbklnpaDx03rcUcIoWKrddp7jOsWMgANgWt96Akagusa
	 Qjn7wZKGRE0hHfDLdKhhpVqC/gDdPb6xyMK73Xl5DAAwfQev+IV8H5Yfpt23AkvoGn4S7
	 ZoffiyQk7UfQKMLeZe/YkuV1YSWzS480zToF1UitxYDonsXH7BC7FTWcBHpIe10s7Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCYO78gO;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E044C606A33A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 07:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E044C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCYO78gO
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc1b81f073so195805e9.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 23:44:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796975055; x=1797579855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=JCYO78gOAyFC4GmWdtvG1M9oYy8RsLIrhTQ+9iIWDZYoJ0pK7y2yG/7BgjI3JgjUpA
         AFIcno4bmTFNwiD3QlhoE3NdMIkZ0SixsFEFF4NGfS9U7Hrm2OhTD4iiq8axOBaultn7
         18Lg/pVIx3uZR5dt9XpTis4W2QsoHdMxK6B6bVHR9035czCRR2EU02jlclgyzeSEWnsO
         Wi755JfIv4APtkDjbFlcmZQ37Oly4Mos6+LWoqmp9kuraFWCnDj5iJ1FrAIKlT/KE3gE
         WVqcSOZt+EeWTEkocPcKwiCPHfLiDuXHFCpS/V0+lPANbcCMqNe+76VOw4IEX9AekgPf
         7e0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975055; x=1797579855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=Qj99K9ZDQ4gQwH0lFcZYQZsbItlfg3hjlpiKjjBAWt7i2f5kBvXpRqOQr7QMubZ7dV
         BgyKg4FAaozV6u/SJFAh90OH5C9g4WDQPdPsbfq5by7/erWzI/qOCihuEVoralvLyAuU
         PTxLsKx+G65OaczQ+TY6F6zvWyuPXSBgBQAc0+7s0VcGnn3O8KZwn1f78t6aGOVLW7Di
         3eiu69F/SQDurD2wpuPZ61BInwCeDFlONLEJtektQnPGol7pfdScBT6lzwdgpu4laBhK
         zLNMSKVWAm3KkJT4dSDxs2bRzYk84dm0U6gAl6UTFN/wm/4SdSIEMcarOQVwqKfplIKC
         Po6g==
X-Gm-Message-State: APuU4Z+VKUHTRzHHqnNhTPzX/NAPT6SjiKk1kBoGFZnozbfnrwifpMon
	pu5VxZatFxYfVZICTSt+4EfUgtoIetuHz3RQdCzwruFwImbGwThp8sTOEtSloX4rheQ=
X-Gm-Gg: AZFdTZcbiJKY9I12R/WFZG4AegMURxR1IT4sVOc8beNS6JHACPc1aQwN9NiDtBl/oD2
	oKXbxgWjS+0f0+1pGN7SvZvXaytByJPTZ6cddGlTRwBwikeb9yzRpK93FNHnN3bYieO5aPWvEgP
	xLK8PinyGtlFROr/I2/5izcPfBiO5QoAJzh4BsfYaFJ+D5wdYSgiBBIFwU0QnP3tXrPzK0qyuE6
	76vq6X6I/si6jbpoAuVJEGCAHHeeSkRzNyqJQi8U5oDKLGx66L4v05WPE6y8SCrnYNWUVL/50sT
	+oAdSoQAArBBh1qhfT4lMNdyAJmRcA0ouwvI/PUJmbCPLdlsaNQE5wQG+81NrAXG5mEdna6Mw9O
	KAlzitHXLMfPphc/Sh24DvNF/ncg+2usnw6paPmYjWRp1kgYSbli05m2vuKNRnkCCf+M0uiXtpc
	WmJi62LeLiVII0MgcmaAV+9qdR2TN1/92pPBAWeG7yhLqEjNIU29aJ7MDXJf3pNmjXJYqmH4IEr
	+gcyvYc1hds6lcSh+a8s9rHes4O+GFLbYRbk0JaMVrWaTRYaoAaFI6TJebZQk1IRjOWsQ6WP51X
	+3SyDxkNSI7/gkdoKMHFY8Dqd9K8YCyRm2j90e1EZQ18yemHuWKD8rHA3gNNZVXnmy0xFMndzQ=
	=
X-Received: by 2002:a05:600c:424b:b0:4bb:7ad9:301f with SMTP id 5b1f17b1804b1-4bc2e5d1b2emr2974765e9.2.1796975055159;
        Thu, 10 Dec 2026 23:44:15 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c1d:59d1:bd72:ae32:b939:b1e4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a3f92aasm31588165e9.2.2026.12.10.23.44.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:44:14 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v19 1/5] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Fri, 11 Dec 2026 08:43:57 +0100
Message-ID: <20261211074401.50950-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211074401.50950-1-rolandschober1968@gmail.com>
References: <20261211074401.50950-1-rolandschober1968@gmail.com>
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

