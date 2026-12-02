Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215980;
	b=PAaX7qqTKfG2AIMR3awwyoHUtd6WmtYwrTd9PIUsBEEhDnICO00ho0ICW5kQ6KTR4Vss
	 uW+6xszJb2Hgt/OMAwA7oOwXOLNdZcMHqlL/91JKoDk/pJC4Ci38EfnobfSr0h77oE9L9
	 Zv4lT/YguY3nna3/ARGNjTuLQeoETBQh+646rx10T9Wev3V7F7bSqIxxoVXIE6xfzf19W
	 M0nHIQiRxzxJKPQgvAPTOzYfFSL92YomjGl3HMPMwy2XAuLNHZwV/XUGeV1eQXjmfoN+H
	 FRy4uPaAU890UWwlDZDOq39VluH82nvYPaCVRPB4z7rt8p5jH+GgJsu9MMNolstJHjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3XpJVpJNOjqdPWC8gaK9OgyOya3yC08eihcM/BQj6C8=;
	b=D3npHNgcdC6iRPnGvdBsY1TXkKmcODp1KWkyZyUJ06Yfb3sVPDB2DyQViuROlPshUMt8
	 oUt3Ryd5uJ7MZDQsQtOdA5/9nBXou12w2WxoJ2Xi7FE/Dd6SNkhRwqGtVaBZ3UqCcr1oD
	 99p1K10TI23ipfIOb4L2AwZMA9Xm2dBjw1BtdeNAFiOrkEHJXrV24iG9b/zHhZhjBb8ld
	 uCgDUEGO86IS0ARFTlywfPPzjwhWOFQk1tC/fuzgUYxNoD6KoI7Pnb71jVVJF1Ct8YOnM
	 VTqxm/jLaM6ROqfF+Y5vmrSjiumWEGAR7dwZm9XTNPRepzfl+s6mTz4KMIJGdrp5Aow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lcf0x+mi;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB566606A329
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 12:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB566606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lcf0x+mi
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb5f0c5348so8192245e9.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 04:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796215978; x=1796820778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3XpJVpJNOjqdPWC8gaK9OgyOya3yC08eihcM/BQj6C8=;
        b=lcf0x+miUZZ9wR1zwnNGYny1bpqczONTke0EVGBjiVSgN8D1kz8gTzD3opnw0owsMB
         qdd+Na7SQ5lKroSc80d+pTnpmyiS9a9KmXYJdLyOsZsvABBEvRIz//l30KeMNsE5/nZm
         Jmkze6wJimppMiQ8l/6Grz7Qh4e2YytQqFB0w4Uzk2rBsOi4ueTMPKN2F0DYlGjEysL6
         /Ut3XdZGTl2qdIJE8dBftoo2fJFUGYuoKTkzf2aW6M6PZ+6Qyr0vOZAy52iYicILds1R
         J9nWfQdSKGzC+96QFkdYTpqmXZsv7WCZs69xN1SdikK8GAI/zh4xvd5EEIiQ3cKY5lJz
         OCRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215978; x=1796820778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3XpJVpJNOjqdPWC8gaK9OgyOya3yC08eihcM/BQj6C8=;
        b=BIKjRWW/MMlYqjvR/IGg8rFIoQ5lS9rL5M40PQv8ecPHmBy+78iNPlGf6rmPoyrijn
         UoWfAjBsxXG/C+4OlPCuTkkqXslFq68/CZI/cUz3RoLD8kRb7RwbCKIBnY6onMNd0SCr
         3Ud5F0QZ1XOET1eOOjEqhxkvdyg2Qubz8eHwQGEZoYESQunoQLgaGgxftZuJn43C+TAp
         14uMAtCe/qOFaxVETbgCW6Y1hZBW/oLkiPaaTvqtgem/NlrPItQVgaBS77aSbHduBKYg
         iZ4/h9EvYlcXp9O+Y+k/hBWlr2pfw6+G2SYHJw6w8r/I5nlQ2oy5mcCBY4/H3ycdN/ZS
         MZ+A==
X-Gm-Message-State: APuU4Z/WGPx0sjEijwCsgK0DMefUp63haVB/MZeGJluleqR8CzV8x2LR
	lfefXKoN+6RKwwl2V/ft1MT5+/51eLKuvWgLP1NbmhMOx7DhQvFLzJS87HsWVMqU
X-Gm-Gg: AZFdTZdt/rODq1gH190bj4xrF/gG4jOKHekORDK9Y3xHrTG8RE1ZYH4UmyfBmI0Rreg
	S/AlBRzEL7xm7WzttnGqGzZ9ErGv6MYkriJ4h9biCrEX4S5/87P3Lskx17uwQg3qjAxC/RoKO9A
	s4fWVQ6ldpfp1nka7QhLNVG82W4xRMDIYbnErI/PvjI7tO0rrqNdl662SFgSgaUKlfVrUtSLIu7
	MKwBXIWMq0QUsRbRS6xAeG2+wAcBQFdKKvobY7oDbmI4vJLJc50YcON3eFGIul2LbQ90BkpJ8Mp
	5xHDeKSc2A2N2Hpkcovt2C3vMmRF/01eaCLyQ4potc0E2bpQaRUguZ+mU5/kYk6hqwfAIbp6K+r
	ggJVhHryVxkylSlmzzJYA3mZ+xDPZOf5xxGX6p9l0/Qlwa5ypV/vbrgjLNz7f9eL3YjB7WFn4eG
	ChOZtqSD8GSpZcQyXVbawTCDH1iJeTU+0EfJPsU6Ay+304DMAzNxbqT1LCEL5Pzu6O56xRIWksC
	nefkIajKjQEAk8DgeMb7ez9oaTEJDElHqIE6IOEU7pyQ4RGZal/TEvH6M4WwGZBrjfVQzv4NFr1
	6Tk7io0GbUT8QxiXZUehVGCozIIIl8ErmdM=
X-Received: by 2002:a05:600c:828e:b0:4bb:7ad9:2f22 with SMTP id 5b1f17b1804b1-4bb887853e1mr740066875e9.0.1796215978172;
        Wed, 02 Dec 2026 04:52:58 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb97e5356sm441538475e9.4.2026.12.02.04.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:52:57 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v2 6/9] monitor: Add PAwR HCI definitions
Date: Wed,  2 Dec 2026 13:52:38 +0100
Message-ID: <20261202125241.348452-7-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202125241.348452-1-rolandschober1968@gmail.com>
References: <20261202125241.348452-1-rolandschober1968@gmail.com>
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

