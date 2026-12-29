Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577886;
	b=qeThcM1DBfrgSdpNqts0QAwSVdHQPEmR28er55twOowH7s7WtnZyuVXYHHSA9W7cMJ6h
	 c+PzDm4ohPsMa4XXa84ajIz+sw/pDlhcbttM6dbpFT0TKke8l64t5P43YQ9Cc4UpMjvtY
	 F7yJn9m/60atDKLF7OPye92IMB9v9XO8FlWfAU56FnpDEAXrhs0WXsZoA8ZSj+vWkWpUq
	 f3de8oJBZc5veBtRMldp03+qY3rKvG+K1X6vEO9c3gvbWFZCAM3EnDPD21HS8HZWPEoyH
	 VzPMDo3ZZodV/MDSo30puoioNd1DXb0LSjgMnUCj1Tu2xhGRmQGdFWEumDLR51BZReg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VKFHAlKki1J5oKGpCvKOWkhZeP1R0uhgPUA/ledI7gg=;
	b=qzoYj/aPUTLFCYzfIWYMI0X82ltyzXmSvh+vbKhGU/lwUkBDP55+MLZ8n/KdhR+N+x63
	 kUAy3nY/zvBancMB8BiPBw+MidA8vmjdjL73a1ENXMmDw3VlVPU0jvUjt9i1FIzggAzxn
	 ouEIRoKHM5d0ftZ0dizxxf8OP9EUFeqS8iji5EwZTg4Q8JkQvawqPTLdatj5Q/S4rFBQK
	 VIw/O5Gi2Dq+mVRVXzJxRDQ5O3dBo6qvpOx1wTb3ZjfGPxHAY1QejSdb+wkruwmxu832/
	 nnY/PIgVxYKZ9wsiZwZhu1I9Jkt59IaFu15P9CD2XL/nOpR7cgD2NOzzn7xJQFHaXOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="db/bYpdi";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 609ED606A335
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 20:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 609ED606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=db/bYpdi
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efc6fa7d7eso325249f8f.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 12:58:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798577885; x=1799182685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VKFHAlKki1J5oKGpCvKOWkhZeP1R0uhgPUA/ledI7gg=;
        b=db/bYpdii20Vk2wAbp2+4sEENAINEDgsETF+oQDpOwLjrMv5YzK8q1cs4pZG5N0Fi1
         OWjBa6Xb69qdeU3iXw3zBisMAjd1ASjRk6r7eRtKu3TQBZqCOgs0fW9F/LL5GGpKCm7B
         44HOCBQ64gFI9zY7CqyvVDNGTOL+ynJft46SSwgRQJhAiyI0WqptDsHzP5kwtMqJo2bq
         3KC5bnrH8rQj5tLizKpP5OrMKaWVxkyTFRMMmoiAhIjzslUQWaPyVkNtY2KM2h05Xwn3
         uTpBg6YNsMoZdUD2KFry7ZsuWn+7ERGZet+xCiirCc++i1ipyv1HSqXYBySlC1fXoYw8
         WCyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798577885; x=1799182685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VKFHAlKki1J5oKGpCvKOWkhZeP1R0uhgPUA/ledI7gg=;
        b=o4z7C/UcgAHd/CaFj+Iv2kHJzyi9iK3/MXb3cVf7dVr/FfyQ3MK1DELIndZKIVuqpF
         Kaw+vMrl4hWrhS6mfAMEXVkIfo+740xakYAEvOlFpNqnn/aJWv5XqREDTIaIkYh5Rk0C
         TnpfQwe9gUALpF2dFaOhGDxqqVfmMpEbjtR7mMf3is48tOAAjOF4LJSjJVKktwfKEDts
         0XIKijUt+QcSBYosrm1kxsgQRafyCijSk/xx2KSe9naDKoVo9XPm/6BWN2USm+EgW47v
         aII53JFQYHRBoRd/C+cCi7DoOahUB+nS/4PeU5D8hosdnYaXhdWArxed5huOohebtZPt
         yPmQ==
X-Gm-Message-State: AB4q+uFePl5FKeTivva+xak8wp+vlCW1Hmz7hoT2wbFbIPhs5Xl28rDZ
	BtuDvKjUeV4GOOrgbg8pVUFivVccPEeU+5o6Oo6Y46h/dGk7UHRz8K18hgPhHizE
X-Gm-Gg: AZFdTZfmG7Vv5na2P24zDvXOy1s6P6iky0WvHwpSyA/zyMNAgLDFTqQYNoZmI7ELTdg
	vMyLa70isFsBjfjHkrl3OSjMGtPUabiReA0NxMbqHk1jKflGVqL4RVheVlPkd7FVN0PubCKp1Go
	T3+JJrpSsS02JOTSr+r3K8loBd+u6lewkHMAS5PR4zVZllbqk82PK2xMSZj82EGx7/tyYUvRI3N
	Ukod/QRlfkIdG5F+wodRQ+EyRpskVmzz0uHXM1h+O/CHQr4okUFWWQD8G8l8ETpsRlY4emHZnHO
	oPLmNK+AD6VshVfrmsNQTDgN4snsRROyOfFRBBaC8Jn4NHRIvMOonRA0Croc8TrpWHYSinaWZTM
	nZTnUcXasC5zxG3VIUnFeUXrS9GXgVYr9XgJckUUA6GkwmwWgLZiZMrryNrfPopHUklEebtsiBz
	wfadlSkI6eJnvmkIArhQ0rlUl6DtwSADkNX37a79DO/ICAqDK5hj+JQqteG4TJx7qlye6vFj3SB
	mHNJQxo7mLBaWQccZR/+lBjmlOSKJd0P6MdxBba+6tcKIBW+nr25lErqOI5D0y/nA/nkbmfi1R8
	rA5s//oxoCJwONk3V77V/Uwgs+Dh7r6aenWynRAbT7UXqIAPfwkGQWXlC6GRppe871ED0IJBqtT
	uQH3+NmObiGyIr4DWWemd
X-Received: by 2002:a05:600c:1795:b0:4bd:cbd3:1325 with SMTP id 5b1f17b1804b1-4bdcf895aedmr240652565e9.2.1798577884731;
        Tue, 29 Dec 2026 12:58:04 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3aa:b900:7d93:2466:f67f:f0ad])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm764391165e9.15.2026.12.29.12.58.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:58:04 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v8 1/6] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Tue, 29 Dec 2026 21:57:48 +0100
Message-ID: <20261229205753.1380167-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229205753.1380167-1-rolandschober1968@gmail.com>
References: <20261229205753.1380167-1-rolandschober1968@gmail.com>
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

