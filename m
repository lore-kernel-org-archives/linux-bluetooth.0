Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460619;
	b=gdrMISJoCgvC1J7gc/Lp5BITi7djdTTvAYpoSjh3xJyPKxClGN9UTxdVWcFMF6Z3OOQ8
	 uxvGvtMQ09I9kgPljVgnLU3+uwH6VCy5ueRwsG/BdSc4NGpk9iJnQhqeq+b8wEBBuquMO
	 jrUI1f1Xfs2a/1OUSJa2wwvUYJVpXtZYww9PQiPzYNmMcm/K8EZS+N2yaEgKOnr28ZvLh
	 nDc7F7ttErujRg6YmFTjRnBiZu1Y3bawUg+F3VY1MTpYn+mI6kfuCq/wR5RvtctBc6rF2
	 /79DQ4sXXr8wtIUj4kFWP1RxhpKM++VEs6E1IdhmNCfiO7i01uPl/LWrvCkkMVUncJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VKFHAlKki1J5oKGpCvKOWkhZeP1R0uhgPUA/ledI7gg=;
	b=tIrNPKeUe7w6SPCvzqvqZiRlIL4tQzyq8AAh5IfJI2g6C/0S3Kc8jTPNnEIlqm6g5OPn
	 OIomIUo/Q5CIZBqTqS5xNw9Y7kCw8kKfkOR+xbxTwbXKUv/nO8zqgrea0KH0jDyuwpbcG
	 /Ay+s+Ey5CbsJBHdwq3H/tH6CuUo99uxQF6td4E65pHkdJnxF6QvDszoV8igSmWMv2ZxR
	 aCGCauNDTDx6ZFARRPiNnuudfWXlqJqSEzdRos1ErmlPgXS3MckAM/1aN42lhe/HoAqxF
	 NXT88/cWuqDuLN555EGLa3CGohNlFa6jIJoOOMIAPjSSiRlHCA2Yho4eF1k7r7N3M7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPWZUkKj;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4AF606A682
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 12:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F4AF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPWZUkKj
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f1378581f6so449581f8f.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 04:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798460617; x=1799065417; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VKFHAlKki1J5oKGpCvKOWkhZeP1R0uhgPUA/ledI7gg=;
        b=zPWZUkKjhTGkbjtiRCb+e177cHrbUhPPb4DvSNG46t0GF65Fp6TEsZ6UhU0y3eEnIg
         myj5gsFlz8nwxlW51888HfsyyM8Hu9te6T3KQtug47iRzwhoWtH4CWP1hmr58P/X8uwB
         TAliVsEe9ptJecQZeUm6Y/YtzT+MN1q5fvTBcUfN68i2cxyHwnYaQoXzsZBKlq1oR0ZF
         8ZbArrcPoo1QDdgXz2E+lQ0+a7cseQR/NL1XJ8gLRJgg0w2fRGOkPnl2j4gk9Pot5BuG
         ZSNQQSy92t5qHyRTQgZyyllTXtDSikAwFflRTjeP471gMShfm+tAAdXsgI5HnGglSYzJ
         qdnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460617; x=1799065417;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VKFHAlKki1J5oKGpCvKOWkhZeP1R0uhgPUA/ledI7gg=;
        b=MKWVoX8Hhyag1D723t/QzZ4mv3YkQkzQ0qY1Vwql2zyiCVen9rKwUij8utWf/kwiZ3
         ojJO9UL2AyiUu/jz6ELyFUMpvVgnCQQzi00Q9P8OFGtvgcsTfYJVduhxdtri2TG7AcL3
         V8JUoxsbrIZ18Nl0xi3UEAMhubmezDyhvr597djwHyuVAsitzWvm6yHHkZeRW8eiwaqN
         ub5IySt+TM3YUX3F1g9OPR9BPDV6KgQtaz35l2aNkqVuWXAB5V/H/Y8xtliZTy7qEsYR
         hmUBpiXFL/BB0niW/xKMwFnXOaBrg7tlF8+dmFEeaiaXQRk/pHyexaBGgQSE79pDmiko
         P8qA==
X-Gm-Message-State: AB4q+uH9r/dBcfIgYgoLQOvYq8jOnODR3v2P0si0FUPe4vpIGet0sGx4
	+dDyA23Rnc2o0w3uA7+ipHNQH+dr/gFIT727SXdeo5whrq9Vvtob7r8P4fVbxg==
X-Gm-Gg: AZFdTZdS9FrY32JU4hJ+GenUIAmQlz7FbNEHqdQ5ElIJrTS4hmUfaDDEM/07CYAPzgI
	YGiYTo4GKOKTvSPIaRJ/Qvm65+4S+E0iPiWuNj7SutZrtnofwdN2jCohm84yzl9r/dhyznE2SMR
	V4TWIZ+rpjRyNLvl6ghqHXBDXOq43DE1BXsCi/QqGU/DR2AdAu4EoHETfXQQw11dqoFhjJ94C9+
	bLlMDhuZFJOJlUI8Sdh+bgVOdYpN6DuRCfJIRbGukKdcNmJK3mQqRU4c5fjynETB2ED5hPIdekY
	zh7vU68RN1o0b3l806EIuAzp7JbJhl+rrNXJJjPXz8XpBTO1ZJBh5wCRjAsfzxebQv46mUk0xhd
	yxGUwAAsMXGdrkjsb9dp1bJrgNgV1QNnPU8e49q5xU5/wpFnpvawnSIwAotOmiVU4fplxT/36X3
	tqT8LMqXyKSb+lVELox+j122d2nT72/AFLebDTHFXoz/eIq/MxjWMgy31eGhke63BhGDebINjO7
	MuNWPoWDzeyYAE89hYv0AyLcYV42lIgWk3t2B4PG6DZUpJpLe1eouWDErOuaSL6C1a9tdtUBO2+
	KIlzQAYSVntfHUkNwsYgIztE34YNogM47pkleaKzBNS9A7v/y2kiSKJ6IcjAdf00xlU2/59B6g=
	=
X-Received: by 2002:a05:6000:2506:b0:4f0:5c4f:31ba with SMTP id ffacd0b85a97d-4f05c4f3380mr32895713f8f.1.1798460617494;
        Mon, 28 Dec 2026 04:23:37 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b399:800:cc48:2076:d2df:7277])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm32612754f8f.43.2026.12.28.04.23.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:23:37 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v5 1/6] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Mon, 28 Dec 2026 13:23:17 +0100
Message-ID: <20261228122322.541639-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261228122322.541639-1-rolandschober1968@gmail.com>
References: <20261228122322.541639-1-rolandschober1968@gmail.com>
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

