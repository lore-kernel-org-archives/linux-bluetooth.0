Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029630;
	b=h8GL91Dy7CVw5sjcMo45WRMgt0ec4wvlXoKj3V3ahX5XCMkyFt1rutQ/KPhVbGa9Qow3
	 Oc3sxoHunN8lIIt5pRa+0pBW60Krpcx4mMg4eSszaCTXcwXMGLDFdRGoZ0gZjUUDNKekJ
	 dZ5wrtlxiZoktWW7nFXcEa/b4iK9psYQjTxp7WjQNbRR6xibill/6e9zj17Qr+vneKBaQ
	 QaB5rG49yyNEw3q25f193iO0eHIxQgBaSuR5jEX2P8zEiaiXMymCJmC5xIqTgAdvp5x1n
	 370fQUnAoX2NTquRb4VnM0P7I07iXZeI3drvHh94Fl+eImoMKmOl4ZVC3in6LEDEPWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VKFHAlKki1J5oKGpCvKOWkhZeP1R0uhgPUA/ledI7gg=;
	b=PA/2rIWT3lyl3I7MHZmJUbk6l/4/QbIMA8QXgetsCL+rk1lc8Fd+GfTKbpI1Q4+ByI45
	 srr+qrz3I6dZ5/bO2Crd28AiZaH9Vto5zMylGg3FuLKCZg1/SWwVRJrtrPsgUzAXXuZB4
	 BLAzrVYwQGUrfPOFGyl25jVBLrIGwetQloUmeTlLk+B1m6AXbWjbaiA0rHoK7V7Gjl6d3
	 7SIF8mVGyua6BzJuCgalP5AQWLQZF09M70N3lbQSA8St+EeLzkOEBIcfR8PI1uC+HBW9f
	 DKweaPGyaXlNhS3kgZobYHeKO3HZAxBrqTZSKy8Ad6GnQtaXvJf008kdtjXaf1CQ9GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iIEIcqe8;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A9E606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 12:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A9E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iIEIcqe8
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ef43da58a2so203590f8f.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 04:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798029629; x=1798634429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VKFHAlKki1J5oKGpCvKOWkhZeP1R0uhgPUA/ledI7gg=;
        b=iIEIcqe8cxrT5XfyGoLF44HFGXkwATIcM0xRUOzFUEAQ0V1/QZClO4Q0/qRTpW5t8f
         ZyzIUEBghZHks1ObO94LB+1ZZ3WGSe1arWPhIOvDaGMkG6KmTRjW18tpq/IBxnn4AZL0
         t95a85bDCRtRd/Vx+/xqqBZcaobFXWo+5qMx2wcxbxCnVOV86DDJwYHO0LU2i+zIK4GJ
         XQp0uRT8izi3RZfroWulHNZzi/M8GSagrwpnIhVtFXNsO/PTaYjV/G/2VqBDME3qeoML
         EtNmXgM0QBlFdnj5ZwGCImaexGdvk1K+XM6W00s1LWP6f+AdLW4I2sbNQH8RNa2e0jnE
         CX0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029629; x=1798634429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VKFHAlKki1J5oKGpCvKOWkhZeP1R0uhgPUA/ledI7gg=;
        b=NdfT0i8oCXDDq5BwUy25V2q3e+Sf94ng8/eHinyXyUiLTAjS1fAD2sVRWYWmzIaqOL
         lwy59qeewDh32jEl0gMWHNQw/Cn74Cgje7Dsj3tS5owEkgUV2ufgM5GB1hOmCcbQ1PiV
         o1VHm4jHyPA/XiUCIIu5oSjFpigjFLR39CantDgvYmsOEt0Xbon/dq8oosOTsaZ7fKNw
         IYzClHriWW2IM5Poy/P+TL8f6AbHNyn14U/mXQKHzqDlkfUntBOEVyh2D1dmr1LV5fh6
         Z+NA9tBSwZvtU3/aoPK5ffXZSjPqng6qj6RSyJES19mHp1IhRfsnF9lIm5tbB4CaiPRm
         ukqg==
X-Gm-Message-State: AB4q+uFT8Pvq81l+aujwjcz7tKWAZ2/MZwJEqKOLmhdK49x10Gs8kkWW
	11Eev99BO033mBJ7XPMHm92ZR2032UN40wnkNWtXRtRn+yaKc8nj1DTj2GMGP8jT
X-Gm-Gg: AZFdTZfVr/w22zjJFDyxYtqEGXu9OswlW6TSAhK4W9ZTswWl55WYxhb09qh1I8CsZjC
	LMMvPBQadu6CRwX0npo4wPZXElRsTXTw9pneHRrYTYMeyAs4PVP1TEwMUCYGi5fp8XREg1n+iVQ
	aXr+ZOASWLPe2UTfRfdZx34BMgSR/6m1cF7Cybn+X3zCebU+07G7pDe9jUY5DgH9UN8pCDk8G07
	S7swKIp5K/VspfBYEjO4Kqwi6Uxirk3cFzxFy5m7vfK59CuT4SISY9zlPAGNmcblOaFBSskyzQR
	XQ2DYDKZ15upz/QE3tYkmVp77ikOiMQb45kztFLPwWRDyCJmmaLrPCEC2S+p3N9iWdXcJHjSs1U
	ZyAalb0bK58m133lxb/0WqEivc7pRSvUWS4hUwZvhD4j9K6tf40+yFP7+uLZxdpNoDqqSy/tOmg
	ZwZhQA4jLrCy/y661S46ZIa5AuvRx8fZJzTTAOBrjV1AWOVNL1SGezhCZ26MZIw4uKqu3cWZP9q
	CqkosL3XsmWQ1IMc6idx4+KCAJyaKKNMBkivdxk8Yf8jYIcla8nGiYuhMLDQ01x9ok00JC6l/az
	DUjg3Bw2BHkigNzeMwOqzAFSVr15IGcaTANoLESX+x4QGDLAb60oxFZvOo66KKZJS5KZefoCt6s
	=
X-Received: by 2002:a05:6000:260f:b0:4f1:344e:92a0 with SMTP id ffacd0b85a97d-4f1344e9417mr10288438f8f.5.1798029628848;
        Wed, 23 Dec 2026 04:40:28 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3bc:c900:ec0f:ed9a:49d5:69e7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea1423fsm5732930f8f.0.2026.12.23.04.40.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:40:28 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v2 2/6] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Wed, 23 Dec 2026 13:40:16 +0100
Message-ID: <20261223124020.355308-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223124020.355308-1-rolandschober1968@gmail.com>
References: <20261223124020.355308-1-rolandschober1968@gmail.com>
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

