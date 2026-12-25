Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798200949;
	b=rn++/J2b9IA4G89lZPVWaYiujs90BuYa4lEmrUg0CAjGpsn+2zNoX6zzrkKovOID3AE4
	 0d/nMRv8BggK4ONIvFmAg5D9PiuZHw1XbmYufWatys3kY2Kcve+YEwbkTC80m7f5kyl2c
	 j9FZnM1xqDLlNMLIakMjnDR0t/ec57syIpen5qTDY8G0Y3Bmbi1zfjHLdYhASqpxvnFZO
	 dgSPxSfluHABLAoGAzOBGJeSroO9OnyhipG14PmOAgnkA4a133BDebRasFJJeJ3ckBVI2
	 mQG5YhVGHOjvJTU6aaN/0gqWGTFKUPnDyYA+XWnl2RPTuIjuvq7GrlPvCvtlzzkMcjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798200949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MHbc8SBsF+6UU6cXP1xjJLraMRRahI9qAHnwjXUqov0=;
	b=sJhfwoHigTz2iyxynqeytcx6O1Y/ChuM60+XqV/p0kV2eqyY7Us6RjGJCt7pkWEKIXKx
	 ajqj4xRcU6h9PcnqNnMPuXnqZcqKOHVC7buGFffhLc/CF7hycoJzEHVvXugzj5KxfCWhb
	 PFqh+/h+KUlPx8bQWVNmTq+rj/kUqpZEmMofcHfDvR9duPu3J3YwJQOzRKNZ7j2yVDXOg
	 W52+jTv5iNYWREFOIxm3/uBjlE7qFSD4TbP33wbRutxcl8LVhkNX12Xyn31l1z6U9eT66
	 A72DAc09P7XgCRFGeMcNetFJ7ozZ8mqHc/FzS4XhYDc2bjqEkxuG7SoWL+xy9XwrNeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a7VP7fF/";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F180E606A334
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 12:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F180E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7VP7fF/
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8156d20cso3816785e9.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 04:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798200947; x=1798805747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MHbc8SBsF+6UU6cXP1xjJLraMRRahI9qAHnwjXUqov0=;
        b=a7VP7fF/5fb2P0forFqEoW+F6Gzj8N5KW+Jl4FctaHNlqu1tTrLiQQEKrx/zlUrWpm
         zb+IjKZC/XPS0YTtZ/JF7qY28iY9g5mZAsJTK1JpYPlwvrmODEG0votTzVV1YawB7E0M
         abYh+ORI2SFxU/utJrZYuNlCm2h7dBCtWKgnFJZu4wMy2IG2Uk7b+Ou3J3IKX0cW5+dg
         xgWynVGqhowIUTQYoidwijFOGbL5PJSDCXS8+AXMfNcb5CXCC91pJ43Yslq8kPjkY/0J
         rFM7/1mHxJ3lKc+LgH1JVLSA2YSB2DuAP78vOHCqmrq3/sy/Xuf8lHBDKtuHLOegjjDP
         zeEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798200947; x=1798805747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MHbc8SBsF+6UU6cXP1xjJLraMRRahI9qAHnwjXUqov0=;
        b=jqi7xuqa2VFy1NLrlL87Nvmfw/HsuAB+40BvXJv1OGYNH2QB+zu1tadQ3RlF9Q7uAJ
         iNSAtSfzKpuzsstndyKCCVjvtCmnvFMhDHLjhqKQ/KynShKIH5gJDE9unQbZHW7u3Owj
         LZI7a+HXp8kSP9vhsrrj4vqo1UILoxOGzeEQTEYV6GgBPit45/maIs/GdzDPlmWvUIJb
         2VFrETttR8FUDYxEl84+jUBo+em/PID80ucmCwL7DIwquvQGHQZerAeEwV89J6dsuix5
         qwxmLqQ+VVybzcpbQmKToI0irxkgKy2BIYY1gZvL5dqz1PRQkBgh+j1EbDH0yyxMaOUq
         OUGg==
X-Gm-Message-State: AB4q+uGlmxawZGmRaW2FS49GjDNhXzXhzjVYt40ss33weSWN9YKPPamR
	BhpRvzFER8DSMA8RRWQgeUY4pOf1b+jiOIX0Sh7V81qE5MfcRBJVblpvYeuKN10h
X-Gm-Gg: AZFdTZfyHXUaQptNSgcEqyf47LCaeauF6/9BsNAeMZEJoN5OMxszCJeyOyamXGlUdjc
	X+gMiOh2/RGpNBruQ8NKMqoYPRjO3U+0xbzPYQSCBjUSO5zcrjeYRuC6SdWTi3UnZQpKdJjm3DH
	ScfaDffhyyM/Tae7KLLadWK8SaFcp+wxBUITVTd7lVGQ9N+8r2nNgzY+dmLIr1X+VQ7YNT81/t+
	B8EVjHsyfTdJXi9VQaElBElffrkEkVuSs4nP+iMwNurLf0AjjNPteLXiBSJlralSYWRrm8y+wXt
	X4b0mQy7KQ02Bcaqc9ddQvC6K8TLTkHNUOg0TGset/w+jGIKCSbhE6FJesyGc4uQanoMTe2er1q
	4aiVubU/UJFtBzJNCzSU9k6Mr0a1C9ucYchiRUVZyVOT3TPr4GQYNo7tztHJy3XAoDnff8qQwVi
	/JHn8ZQ+YIDs4PGPPhEfOkFdTR9LjDvzUfA9gftjE1UEQ4ARyo2VU+ZzoZ9PiSZ+GhWybFaGxKJ
	yuPQehYR35T+KHt3sAUluNhz1hEL5TldGdV6k/amKXKxmqeW4lv2phXkBlECXjVoqIXlbWKza97
	yll0XcHx1I7/W3jXcK9Cs08+8mss3SQVe9lQGOvHfIwIsZlcXjgKky16NLM+zOSf84v/bkcQDm8
	=
X-Received: by 2002:adf:e187:0:b0:4f1:497b:82f4 with SMTP id ffacd0b85a97d-4f1497b8513mr12912972f8f.4.1798200947312;
        Fri, 25 Dec 2026 04:15:47 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3a3:5600:2d9e:cf0d:4543:2d54])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm38907580f8f.58.2026.12.25.04.15.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:15:47 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v3 3/7] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Fri, 25 Dec 2026 13:15:29 +0100
Message-ID: <20261225121533.2049115-4-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225121533.2049115-1-rolandschober1968@gmail.com>
References: <20261225121533.2049115-1-rolandschober1968@gmail.com>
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
index 89881285fccc..3d69255a15a0 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -680,6 +680,7 @@ enum {
 #define HCI_LE_ISO_BROADCASTER		0x40
 #define HCI_LE_ISO_SYNC_RECEIVER	0x80
 #define HCI_LE_LL_EXT_FEATURE		0x80
+#define HCI_LE_PAWR_ADVERTISER		0x08	/* byte 5 */
 #define HCI_LE_CS			0x40
 #define HCI_LE_CS_HOST			0x80
 #define HCI_LE_SCI			0x01	/* byte 9 - Shorter Connection Intervals */
@@ -2315,6 +2316,37 @@ struct hci_cp_le_set_host_feature {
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
@@ -3401,6 +3433,32 @@ struct hci_evt_le_big_info_adv_report {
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
index c3ea666960e8..4ec623bbbdad 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -2164,6 +2164,9 @@ void hci_conn_del_sysfs(struct hci_conn *conn);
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

