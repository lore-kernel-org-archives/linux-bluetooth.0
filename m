Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540284;
	b=3KSYWMqFs91MSH93CY0TA3V6hCjNM/8hL9500kXZxJuipCN83vPc2N/0gPJnAErQutTv
	 0naq+UN7ZKPU+urYIrE5F81zyXnNLBmmQHSKQpI+1TzpoIFuwZJP89SAFgg3xQC8c6y4w
	 yE7rlAi6PTBOydH9vXXD36d4blUORgIPScCRLkr2z5qR0JS51VLvmpjoTERIKRT5T743v
	 u4e+jrogJiiblL3iUZ39haBxLp++no6msi/zHZiDFwTHqGyRWUKfVB9jPJGB8YwyhNjD5
	 GgVYw3cYl6XOuaJFC8A1eAVQUCT5Wn1PPBjwDiy1aOi2b5+kqNlzuXh9Iuq/dyQDsBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VKFHAlKki1J5oKGpCvKOWkhZeP1R0uhgPUA/ledI7gg=;
	b=vMoMbykO42sNBfN5WjwoZ6+fiB5O/QPszYNysZWQQp45opHDyxVlI46xQRA3zTMkH1VN
	 sFXV3VJ1T/1JWBbHXOYTivznr596a407t2IWhSGeAKyh6SfUSMKG6woemjuu68t3zTJ8f
	 D+a8mvXYVVTuQ11I1ktEyVyK9+aXQAxUvLbCIbb1csj2ohGm33KICeB85tXJTCCaNKrX0
	 VtinHQ+QwfQire9BnG5W+rq6ItH6jeVwFNPU/IqR5JF6QEcd2eNMdq6N5Tid6yN6fP+A5
	 HVn7D08ipPRl8kf8xZz/4GQ0JD00WD60VxFQqRsXSugZzWV3oIdbZPCEs0D86gqLFNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sapXYbuC;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BDA2606A330
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 10:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BDA2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sapXYbuC
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8b06f6feso2997255e9.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 02:31:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798540283; x=1799145083; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VKFHAlKki1J5oKGpCvKOWkhZeP1R0uhgPUA/ledI7gg=;
        b=sapXYbuCrNVTpjXppbLAvyliyn7uC6OiqaU3mnLxXa+73aFJU4qLgr0g11Qk7oHq0a
         cmBkiHD1bpoHktnwo5kQ9knX2h3H+gJDt9SDKrIGJ9JpzOjhCrLmorbDPbojNQ9vDfz1
         VzA2/+iMjYVF1cQLnFdSJXT8ULbjMMM14OHCI8LyfoNjH09jL45LF00h8uyDjcSqYdVc
         nE6aV3iBEALavXeWi7ML1Y9S4eI5qe0WzLMurMwI2DEuBrlUZbRG7Espr9Tr/bDb/sRJ
         cGpMhSjRHiEeJ23Fqq2qq2n8QRGUx/4Apw3EhSullow7atioUzUUxzIu27LobQiTMCvU
         DSow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798540283; x=1799145083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VKFHAlKki1J5oKGpCvKOWkhZeP1R0uhgPUA/ledI7gg=;
        b=deLNqcIr1FgDWF5xZeFjEFEMTNTZn87fNGgyJ2mjWJ3JL6YC6Vv1pDJQsUqpbmq/25
         fItkX0FLFfjN+MruJ/NwTAhciSDLBZ24KnWXBu0imgIrOna3EiPOKdsErt/0Q5PG+iiz
         qgxjjEWHctiCfGeY2WmgeV7a4p5ZdJvjYOjMNZSAWPV+hXpE3IX70TiRAU/ArN69Y0dl
         P9yfYyF8wivf72EKKYi5N66yTBSaT5aj9uS9dAqXbd8MjxmsKy5FMH6d+AmfnhrFURGD
         9dDCJc+JWKyMcVYbdW7X+NWovkiXY9PWylPjKwv6KB3+V+PQjZ0W+uXN4hbVgWdSOFi2
         J13A==
X-Gm-Message-State: AB4q+uF4uuHjBnlJFpxIhBqQRWaPxRz2n6PDD0zlbS1RU9MzpTHn6KSY
	xyOKX0m1M+AOgmC9P7fXiMEUGjlUaqoUpIUgMdnjQgHMUnKjruuzVvInfkxetRV+
X-Gm-Gg: AZFdTZdrDtw0a4PviVyvUqa4s4dlODLWs2cOsRpwSRed6MDfhWIxpIFrS3WNyZe2hwf
	MfWkSZXrlSKcMuHYxV/v66aTxBZLha8Ds68i0Cja4Ea8Pg5rkj7xUI3Td5zEdl5P+AdyxXAKroQ
	ZhyrwFpZyCuHqa3vPNyfzdHgcKejfi5of5eGCy1uT/jzy5q4RBGk/aEi4iIhlXJJSYJH6ZqNZqa
	PZ3hvDGLmsg3Ns/PwIoIsQ2Mh6TShNnp6z8iLv/fvsJAopAe7zRUOg2sRHYSBbwFmq1/9BGtGGu
	OkpbSfW6icpZpa/mfFzFAI1mfCTGHSvstk5nVjV0u0fGOf8zmXOMlEMezJCW9GhGZd/0LL2aBh2
	1Y3EeD6/teByi+3vktQj/ZApVXZqmfGrAfFgkQ6/5Idhvyx7eo5pifwaDto0kXOrCJzOLQ3wGgz
	jXZ7kOPoq9Vups9aH7C4rZ954VoyMvbrimU8lTinMpUL1RCdRizzwd3RohjZIaJJCtqwnXYHM3n
	6bCMj42kOhXoGmKKeLXHxPPC1zRn0QcuHrgFqDprfFpREjIS3ROo3UUqTaaC3TnSmwvE5N9b865
	+bpGMIKtSqNh9CkYHB3Z0ynSNwczb1SiJH0NI5VvVh8+gxx5Z/DYiopnOKUsoNMd/Y06Do4cn9B
	KLs06gNTaEVMzGpnsXDZe
X-Received: by 2002:a05:600c:859a:b0:4bd:8f6a:97ed with SMTP id 5b1f17b1804b1-4bdcf808602mr260836915e9.0.1798540282376;
        Tue, 29 Dec 2026 02:31:22 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3aa:b900:7d93:2466:f67f:f0ad])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm53568892f8f.31.2026.12.29.02.31.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:31:22 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v7 1/6] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Tue, 29 Dec 2026 11:31:06 +0100
Message-ID: <20261229103112.1236630-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229103112.1236630-1-rolandschober1968@gmail.com>
References: <20261229103112.1236630-1-rolandschober1968@gmail.com>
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

