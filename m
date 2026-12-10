Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882671;
	b=YIeeTteX6ckcSKvFrW2DWZyvYjuol5ePTbpZx/7E+HfeG60OyamwvhAzhbgP91jZ/L4k
	 IwpfVm6UG6FS5xmX86E5bpnqm6rw16FkD0RFdrXMCeYbBR5DpdHHw3iSbf9AAFqpSjK70
	 bv5BhQlS5M9CN6Xg20Ig2sWPPQuMW7UurE/tU6yY4NxLbqO36LW/Dqt6KW52IjwRbibQL
	 Fg4eTo2hL1JdxErHjqfaxOmLg578qHm5YHnX1tLm6hQoEouKXJITW54odrf0bZBPIdYYG
	 gCWmhJd61tk9qhrFJp+mfOlpohFDB29GVC5jhq98gQ0KK4qtr90rcIeuF8N9kYT5Kjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
	b=GKH40sWYO8O43mcuIdKdzky69nGIcUUBYwUt3LS4UaK6Scv3FcD1NfKeV0KFvs8AdsO1
	 Uxx5uTXIFgRnUKA5vUzQkGKicc2oIIrOmURfecgNc5Nm6a1B0U4GFys4hQuZupcVxccRu
	 VGaKwZyE0ANqHV+BzsDdHt/B0wjg8ScGA8JLdApXvB54V6D3WtQMBsSXEtXdpu/zX6Z4q
	 Y5rZo8ZjpMFsqGTnIEH+GqfFkaTfEGvzXOouHwkwNdw6X2CGs4zmi+nd4meSNpwPn8GQF
	 1BgH+PU2l5X9EeT3UBgUiwaxnKWtC54wJXyHXq7bpRubP4WEmlK4vGCBwD50wrUdJJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNsJyFRn;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1253606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 06:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1253606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNsJyFRn
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a8eed31158so139307f8f.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 22:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796882669; x=1797487469; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=mNsJyFRnvgKjxrJvHM74U6ECTuDTVopgsWp45BglcShCZQMVLw0MNNUQ7wicPt619O
         v33rDwB8VfuzxIrrEP5SnBsTEWUT4i10TmsT+SPVW6cgexSVy+Yc28R6x2GdldZKXSiA
         4RC0z0jemsd8ISKAjjR9W+lgKeAqTOpyTVQjuqHpBfSnqxYiPURKK+/Hvri3I3M+NVEG
         n45bCus19s/iS0rw8wxaSVLjldOfqjAMTIshbYqEaLFWCZSW9+JRj7nqaRqx9sEjyo8U
         z5CCyY23o8zy2RmWa/9rtsvgs+U4DGIg5n/dqyFV9J5gJjufRgmRmuSlpSD+iZDqifHB
         b7uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882669; x=1797487469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=D7wg4gUSRd0f4QZiGFsWW658BcW81A+uH7D9Jvkl41kZPt8eeR02YgRdV5utjPrr5B
         pitY5CugKFVgBD5Lny6moNMqO4DGWGeZn4qkdtrjG+pYrXZqgOGU7HZW8ukndDWdCbbj
         m89PIiswoiCk9AjpSm1s6NlsxDuBQ9Gz2Oe4l/opffiau30nLBgzk9MAfxt3zreqeu/2
         VdO5E/gZe1LB9i1dtJEKKhXMLIY7efek+tUFMNgOXPBWGpE4cXde4c4esCEjqOvtO275
         BLNqbSstL33RjLxhlLsWnpDYDYag5texnqsTetJYQVE26V7rM3gCT/L7fa0kL+S2Cxov
         1EAQ==
X-Gm-Message-State: AB4q+uGodTevvxTWz7ljKj2nzTYOd94jriJBV12igdJX1sP/5epLcUKy
	1ajHs73PuRq94XNRo6ZkPDUQDJLRCJhei0qaB2ZvEDa8fs6YsB504zecrmv/HR32jlk=
X-Gm-Gg: AZFdTZceIq70lnW2rikULxq76Dmbb/MI0KJyWQHBFviwBIX5REg9KiuU9jvDwNNI4gH
	uw/oL5BTEcOxFkT1k3p7q1/8hfBprRAAEnje8q86viFA/CeyrJySa33ySYQfQFV6BThMPKY/dPQ
	23zUyR+++NmztizKzRTdtWusXT6lOLewihwdVBp6bjezUwka+xV8go6OPOf7YP6hg/EQM9otgFq
	eR3rzhEUK6mXxvQUpkAsiBdUEfwR3tL+7mfLARyjYM218rBvNcaKg+D/yaerlXzm4QWte20SPvg
	zAgK+UC11sMthsjiF+1z5nQx87T6xvRyZE8fMT92wHGvm5M6rBHhcMmpbCT/Pvk5Lx0/XUYvixq
	ALoEysmAR6chZuOFQWgBHQCV7zI1qvecaA8tJukdKYJW60vmye22IEsnuU1Ah19cI/vHDkh/7UI
	UqO7uawSXlZvSMgB7D0NuvGAcElagSNBK7JaENdoHZ6Oozjk8NUf1pDu82Q/jVb6AvImvdaQwp0
	9evHgZ2QjBlH9U1T0sG5sptg5g5CzcKQPx0Pf5ANN1l1NZHVrW3VUSXqhyvzUaJHR2LD/x9cZZB
	ef3IFRBYzbSGs5oz6EOoAzP7a147hc8RHudAgmPyrk1oEY65
X-Received: by 2002:a05:6000:260a:b0:48e:eb:56a5 with SMTP id ffacd0b85a97d-4e0f813d134mr5678301f8f.4.1796882668850;
        Wed, 09 Dec 2026 22:04:28 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3a6:8700:5cbd:d9e7:e8c3:398d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm10490223f8f.28.2026.12.09.22.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:04:28 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v11 1/5] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Thu, 10 Dec 2026 07:03:58 +0100
Message-ID: <20261210060402.423651-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210060402.423651-1-rolandschober1968@gmail.com>
References: <20261210060402.423651-1-rolandschober1968@gmail.com>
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

