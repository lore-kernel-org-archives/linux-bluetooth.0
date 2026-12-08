Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735680;
	b=VhjcUm6oLydheWQeBOGLKeZ8QBdrQL08+MwlLUMWYQRX+I8pyJVEnDSvGLDDc0Ium+uU
	 7NomsaexuyuHXIhFS+dP9fArk5NobAO0Dq5mZ+S+dRXBLPAJtBf0IOdSrJ9nepF7C4iJO
	 NBDw2qnl1rpN9MD6matohVkw2nxYwu8EZTTGCu3ZYhj0qSS36nzCu7REeoObB0RIFA2ZD
	 0cL3ngmtKRF3npgAYh2/0xSrL76PpBu2pem3alvyi8Jvt3qBLYhAN/BGyNOWrUtDSGIUa
	 hxxUa9PW/Tn6aRt53oI+9ae49ZiWnV1N4EgsZSwqfdMEkFQZ3lt6GzUUlJxquLmZICA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3XpJVpJNOjqdPWC8gaK9OgyOya3yC08eihcM/BQj6C8=;
	b=IRHJN8M27f4wmW1MkImY/dnK2nYRDgZ5b3QueCfjqCm2NtesWKwZFnzokMK5AFKLcyFh
	 LeZsAkQVsQgXUN57NTz+XhmDF3pU3VKccKZjUZ9CA4mbWm1e8szkeOVYkQejAqqNIafnX
	 qwgv+EXGE6vrPrZY0HSd12zFHDRAan5qS+gcVraL1lBpEC6oSnrMs1wfaDTEoJCu8t6Z7
	 8pYwZoiROsD//0AUen6Aql64TB0F6z1662rIjMVWl7KpW57Xp/3dFykDNN58wUPy0lHcI
	 oH+h4bOiWWfzmay5dP32hS8pjXB+riubKb0JGqbxYTORJmufY/OLCKB9o4Wqmqxv5iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iKT6wG6S;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F57606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57F57606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iKT6wG6S
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48ff6bd58b8so344720f8f.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:14:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735679; x=1797340479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3XpJVpJNOjqdPWC8gaK9OgyOya3yC08eihcM/BQj6C8=;
        b=iKT6wG6SkX+Z640EX056R2FTBQlNXzmP/ZMy07C6D4D5G89pDrH4SIOBOAng8Hd9oT
         LJ9q+J5ZZexeatTGjF0o3Pj05SG/kE0bkwBM45H6ivYyroHQLC8js03BkMQkmOQ9YG4r
         HZgy4LL5mZcA7owJVh7k75FubkHFElBbUstvCROz5Xjx1ROpf9+ANyzlZ3WDzp7TZgks
         ycbpKQ8PNDZPbyXWYbdqT9LK/JCfNRuOpiF3z1KyrH3eiwPgpOhS9XfL788jEZPZnp7l
         al5q5lF4VAw6vtmaGPmBRT2+Z9U5qOOWIKHUpuwMMzqB4xwrJfM802sBLpXArRI/37IB
         a8CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735679; x=1797340479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3XpJVpJNOjqdPWC8gaK9OgyOya3yC08eihcM/BQj6C8=;
        b=pKTUe6j7ZkJZ0TIZmRblVgjEymP8SQQXkBWzTkVe38yHd206Ms6wRoBQL4hXW1LsMJ
         /mkv7GqwySwGnnYBHRB7YPBlaoly4HRPlMSdPnxudXk5PxcoNxpYRCyTmBIVho/7DB8Q
         RfyMXKTQV5aa90OvbOeYEGWCk5vUlGG2mMtM1nUNUBWkM8XT3SIZa+EKAiLX4kV442S7
         QGFOwghvCoPke8PEfuIj9MI66fVEzf5Bbp/PEQcAsEFGDy2+xqlUU3pS5Wv7hZRuAJwQ
         DNe/y4OAi9Bxp7ochZ/JPGNrg6oElq3zHjz+bExwlR1vi2A9u2+WA8vY1B0zxLI3MENZ
         zYlA==
X-Gm-Message-State: APuU4Z8/mWam9u2zBlnYGgSiOB0WURFVv65NZCo++QmIpJ6v2H7NSXUE
	R3jXZOI/JKPwPMVqxASHaYsb3lSlciLlYayfBNhurif0bQxcIJTR7JturGLNNUQQ
X-Gm-Gg: AZFdTZflbBl+S2VZ8mmANDfR5O0PoO2xwAKeRoG/olsCUiNu98M4trXH1sitx6y1Mp9
	AiOW/RDb1oTD50hwh4xOFdzqlkGpMrhjhDggJEpQXsSxwEioF8SHRWRC35rFKajQxxDNHuo1dqK
	FckYwDS6KkAyDcXHhV41dxamgtdF4KGIsXJs9AYdrCeFA6LS11uiN0vH/lpmSqSNijaP1KQlCGb
	ttNW0QK7QOhDIUWdJeulDUFciRcyeMWXHI+Acfmq8ZxCTeZc1u4LVqgeKCwG+Lf1rwm0fW96GQ6
	Dj5g/o3aJ1RqKyZsiQ7eAz82cMjVspWIKzInE9t+MUnxrOV5LJQyRqd3ecGoWZwc27y5EHcckZN
	F2gEOaBsWhkL6AFwhudvdSrwk1oxuZVkNiICWl4UjuFO8kUbixFVfk19pymwoXGNIZavLrsZSMe
	diLyN/ph/UreVNVkNBk4NGBb3Z1gqTXI75IDFGN1lQfSLFsC1B8nbfDwZd3UvEnnVcgdjMv89zD
	sfFXAITN4g0YKPrynH9xXsU+ADCBH5kAQkklHL/79me91945EIHhU+1Dfug97NS3Q/mniUaYV8/
	noENLIjlgjzoa4b9pXWftTBXwTuGdS2YyXJTP8qLL0y0QomNwA==
X-Received: by 2002:a05:600c:502a:b0:4bb:bec2:33ee with SMTP id 5b1f17b1804b1-4bbf109d05amr230917475e9.1.1796735678692;
        Tue, 08 Dec 2026 05:14:38 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3bd:7300:723c:1eeb:d8a5:a057])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c03ab9sm89663575e9.2.2026.12.08.05.14.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:14:38 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v5 07/13] monitor: Add PAwR HCI definitions
Date: Tue,  8 Dec 2026 14:14:15 +0100
Message-ID: <20261208131421.363040-8-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208131421.363040-1-rolandschober1968@gmail.com>
References: <20261208131421.363040-1-rolandschober1968@gmail.com>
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

