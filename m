Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820972;
	b=by9nqDx2j848yvjIIUut2iERgd5umcQdSIZhtHOik0u956SYlVbSfR27wY4bvJHDl1GI
	 rXKSyrgx7Isj6GF4A3jo1K2xq9uUL5NJ3wgHxjW9KVCQgU0HXHp3y1Bu2SVKlQ+swD/Ei
	 p/cXGVyFLJFJfuAxIvdPK2AMtbgxgPwxAJOoUsI9PBVZuRdm8sYluEpRvbkIakdwJDk/B
	 YUCbstlcXiXcqFQEzYGOuvMxAviKGralznEDqEicuG1b11Z7jAIVMOvK7O7lIyUDniQ17
	 fpPptaO+7+N459LqaMHhu3xjiDHFShky7U7IbGJ0JgjQ4XKZbuQD7ZRBw0av/L2xgQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
	b=yHMNYLN9nrOCU7rfA1SvstVFP1hXH0ND8TXPv1gqIFah5I4rj8Jd1LaDFYBobBKbcGvg
	 YBKNlXXnX/jhFkEfjPtR1p7Se+ZRUQ5sv/yzbgkG7af9E3BoEDy0/E5ySRUAvPgRXj/Ka
	 np/lM1W7YJjLtiarDumY5wmGp7zKNTHUYN8BwjR/sk4AggMauz6j8GNJ9YpK4f/CkcR5Q
	 4PbIZp5wciIuJ4/zylwEuxNPjNuOo5YdTZcRdPV2lpQQ9J9BPDiTyOha25gIiTXcAERqr
	 ylN1Ly2ytMiAW/LUSw1yW6qyYswzTxyNKMsCTaG9OmESrmdbv1zyIOe+V982nKF8Fiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s99oOxDC;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3637606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 12:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3637606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s99oOxDC
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490b7266f7bso111603f8f.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 04:56:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820970; x=1797425770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=s99oOxDCowA5twdig0qIhMpmjhr6ldi/C0+8KEnR3Ep1hpPpqpyiAXblI8sErq7grh
         eyc3C4aJENVhIO9JGS5LpZoqRJCpvoUcn/9QIEMIbkjo8/k296ak8YPxPw0CGfxhJHIa
         cYGD4WU4a3jAuKEvAcGvRW13pFOxXtRa/PPt/BfBbD00ey1hYA0liQh0qYXQafenJmcT
         qQsLezLoWUd9aT6Mi56B45QMtFhh5usPvdgjeB2w+y/Kdxs+9DYsCYKIFNyJw3EtJbJ6
         cJFg/OR3MQljN1gcISc5FgCdnjFvqt7VVtZn42m55hY3ceG3IYdhQbG6I1K2a4PQ3JOc
         O5xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820970; x=1797425770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=Kb++Otz2+Hhnf7fUEXVs7RMdS8jZSz6NhUZGQqV//pLiN3XI3IHWZNO9S7CCcNN0iz
         0XP+Fm1H/cL7IPpts/v1mwu0nuo0sstH84mKQaT/OLve2Zyc3GUmcIaKkQ7AF3xcY8m8
         GBRripglk0OHAkicwue9zDbXWRseZsrmsjjY3iPco7CuM0kl3ryr3L1vA4QecemtikHf
         guZ+Gt7vuHkXMkFPxyQaFKVJCgk1JZF9kWPrrQ+rEVDcjF19M398OvSOLk8+uNcCKFFZ
         2LH7V0lAYxKHXXh8TD5jkAaRcaAHNnkjDi4dOGjCgNBTaH22DrRVBrZQ2RoUWiVXZ+ly
         i9mQ==
X-Gm-Message-State: AB4q+uFsRQy9G7ny/XBfkJm93OkTk+PjumOWzI3aYV7UK+CI2rSwjlPm
	wUNugUGS+D+mDUjdB6eMvVLocRNBbhm1p3d35fNsSjap+9KdVioBQNjezHkpTvsk
X-Gm-Gg: AZFdTZfzGVyyotVEf8EQTJoTcqhSqNNEgEBQNsHBZ/nXq5k8D3BWCZcxDof6LMMjeVP
	FPW367p/RIVX4npHxLf9WVx49ZOmSTHM2rAtXrfhuKsJknJgjZoqijxubACfEPm/LeeGNjDgjOq
	F90BOQHUxv8EbUCceEiu195J/FiAw+0URhdA2JuU/uN2bV4Fs4Hl+QE+ZcmHc4swIUuVGANB8q7
	GzjRTayMQ8XcRUywo98cgHGAnpdvUZC2dQ3l0kfkVWXi7a/1S/YHZf6mZ072TVOG1RinqebJtq+
	JNk+73vJrxwb8yrCNKmDasKnHJgANzkC+ROP0dypetLiO3ba1uyGNdbFLozpuRvooHm45y3Rj8l
	6jE7PVj4ibYL6ufi1XJYYlEBWh/8PtmbmScrpPc3BmRRQfxY/O5KVVddD41afqcvpaqTNloaaNM
	VMtCzppHhZd+WllA0vhTFXgLIrDy69Z5Wd7eXv5Xb/hLiacNEsJdg0IgBzq7czd7AyvgMJpoAWq
	XscNjBw/PNjKhmWUti85NBSE6WVgRi4MNY7vwIfyqRy0NYa6k9NLJ0y6OX5bV0ImuJeqDutH+cM
	X1kRE0jqoNDLIUDlGUNwKP9Gu+qzm1w5nNp4fdrNdVqc1zOaB3YO
X-Received: by 2002:a05:6000:4a09:b0:48d:f1b3:7e82 with SMTP id ffacd0b85a97d-4e03c9b3a59mr5274437f8f.0.1796820970076;
        Wed, 09 Dec 2026 04:56:10 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c22:9fef:ea71:3360:4de9:2d77])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca733asm6237805f8f.4.2026.12.09.04.56.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:56:09 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v7 1/6] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Wed,  9 Dec 2026 13:55:52 +0100
Message-ID: <20261209125557.602048-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209125557.602048-1-rolandschober1968@gmail.com>
References: <20261209125557.602048-1-rolandschober1968@gmail.com>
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

