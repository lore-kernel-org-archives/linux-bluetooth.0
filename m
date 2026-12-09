Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816537;
	b=OaVoHQpoogYUOegASCM4ZeOg8v5qQhPpgie2W42kTzYi3GciLCAcBU0Z7Zafuw7MTVzl
	 nWcstGPp9aYOeN1D9M6L2ANZoapCdMfujvkaOv+fryYpb+e6fI6WRrmIvHUF2I76D/HGU
	 8yHoGnhoAnvu9VAz8tNK1QMy8XvGuHaIAk6h3fiZnf3kLtuHdrO/P0unKN2uSCfp898U2
	 nErJYYQPQgAj96dDhO781vFmO/YCvCJ3AK3mWk2Gd75Q0/MMdyiHMdqoa3EvsfQWqKZMj
	 blAZtjwx8R2on3fpkio0wnWMM/xgvvDi3HHQmMG5vorl7gs7A5WZF+q4KTzzNnOWUVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3XpJVpJNOjqdPWC8gaK9OgyOya3yC08eihcM/BQj6C8=;
	b=gLKKkhX9uV4QWDo8XnhogWCWCHSIeDsGBNueeB6fIsQ7yjGqU6KI/i0nt4KxkutF6l4l
	 SWspdtMRrSWjH4+sJYSF24xhW5v0P9ZXIM7k7LJjVCPzg6wGZIC8s568s1StPKEXzCjlw
	 XmDknLLidlYi08jbejAUkTadm9COZ1SjkWJslh73Hp+Pl3CIbfVBz81a149uYfNjlh/yu
	 QFKoaBDWHwO030XxWxAeYtohZojSzs4eJhCInRDSQY+AnDD6aGMsHy2FJtZYWMv/RdLNC
	 IyefjmmdAWt/rBXgPaUbqEY6OxkeUzff3YmIt43G4ZX1g5xw53un3fOiklL6KcEPCng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bQ33qsR3;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 635FE606A32D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 11:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 635FE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bQ33qsR3
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso1880885e9.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 03:42:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816536; x=1797421336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3XpJVpJNOjqdPWC8gaK9OgyOya3yC08eihcM/BQj6C8=;
        b=bQ33qsR3j4eu30CG04GLUslOJE8/CsXITjHA/3PSILVHQwi2gA9rARWVgA4BEAi72x
         JGgjwBk7y9WR4q1lzJoo1MTAabbwfZr8cbt//zEVRSP/khU6LtQVM5848mWK+lMXSPAJ
         QM0aLA52l2k4t7IRoESQOyEy2JZgnFvuJoSCG0eBBb1iUJ/t5USxbTHo+1PrrZGPzTmu
         V1xY/IVpW8OJy3+qkn2XubSMOMM0paObN/t6wmxrPVFiTC3uBRPaeBd8Nn0NJU9z4pRL
         8IIDUHDNFFz9GbZ2wxOXHxaaI3eb5NyTvdqLDsJaXhRtZvCYEh0tyinlK57RP+nkhX06
         mcow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816536; x=1797421336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3XpJVpJNOjqdPWC8gaK9OgyOya3yC08eihcM/BQj6C8=;
        b=QMv13uVMZ9GASCnLMiTZKOaYjMEDaBjhssyinNRgndV3XovQlXzoYcf/Lz494V0Lqm
         MTIXhlppu4cJSDSZWk6ab4jmW3dICCJQS0mwDJGscd8TiANe1PPhNdD3FN7WCsEz9ZEu
         PMGkEanXSVqD5MqXs9kRB4ofhUjaqukgkhubOEbmht3maXrRnb1JnL7PQio6A96iruG1
         0YLMX7/ZAq2QJzGmWiCryAdFF7RPV842zj31A+bNsEwoGqs6QbsbvwJs/LH+vKXhPDBl
         BBuH/yfdQTdjW2LCJLbIjkZX0+1IqOP/dgzfBghLYerKORhGbtaOwJIKXsp0qGoMtyad
         /oRg==
X-Gm-Message-State: APuU4Z+tbb8ODZ4gFp2M0ETTB/19v1pHwznQQzRtfsyg5OJLeG//PKbe
	9jY0uaKVtAmIwdiIO6f2WRvx+wgVapzFWqcsRY20kgtoeF0Q7qMIP0RsE4iN/5LD
X-Gm-Gg: AZFdTZcW+iwrU9Wo+acS7uh1thrN7PTm+D+l+RIxDVMD7tEqbPWfQMqIlqs1rmVa+N/
	JASzbwbcGjRvwoX0XpN+GYTx61NfytvJbubX0RJIQlxMvEqg0LR0kgMyrfaXfsbBNCukLEm5/Ql
	ys8DO94ZuV2OU0oDJdvSEzfg7y/Fu4jazOkYERJ5hLB+se5dWsSmAO/XcQd7CUXUAmvGn6wb9Hx
	Q2aa2NCpVJvokQDMKjJnKmmzNTfi396XsiXFi2E0bxEbOUIXo3BiDU5dBWjZzZzH2Oqds7kR8zn
	PCnaA1/jt8P3hUt1oZ7FRS76OnI1Z9/slgpVFchxKcR5W6PsOOMi22NBD8n8eaDuK+Gf/IGTAWG
	GhDuPZC57eDNgHL0/RO/Pc9ewPV/hnzAe3lcvWId9BlPnU0cP3XDVZzz+aoh9SWKjNQVgbGY34x
	RCW5wWYQu4PSfxgdttmkRxZ2ltbrssco6VzHqnOWdG3V/oUFpE1cMZJfp/e5gDFaaJYFnglmx5i
	smEPTzTnAJSr+HbcFEF9xO/xBcVSZ1C9bbxzvDoqEKt+SgtnuKSoG5hNdtA7cmZu/hALOu+VFgn
	TruY+uQde41Z6QoqV3ZEQf8YFkZxWsWfQLID68myxS6o8Gw74WuuN0Y=
X-Received: by 2002:a05:600c:620f:b0:4bb:7ad9:2f22 with SMTP id 5b1f17b1804b1-4bc11e2c97cmr18058805e9.0.1796816535744;
        Wed, 09 Dec 2026 03:42:15 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c21:9035:1c71:6374:8d37:f532])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm44566875e9.5.2026.12.09.03.42.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:42:15 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v7 07/14] monitor: Add PAwR HCI definitions
Date: Wed,  9 Dec 2026 12:41:50 +0100
Message-ID: <20261209114157.419428-8-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209114157.419428-1-rolandschober1968@gmail.com>
References: <20261209114157.419428-1-rolandschober1968@gmail.com>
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

Add the commands and events of Periodic Advertising with Responses to
bt.h, for the emulator. They are those of "monitor: Decode Periodic
Advertising with Responses", which adds the decoding.

Assisted-by: Claude:claude-fable-5-2
---
 monitor/bt.h | 174 +++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 174 insertions(+)

diff --git a/monitor/bt.h b/monitor/bt.h
index 59bc90ccd..1231f3e84 100644
--- a/monitor/bt.h
+++ b/monitor/bt.h
@@ -3032,6 +3032,90 @@ struct bt_hci_rsp_le_read_iso_link_quality {
 	uint32_t duplicated_packets;
 } __packed;
 
+#define BT_HCI_CMD_LE_SET_PA_SUBEVENT_DATA	0x2082
+#define BT_HCI_BIT_LE_SET_PA_SUBEVENT_DATA	BT_HCI_CMD_BIT(46, 5)
+struct bt_hci_le_pa_subevent_data {
+	uint8_t  subevent;
+	uint8_t  response_slot_start;
+	uint8_t  response_slot_count;
+	uint8_t  data_len;
+	uint8_t  data[];
+} __packed;
+
+struct bt_hci_cmd_le_set_pa_subevent_data {
+	uint8_t  handle;
+	uint8_t  num_subevents;
+	struct bt_hci_le_pa_subevent_data subevents[];
+} __packed;
+
+struct bt_hci_rsp_le_set_pa_subevent_data {
+	uint8_t  status;
+	uint8_t  handle;
+} __packed;
+
+#define BT_HCI_CMD_LE_SET_PA_RESPONSE_DATA	0x2083
+#define BT_HCI_BIT_LE_SET_PA_RESPONSE_DATA	BT_HCI_CMD_BIT(46, 6)
+struct bt_hci_cmd_le_set_pa_response_data {
+	uint16_t sync_handle;
+	uint16_t request_event;
+	uint8_t  request_subevent;
+	uint8_t  response_subevent;
+	uint8_t  response_slot;
+	uint8_t  data_len;
+	uint8_t  data[];
+} __packed;
+
+struct bt_hci_rsp_le_set_pa_response_data {
+	uint8_t  status;
+	uint16_t sync_handle;
+} __packed;
+
+#define BT_HCI_CMD_LE_SET_PA_SYNC_SUBEVENT	0x2084
+#define BT_HCI_BIT_LE_SET_PA_SYNC_SUBEVENT	BT_HCI_CMD_BIT(46, 7)
+struct bt_hci_cmd_le_set_pa_sync_subevent {
+	uint16_t sync_handle;
+	uint16_t properties;
+	uint8_t  num_subevents;
+	uint8_t  subevents[];
+} __packed;
+
+struct bt_hci_rsp_le_set_pa_sync_subevent {
+	uint8_t  status;
+	uint16_t sync_handle;
+} __packed;
+
+#define BT_HCI_CMD_LE_EXT_CREATE_CONN_V2	0x2085
+#define BT_HCI_BIT_LE_EXT_CREATE_CONN_V2	BT_HCI_CMD_BIT(47, 0)
+struct bt_hci_cmd_le_ext_create_conn_v2 {
+	uint8_t  adv_handle;
+	uint8_t  subevent;
+	uint8_t  filter_policy;
+	uint8_t  own_addr_type;
+	uint8_t  peer_addr_type;
+	uint8_t  peer_addr[6];
+	uint8_t  phys;
+	uint8_t  data[];
+} __packed;
+
+#define BT_HCI_CMD_LE_SET_PA_PARAMS_V2		0x2086
+#define BT_HCI_BIT_LE_SET_PA_PARAMS_V2		BT_HCI_CMD_BIT(47, 1)
+struct bt_hci_cmd_le_set_pa_params_v2 {
+	uint8_t  handle;
+	uint16_t min_interval;
+	uint16_t max_interval;
+	uint16_t properties;
+	uint8_t  num_subevents;
+	uint8_t  subevent_interval;
+	uint8_t  response_slot_delay;
+	uint8_t  response_slot_spacing;
+	uint8_t  num_response_slots;
+} __packed;
+
+struct bt_hci_rsp_le_set_pa_params_v2 {
+	uint8_t  status;
+	uint8_t  handle;
+} __packed;
+
 #define BT_HCI_CMD_LE_READ_ALL_LOCAL_FEATURES	0x2087
 #define BT_HCI_BIT_LE_READ_ALL_LOCAL_FEATURES	BT_HCI_CMD_BIT(47, 2)
 struct bt_hci_rsp_le_read_all_local_features {
@@ -4373,6 +4457,96 @@ struct bt_hci_evt_le_big_info_adv_report {
 	uint8_t  encryption;
 } __packed;
 
+#define BT_HCI_EVT_LE_PA_SYNC_ESTABLISHED_V2	0x24
+struct bt_hci_evt_le_per_sync_established_v2 {
+	uint8_t  status;
+	uint16_t handle;
+	uint8_t  sid;
+	uint8_t  addr_type;
+	uint8_t  addr[6];
+	uint8_t  phy;
+	uint16_t interval;
+	uint8_t  clock_accuracy;
+	uint8_t  num_subevents;
+	uint8_t  subevent_interval;
+	uint8_t  response_slot_delay;
+	uint8_t  response_slot_spacing;
+} __packed;
+
+#define BT_HCI_EVT_LE_PA_REPORT_V2		0x25
+struct bt_hci_le_pa_report_v2 {
+	uint16_t handle;
+	uint8_t  tx_power;
+	int8_t   rssi;
+	uint8_t  cte_type;
+	uint16_t event_counter;
+	uint8_t  subevent;
+	uint8_t  data_status;
+	uint8_t  data_len;
+	uint8_t  data[];
+} __packed;
+
+#define BT_HCI_EVT_LE_PAST_RECEIVED_V2		0x26
+struct bt_hci_evt_le_past_recv_v2 {
+	uint8_t  status;
+	uint16_t handle;
+	uint16_t service_data;
+	uint16_t sync_handle;
+	uint8_t  sid;
+	uint8_t  addr_type;
+	uint8_t  addr[6];
+	uint8_t  phy;
+	uint16_t interval;
+	uint8_t  clock_accuracy;
+	uint8_t  num_subevents;
+	uint8_t  subevent_interval;
+	uint8_t  response_slot_delay;
+	uint8_t  response_slot_spacing;
+} __packed;
+
+#define BT_HCI_EVT_LE_PA_SUBEVENT_DATA_REQUEST	0x27
+struct bt_hci_evt_le_pa_subevent_data_request {
+	uint8_t  handle;
+	uint8_t  subevent_start;
+	uint8_t  subevent_data_count;
+} __packed;
+
+#define BT_HCI_EVT_LE_PA_RESPONSE_REPORT		0x28
+struct bt_hci_le_pa_response {
+	int8_t   tx_power;
+	int8_t   rssi;
+	uint8_t  cte_type;
+	uint8_t  response_slot;
+	uint8_t  data_status;
+	uint8_t  data_len;
+	uint8_t  data[];
+} __packed;
+
+struct bt_hci_evt_le_pa_response_report {
+	uint8_t  handle;
+	uint8_t  subevent;
+	uint8_t  tx_status;
+	uint8_t  num_responses;
+	struct bt_hci_le_pa_response responses[];
+} __packed;
+
+#define BT_HCI_EVT_LE_ENHANCED_CONN_COMPLETE_V2	0x29
+struct bt_hci_evt_le_enhanced_conn_complete_v2 {
+	uint8_t  status;
+	uint16_t handle;
+	uint8_t  role;
+	uint8_t  peer_addr_type;
+	uint8_t  peer_addr[6];
+	uint8_t  local_rpa[6];
+	uint8_t  peer_rpa[6];
+	uint16_t interval;
+	uint16_t latency;
+	uint16_t supv_timeout;
+	uint8_t  clock_accuracy;
+	uint8_t  adv_handle;
+	uint16_t sync_handle;
+} __packed;
+
 #define BT_HCI_EVT_LE_READ_ALL_REMOTE_FEATURES_COMPLETE	0x2B
 struct bt_hci_evt_le_read_all_remote_features_complete {
 	uint8_t  status;
-- 
2.47.3

