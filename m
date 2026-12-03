Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336162;
	b=DnNRONxVNpYgBNG66Bl3omzqF3Aj2ARPBpZ0URWnaklvl1XCXmtt7IcfPYLYifCCeSXf
	 Xbz35sU37fX09hJkfnvPSukp1uiqxZ4zfPBQQVDUNhmw9uDD61/h46XFa8gPBtWl/XxY9
	 DGptEIm0nD8mrqNHf4cthXsn0WTazduySXugxZ8mCD8yZV4xuCJnE36OaDj0cBMyRWBBa
	 f22+Rsp0PlSvlIU21GC/r3F62vmIBfMV1djGPP9GVVFKXtCcvPoKXaZKNAPVnt7ITYbuh
	 qL0L7a40KeVhMiSTJcToT+YmzNPID/vawpwrjbCTjGfd10yda+KURAQ9fhJblh9d6rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3XpJVpJNOjqdPWC8gaK9OgyOya3yC08eihcM/BQj6C8=;
	b=w53K6yqD9S2l9k5A1F0qUPGutgbd3IidEdhp4GIAkT04qZxozGJbY+z3zb49GC3RAjHh
	 wzjep4tvb+lJHDPvEcbJsF5CTNi1v8mf3V0fHJhRaCZeg/d64tIYHZR7JkPhJCB5dG0vG
	 iZPMUBdCEGhejjgsm6JVULxJrXk+mhgYAcd9z71jCbIqRAxCnPnDDvxgbYafdu09joabB
	 4h1fOTm+BFqX7U7KDeNu/iHoRPro8SNFZZk0xPAUsNbv4MpWi82Xk1LSInc4LnnS22iqm
	 TyZ5HTVFSByygZ6I9gFlaZdy43ogCuecBeqMChS4N2ifTgr0lhRhspL8uuSzM0klrvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eFBHM41T;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECEB606A322
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 22:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DECEB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eFBHM41T
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a440c9e13aso48437f8f.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 14:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336160; x=1796940960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3XpJVpJNOjqdPWC8gaK9OgyOya3yC08eihcM/BQj6C8=;
        b=eFBHM41T6n58iT81mOxSOylh6ceFlxRRw5LqoeI92KjhFzlA0dH6PUf2qsrpla9EtY
         sIPbX++0gH600OQpVifGgenhKigoCdjQpln8sPy8NfbOfdaiWMJbupIsPDOw7pbsw6LW
         FJsq46Wgrj40flz0PB4F0Zuc81EMouclDvma1u+UO3z2eBj5mT9M69RUN2UEhcJUHaEW
         zL8AyWWDdEW7ggJDM4L0rBebPV2kbQJm4WS8aBij3tpeKg11z5ddsv64luSO3Vf/J1sn
         mF3vZ5/ZDdvt23Yk+JPLKn+x/svyB7rsgnfsOPgrjKMAutiszxeg8YTtdvZFKZ/HGqqv
         A0Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336160; x=1796940960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3XpJVpJNOjqdPWC8gaK9OgyOya3yC08eihcM/BQj6C8=;
        b=l50lFEKYU3nxk2QOdhiThwD5oQ4b6fqV74pcizvhd/b1g3EWfZLWwBLmfIx6xVtGuA
         3XI1+cuiR5cAJTlK9Wpsx07T3qqvajXfbaNkpMUJxXhjTs+2Nm9mfdbuf1NJIWIt5MkR
         kBWhP/YJUG12gSBv0BxFTBE5HHtKciAgAIyNfunI+QQK4q49mDMULwkE9BWGSlvO5+tH
         18Gv2Q8zS0E+dNrBGt8wpnpzPabIRFr93ySy9f9DhT+aadYgIvArTZtnvP3thrwnjbgM
         /jn+cYd2dvKgXVlNkgCNSeacPz+myXrmogJL+u7OGWk6kduXNpFOHSB06g3V447ZLjeC
         r69A==
X-Gm-Message-State: APuU4Z98exSVXEu4hTTR/W+Zwwbb/LyQB2IvO/yrds547F/K4M6RI1F6
	hdeC5qtSgIE4KwsMYZ/wu/glmncFfZQxQmCL8XO7xiw2wp7iRxMiZwvjNumI0DQm
X-Gm-Gg: AZFdTZdhNVuIWaLh0HbfdTtda6+a0ujk0xumgRbfOoLtHQbV/S8ryK7MYgXYVFsLOJx
	DJ0TywOSUB4paRy0V0Ni5bs20RLz734wAelskMvaQOEqen5sclcYqWgZUIhAgQeGz1eyDvYW8ex
	suY8iJtqDeNSV/tiF9Edb1fNs5D8QlkIsQYAkEzKukqlt/Oa4KpCbhgftBkoNb0LcBU+cu4dGQY
	9bl8CriFWwrGn5rHKd+H/ymcv/HRRNV0Iw3hI2K/aKzvcQS/DCU/Kp+lOqi26Uo8Y7spaheoGqB
	VF5G9gxECK24gA8niYXwPY7RmYGH7T9U77RBn0wHz0nwXa0O294wAUfERoWx96gdeI8ASEVy1dg
	1nK7N/oVBpjmDIIKe/EILoh7Rah6UGMYwj3MF0pOi3jMpemUcG5Ryf0SHSzREWsFcS2ac3Xiw7I
	F8R2amLfKUbzlFKHkY8vFDTUG84Lalcm0LaUp7PDK7aX/YcXxRSsR6YnCfLZWXBIZQ7gk7U6q0N
	y3m2sxlcqmErAJRAJqWCT5ukFOlo7rghkGGGrL8wm59swN0+vneraqOPwB2vpq4dz9U32mn9Ccn
	Nr4MIpS0zOxtA0Ll0SxX6sIAQtQ3gYSbOC37/ZYoirBlfUa2
X-Received: by 2002:a05:6000:2585:b0:48e:5d5e:c27b with SMTP id ffacd0b85a97d-4d1ee1fab47mr385302f8f.6.1796336160246;
        Thu, 03 Dec 2026 14:16:00 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b39a:7900:a13b:fe74:8c9c:c788])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm1584273f8f.51.2026.12.03.14.15.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:16:00 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v3 07/12] monitor: Add PAwR HCI definitions
Date: Thu,  3 Dec 2026 23:15:27 +0100
Message-ID: <20261203221532.682750-8-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203221532.682750-1-rolandschober1968@gmail.com>
References: <20261203221532.682750-1-rolandschober1968@gmail.com>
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

