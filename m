Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807007;
	b=qcYOiXD4EA/96ZtLeso/l5BjX7B5368aAfMPqHoGMPk+CLxI+dyma5BmbJKAzr9eCAUv
	 2h7imeNMkXKhc3tguX9FL4FczxUX6v3pkU0ALFT5XxAinO86GtPuE2RBxKClX7JFiZoJp
	 jPNYUhycCjJDY7VsUTvuJIn3Nke4Rooybp03wlnhy+Dbi/m4QH/SsmJ7GljKS/im71Kp3
	 4fKrBd1DRfHLOFIkH4QSGMSC/v3II4KfO5Jm57PUC6i7+VzoYj4t6/DsDfiszo5EijWJ7
	 xbGW2e5O96WExJ1DcMse+l5THGgj1qAQg2rkWd85jEhrQjSm94AxXK1L/Jli1tCyNTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
	b=PlU/J8SqFnEMmNeeUq/JOzqPJo3jsi/+YbGhycJ0QWorqj7nfklXr+ViWCvDOABSbIau
	 BRjMkHkH1H73vUyflCnxp+Pp9uEAxwK8rdzk4E7FzRzmpoFrj2SUohyR6tb69KI/hdC+X
	 uLcuOJzgGosUGrUrXTzJwGd3EZ0RkwiyzYZe6GlmSe22hjiD9ROSDsqQeUcFj8HwlkbT6
	 5p2NRsx5oxIbp/i4J8tXJnWWYttuRAkdfiqv5z/3I1mF4Fy9QuQwLaOUGA7m+IsRydeWG
	 E2kxD3KeWcdCRgYW8b7KkplmXxyRfT0OhfGtruaV1Cg0M3w6ysDg+ZHrxRMO21zKpvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p39DLnC4;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D23F606A33A
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 09:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D23F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p39DLnC4
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a3ac4ac65bso76448f8f.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 01:03:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807006; x=1797411806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=p39DLnC4ZphIQB7fTz64gpTYeiu65CgnZSRHvOc0XnkECZqXB5MfI1b6T03/TMAN0r
         A55lsASvPdXiigDRbgZgbYwSSWr8ZUpm2c/giG5CCvPrTUlcxSFhUIwWeaDeqO6gQd6e
         /xZ9dL68Z3qgqUO+iaWbRwEBqoXpVTJSXsckz9BT6UndncpxQbH91mmhzUHbOkLbopGs
         28XyL3xMwHZyRh4//Rw4JKOSsQOYwYg+KYknq3BbwkHlHvdLwM2iaksEn1HR25EOFAPm
         5tAP2AsKhR0x8d5ZRpT6rgPkwgPxnNgVE1AFGoTtR/Mf6VbMvUzpmY8+1rjAO1bXYUni
         8VTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807006; x=1797411806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=MbxKDiq1SSx7ZtO13iFUjNtygUmZcO1sfd0BhVlYmYdXQlMP7tyA4nBs+R0xU9vDon
         i+Z0AUVX9lhhH5MqEK+1F9ObBzVC0dUpwVQJ2PekxvDR0twIXCabV1v87xPrmwFZkerX
         qWJKRxWkj6x9v6wIXHkoe1FiuY3mErHUk/XCZ/99nnf8fUNtHhW/0/wgPmsQgNLKYTEo
         rD1iMMq09SW3v5+lbxvJllo+9KcuisAEPGdiRwvTc1XVqJuMCArkPb7LvHy7dGfZCscW
         vJeJz0p38CTpcPszDUrdioGSbDKqfynK3sCurIAO/sPk6Ap+8WM9kkxe4v99GXOcxYdr
         1FTQ==
X-Gm-Message-State: APuU4Z9JNIoiyT0U82LIwK/evwj68TWRqxCct0v1eetrD2c7J8n7jLCm
	CG3WsN/yhIaf9yJTQVmSwGsPVmRCXrqcvoJKSUQlMMT/BWl86CEdlxaxe/Vz3HFWS9w=
X-Gm-Gg: AZFdTZeMUFPnELBxhgMgr15FwdjKZo/EMFFxrIwfq9qhgvOJK/MCKnqvHLHS2LvcPSl
	cciQLdE/PeeqgzO3SEbWLTQpK+UYpvE7QvQz/J+6IEbSpLYW0+1jzZG+2cnEZ4e4AKrZWui6hT5
	vIkOA6jILxgzEtpSenM13tC7cQpzUcHS09hJp60Q0r2Lz1HiaRi42GDgsK6Tfp4ga8gWAP/n2sn
	N7gnEuAcwZDVDxoD5CGz9j4umSltUjxu5TUMxJBp6PPgk5JVujYk8WOGWPeOB9g196Jw3hhrHv0
	wv0Ul5xTPAM1m+3pbcRst267+DYBzoGwjpF+xEh/VlVOAz1dutiOrMrakxtluggA/YSeA4hy3KL
	yGc4coNxILrSkGqD9ngwYoNVBMhk9RlsxqpTdYwO2tB7Qbmf3YFKvBNdDWDJJQABXSt79m1b3Km
	3xwgbuNVKUh27nCa0o+gPPxqovxRM4+daxBrr/Vq5Wp1IrrwYt+n/NwUQW6XuEw0suQHV7WWpSN
	ng61J36P3q5RXfEf/943p5X+eA7tctABu2AW/RDJ3jEWqze+zQ/VBwgU7fdlDWPOvd7O/amJam+
	X8VnvhxQ1W/6gio0FhYL+EhehIKqfQ/UKn6U
X-Received: by 2002:a05:600d:4443:10b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bc0ee4b33dmr21720165e9.0.1796807005676;
        Wed, 09 Dec 2026 01:03:25 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11dacf82sm17823305e9.12.2026.12.09.01.03.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:03:25 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v5 1/6] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Wed,  9 Dec 2026 10:03:05 +0100
Message-ID: <20261209090310.174832-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209090310.174832-1-rolandschober1968@gmail.com>
References: <20261209090310.174832-1-rolandschober1968@gmail.com>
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

