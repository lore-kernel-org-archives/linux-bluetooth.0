Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816489;
	b=QgXbBhFvxXSQA05n0KMMe7cUdaH8WLc6SGgbzM8SQdwR9HhJFJHCsrrK7zWLVIUlmknh
	 Vwls1JHOOkeCu0yKfBJkKg0WRfl7ByEFH7X5xkWM4RE0aCZR7IkUIb4Xi9WPTE2wfehKj
	 /LlJiURgl9HdOvsQRsqsdWdGVokJxo7M3nXrNHAYTueMHhvKGA/MYLuMIzRvhn3OhiC+h
	 FrkQ0uLwMswVCkT6IDrwNX18TUbU8dqpOvRJqa8/vji++GJpiDDdbVEJAHnnRhfiZ6XiT
	 9jqi9l0BJZVd8rsZi3HeI+asguVEVavV7oFkKDBmn3eHxnb59h5WWVJxjCvOeart2EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
	b=NpIy1bL9gEYxaXX1q38pZrZSP/wXeKJ+TLHdyhPTmQbPu/LhegvMPyn+VBUT3ZR4X6/6
	 FNnm0jRdb9Rz7k5M7yhj7U6mUoiFZvfIog8p8QiAxo9lyXEONMmsXQdp3yWTeZyd+vaOI
	 wF9DUDuROjE5E1fwp/JZZ7dnk2GvAp0K2Bnr/YOxZzzxgRvpOWej8zt8nrsrf/h/IunlF
	 nm4S8SedUSliwts3wVpzizXio5a97/dq2bGNUJOaVOfk0sjjbCQY8dMyPPAZqsf8hBXr8
	 Z7oBVD4mVjQ62REN93Em9aKpKQwC4TEFfVopqcJKPBFk3OaBCIjvScxpoYP4nvMwAJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Adk9Uz/U";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96468606A336
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 11:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96468606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Adk9Uz/U
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6756bb1cso893285e9.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 03:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816487; x=1797421287; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=Adk9Uz/Usn8w3UYg2Gv4d/yB6QFSc5qVg7rf+Fq4wHYarePu6gO/0jkKSYbl/OdF4T
         2U/9L5KWDMB+7jnEaoMCJB+DsVGsB1Oz/wPuTa4NacT/v6Fqph2lmDLh5AANQiIlxRnE
         gMz7PTzWJiGa1O6v7FcGTW11iTdhkOuX2vjxJoTjd/F5V6pfXQNpxMjwPpzGheZ1G0eH
         hNljh6JRH3htpIG3t4oqDQptl8Nem4oQP2DpSwFu8Ue13bSf7Ru8b8k+wMeBVi2neOw4
         ig5MtL5OBP2lPqpi3b7duH5Yjz9K0g/sSIEiytkDHQBLyKfzy7xwydrZzQ59cnPCSYz/
         JADA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816487; x=1797421287;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=s/xYyN/oXw9/3qFlCENPRXZS73/RutFvt+dJVDTyUyEpIa31Wm0nLk7tqDgl1eIEQa
         Du2QhUKY+O7pkGdsMkSbb68fIoS+O7Nr55l66AIYAof1lsLxpOcVc9d/O061vRwy7DYn
         CuBm5Lavc3G4ubiJm4GuUs4iSAEiCDi6Og5tseBYKaERoXSvqEoJY/+RmC5Dwny0xzpQ
         4CzECTXWbko1mevs3yBDHWDpX3GuC+RxUYJykhafHtvfS//bNXKnj1ZElU7SD9i5SFxu
         Y6NGCr5I/ZJs2NQdpj0t7l/Aa/PPEfqflN/zuTae9wrIoSDnoB1NnOl5m0N4eViOPDaM
         RdVw==
X-Gm-Message-State: APuU4Z8RyYRNhAC+v2kDVJF13mxEIuN8t+nerpkMdnlp+3Q85xxarc6R
	mugAux8KMRpgZW6K4+ss9g+zbaT5LhfhR/gqjhvCUg2RcHKGiicTZwgYG+r60zn6
X-Gm-Gg: AZFdTZdUuz5TSqAPdFIW0t3gBIyMeDyyIXqXMUtdq2g5QDpZbdPIA4I+2sHYXmLUBl8
	uVjnVG5J91o/P2/AakbWCtZF/UVKOubcK/syehcBi2kTEub6qHQ7ZCixlTZwo9PCJ4quiEj61Yb
	doW7VhVvLJXC9Ie7xh9hbZK3UkTa+TOUuUbxbYA9P3opgL/t/NbZOzzRgb48IKYVcu8Ji+3mtCV
	y4lTzZ1LQQWQpn8wyP/Ty8G7pWGiuuljlmANkyLfmhmcvwylx2Wi4zX/biQbGkEr6fPdEAaJ/Bh
	dqBSnL0F8lRA8Px6MosFTd5J1BfTwg1LhYQhPO8vF6o885FRTkEidr89xP1bksMTRH4N5/b3EeJ
	IoqjC1dFZSGtxBZFsF4veZZdQA6wFqXeL8wVrX65Q7/Sedp3ez36djYRZErl6qatja6xsfXmw4d
	ELGDZEv5bsgaCOMRR8QU6X9g3mAwjzcwZGnOt7UpJeVb1nqdzuAQZXFaZA1zOmDJkPRfXhyK6KC
	jHHzurXqADVAbxRpKELoUh+B1LwR5SXk7nFNyjg7Z369giN/vmN9n/GxiW8tBV92r2yatT6KoS7
	1tM268mPC/g0M6prPSuHaaewqZ0CHtahk350SNz0FRy1A1yUqe39sw==
X-Received: by 2002:a05:600c:a012:b0:4bb:a9f6:8bbe with SMTP id 5b1f17b1804b1-4bc11e2c181mr19730895e9.0.1796816486871;
        Wed, 09 Dec 2026 03:41:26 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c21:9035:1c71:6374:8d37:f532])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0edc1e66sm25383605e9.1.2026.12.09.03.41.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:41:26 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v6 1/6] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Wed,  9 Dec 2026 12:41:14 +0100
Message-ID: <20261209114119.418767-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209114119.418767-1-rolandschober1968@gmail.com>
References: <20261209114119.418767-1-rolandschober1968@gmail.com>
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

