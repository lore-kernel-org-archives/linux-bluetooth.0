Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845168;
	b=LAAIoZPvJjYvj+t8ocx4nrqTdBgMCLRq/mI0s3ZAbt3zQ79hn1Rmm0qhmB6hdBB1sArg
	 3QxCbGAmi0bYjlJo94dHnNMSASL3jN6hqxLeWitcB4+nXPf4UhB15CuDC/6JkjPzTn97Z
	 CSImsV9inHwz+QrnXXMRs0Roa1d1c7FQlfzmEmMYPmN3cBe7/i9soLhwHM1quhUK5SSzA
	 sy9L8yOrOwQZmWyF6GY0uxgzipJQnydVmyr/Pf5m5DngylDE6KxgW8lbGJmYxtyFJvxyZ
	 oSJUL/G4q6XqlWviCLc+cY58+3YyEttmQwrCUbmggDs0v4KilLC8EIogzhkfTJgAk7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
	b=wE0FqVOQHMgZMw2TFaEZE9dGb4etFy6x+TMYRbSDq1t6DGe2B9FClX7+LDlq8Y2FYelm
	 g/231EqdvRGeeK6pyYWe5uF1q/waKB4dfJEt+l6QGNZkaK0uyHKMd9bGT6CKUJLBBDuLl
	 ycx9gFRdEhjJB72p7BtXi1UbbrVGrd4VwB8XpEiL3rZH2Rg5OX+CWNDOJWn/Bg0oTEPab
	 yvgq97TcArdkcNGpqFqoUvYrO5waIvsoStDaC0C0xB4PNU8GF5bZQy2+EPanuyBULufX5
	 8NPDjTe38RjLYpkX9IDYJ+E0WI+tKjusL/YPsXhhFPWOjGkjQaoq2JK3pXagf8//8Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yrZyjof/";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4746F606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 19:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4746F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yrZyjof/
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a68f888a41so1444585e9.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 11:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796845167; x=1797449967; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=yrZyjof/+fqqu/g2b/e9N9VwDevisFJZCLhwWUoqspBReCNxDzYotJ8ZWOD5QO6Y1+
         O+qUL8h49UZJOQeNemM+g8MjNuOCiUO0zhqHcBSrhLM1Q91p+WMSi5z+kiHE6pqQ6qv1
         kepY7eK7oW1tpVF1qhTjNW5GC3J0c8BGYnL3RzI88fgU3/GQPPC8iv22Ev+7V7nBLIh9
         c+56TLB89zNzaUhlOlyn4ji8xP2VikiUHPWxBTWlwG9CbLxGcZ4VYUL36NJdZcspCR1Z
         NTCvUwv5qvIwDOuGUm1CVJFa3WdrztjJhgH2ym/hPoneYCmzPul9O6FC5AU13Q8xkehH
         d/bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796845167; x=1797449967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=G+hgw1yASRlEGDHih+nWkipW2nM87USpxVcL1Z5w3US/lQRR2MLVwzTZYxKX3QHXyQ
         YMJ4zqCIpJ8VdeyqskoBP5lBQVmxr71g/CI66wLOpXUpEUd1WQR8sJn0PoQ8vk3qZalV
         lNCbttJp2gvFyc6XtL+920jjRQOtfidhfSjfcxyjAuTMMJH1WOCGPQKGArOzvY4WjySu
         6LpB4SaoCag/K9KWLTdWuJKvlYduc2HM2LQdKl0g8rn8+ttjYHVBssSYkn6gTK1RwQjQ
         jD0BtRd7pZ0VzTD5QnBF5V+owp7vQRwp3QLYY+P2NtigZKV/6St0gi7qSyXD/VTd7KDF
         VIAg==
X-Gm-Message-State: APuU4Z9Cc4ruGUZ9KuvHo2ZvTbIEVUFcQ95bBVOzTWK9NKdwDH99utJc
	K2grONBfEdQQgldlyS+koFjMG2cb6y3hQhMzPs1S+zmuOlgYLNChmHRZHfOCTM8V8DA=
X-Gm-Gg: AZFdTZd/KNzutrIWqyrUmMDH57F4Lk0NLPHrbKR0Kk4qqtNgRPoi0w+sJPP4+VZ+8fO
	6kHSH7WTS7usU9mUEl+jDssSoeVYKbv6nQTnTH7MZcNF60AwLa8OnYasrPTavN0SxVPwqaOelC0
	+uIgL9gmrFtzfNs98Xo/16JgaBGUTORlJylF8diQ+DUH8UWXXviTsMVhJ31rE3FJ3LdHB3WIzbk
	NNWuEhzXaFaLoGRTXjyqM0KGy29gvji7iDZRAZjn3pSPTZXyES1tZKjhoko++D87TylXRylQH5V
	+aTTv2ZLGhf6u3AqW2yDjzBBvyM1FzBB0tshd9H5CkMpJ666ntDsDJQHhed6XfnUEb9Og11h0RH
	Ledn2qi5Jnn6Jrdz8PU8M28uicocOk6uYVkXCJq42oaVwAvEPZpZnQnvVLExTnULzkOENKWDfnP
	onvRhKLrUTF8TKhDH4AOP2lVx6d8Eu93GjyC1VF4wD56yQFrULGzUJXb7FEj3dqkby5xcgxRoN2
	qKBvB/yWEb+T2TBah9O6qSsc+mjUG6U7xPN2QR2EdF3fc2KxFuZNMQiNG97jTouCmyUeUUvksfc
	6DxzeV5hAwwdpTwhqcYgnF+odU/FcHn57Lee4C6DTId4Xz/oJ7uCtzglJYUquLhIuXPVVrqebA=
	=
X-Received: by 2002:a05:600c:a211:b0:4bb:b39d:d447 with SMTP id 5b1f17b1804b1-4bc11ef00camr27911035e9.1.1796845166605;
        Wed, 09 Dec 2026 11:39:26 -0800 (PST)
Received: from localhost.localdomain (mail.stadtwerke-dachau.de. [37.156.81.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc19ff53e7sm9740255e9.14.2026.12.09.11.39.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:39:26 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v9 1/5] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Wed,  9 Dec 2026 20:39:04 +0100
Message-ID: <20261209193908.90002-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209193908.90002-1-rolandschober1968@gmail.com>
References: <20261209193908.90002-1-rolandschober1968@gmail.com>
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

