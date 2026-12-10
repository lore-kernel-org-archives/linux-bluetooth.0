Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937478;
	b=ggGSfXVzKCtpB7ggPJ7HUBSotmCavFq6dFl2+aRq5ieMgJAzvzH4jlzuSOhAiwiL2o2h
	 f9qWhUHRMnvpCNa9tvb1a5k66tF1QylNdN/iXV6A+xO+DCmB1A9pDKCf/Wm90iArC/D3L
	 E63xj0oM0ktMg00zMKT9tECWHizIoDsCxn/tmnm1VTPGIj5xswWLrkkVOj7YA7yrvMtCN
	 V2mG2GxA3pcCMzjr0MrUEft28EjNOIxGhUZ2Mx9uSMpE4dZJqAUTCp9k3j/ywu1SEDp9a
	 4YaXIfhuCOHiFTENHlW3jaZTVqEgBpPFd+98o8jGHnagOMvFmeAt6QsGKgqhMibmBJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
	b=q7B6udpoK1wN5xxi1GB4u6tXUOi8IIzeXUFFXLz1IPgGz6R0ihyhjqVf3/esLJ7R6mdW
	 jD2/Wo2BzqhhHphp9Qs7XF64isKPDLXNPFfKkpAVSyr5iO5BANuqxHS1tMkM+5sROq5/E
	 EZFhkwFrF9BrEHYOEBt1s6shabbWqbc3wiJS2L9bnHo+3zTDVxqRUZZOzanvPguWMoa9Y
	 kc5qOSgTAwoJOaP3m6OkS27yWsqcdPa3BvmVUWrTT5IDXbI48DMFSUTMG1cBfFTZvU6J8
	 bpYXRgIcXn7h95StTmi/+6HrlWqBb1mPlxZsAk5d0qicAIv7Sy965+etuFti4QmOs1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ROHaUZuo;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18845606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18845606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ROHaUZuo
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1a133f2fso48545e9.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937476; x=1797542276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=ROHaUZuobLU4MI0XMxmFxGbiLlVl0Kb/d6f7PsDK39xf2r8lAXgp39T93ZqhHlIEIS
         A4PBZfZLQMx2ESiTPFUtGpPpVrOfRIwsKMg8nt7CoBySo8tvjHsga40hg87xKsFm5uYY
         074gAJxBZbbta4w6Cm3UU/GR1UpPVbXNhDoUcnHKMK69vmecYr7Dm7yf1OKHxcJUxUDg
         4mYJixWcyw0IBVCYk9Kj4aVCGE2LFxvup4LdSP9nslU/mK3Wum6Y9ONvKtykx/Zk4aSP
         qGW003aglNL+ySWEXhTtBCmor4Y2gY+RDxR7eCjnVqX1LGdVRe8kRx3h7BF8FokSsLl2
         rkaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937476; x=1797542276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=iZPfiKU2nWVdY1scC0IEg9j2exMR/np/k6VKy4rfyjsPtUra9Tl4P6j24ne8bv/s+b
         72QjTCVDXMs6aMZMUXGMIIq+0ttp8/jQHHlZ85IOu7L3RIR2CxC99gDSxqtRfY28yFyn
         3XH+cnNK8hOScd3ntAErndbeEpKU27NKSpj+BJZnq2En9S9Y5fU1Mc6tVgvCRU6rnkZ7
         F2Lw0uUUIYjFwBh2zCpQMjc9LFFIQ2KOLSiENSEZHvTf16L5FunHrVDRQYIDiR089i0l
         UoO+mR4Lcex5QXzyg5lYIgOWZ6vtnjLs74twrsoVTk+euJlV2Aqq2TG3OpD9Km0ke0aO
         wVdw==
X-Gm-Message-State: APuU4Z8MrZE5FJ506htbMz0wSfEOFGXYBLKdsu3MnlAGUuQjxcgLAG5Z
	j0Hdvfk9zy59WG0ZZxCR56RZgG3UDrRX+wIGUkG4Yq5Dvpc3dUNU4+FZKYrR7ZbC
X-Gm-Gg: AZFdTZdS0chiOIb+ahcZPGbpnf0L6S3YgxbVebcwJHEU6eVBJvtxB+UF1gC+1Qc4ivq
	shnGSJvs1npTtW5RiZ1d6hmoGj78sJWMy2lYvxQrcQXPl2nJL46o7GUy5pXIbT0qKTo1v74gilN
	kWVeaUFmFC6+laSRby/anra4ol8MQ9k5TjeyOwHPomBAyQuaKoXf1E1AYtdwAEg/nB8Kop+zma3
	9kf5rKHIOjPy9pPOTsGvHRpJirPcwDYEeLDLoZ3434NJiZyQ+JsHWFFyspHwFvNbJe0BBVDBxGh
	0lS0xa4mvNtIwxtDM2O5Uo1ORggnlVw8tR+NhaE3LIh66PRgzmuBJHi+Ho6h07rEm+1TALAzixk
	qBWZ0YLkgQ8MiELeBeIFClRpFhEG15cLBQ6INyvuAexVbM8QUUWGzk4IiSdU6DFX2K1bPhMSwFp
	MVV7HJRGoZSKRFmb0brWtsy/C+RxPoAB2VmtOw6ORb41VS2sCaldMK01iOyY0JRVjwpNw83R7v0
	IqYpi1jMadSSlNYNzBoDJs/P8WQw6vazPCwgzxHNNJn58+D7ERUl3TlX5mlyTkfytelP3Bfpgqp
	hzMQJIcY6SRT3OADFJBAisYYvkQsArs4vJaFx56f1kM4wW/xmm/Egzz/139CNg7TgzltK/Y=
X-Received: by 2002:a05:600c:55d0:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bc27a0548bmr6449075e9.2.1796937476481;
        Thu, 10 Dec 2026 13:17:56 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3a6:8700:5cbd:d9e7:e8c3:398d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27f4a35fsm15826335e9.12.2026.12.10.13.17.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:17:56 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v18 1/5] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Thu, 10 Dec 2026 22:17:28 +0100
Message-ID: <20261210211733.1095214-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210211733.1095214-1-rolandschober1968@gmail.com>
References: <20261210211733.1095214-1-rolandschober1968@gmail.com>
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

