Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652833;
	b=0R+h5iK0XxqeNVZNAoYyaqyj+N/XoeOs7ecrWUsuP6k12mlJ33DQ/QV0twiz5sckyHiF
	 H0ugqV6DsuXBR0fOZ6Ytjj1rBQKtzufhkJRt/eEN6yN6x54WksciIU8ywNXSWaoDTntpY
	 7js/Ax4wUQHPyYHpHVE/N68gDqgBScYYulOsN+3ryiJR0mZAKTCFel+WExbNt9vACqzg+
	 Lui+0xCvAfP6Nb/1nNSi05yQw1UwMgT8kyaATS1pUgcZ5jH2Er2+qHiZ7AuoyA2MOeJM1
	 zCWVij02XJqvt5QamIWB2VJ6+ISRdxRHm10mD2fSlRG0H2RS6MHMkw/w0UQI4+Ov45Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3XpJVpJNOjqdPWC8gaK9OgyOya3yC08eihcM/BQj6C8=;
	b=SKIY4p97l2Jxu65RhkFIaB0X1VmrLhaHC7mgG3kVOvKk7YT0ZYLayWlu5bynkU8BkJ/P
	 0lhZRyKlaar/b+A/sYFYARF4lUpDd/0YQMSlTapqRlsptXCyVLPs+y61zfAqfYmvNLACI
	 5gzvkYsxXEwujesaJjeuomOG0xsfgkmr1+zvkiBRw8/LEghn/VXcVJMrmIxGh2boLPUgY
	 0E2s9xyxPgbsVlLH6MawpNbXDMH5zAXcbE4RUwAYNmZiZrzhLq3yg8O3RpnyDq4CJeZPV
	 w3GaZxv3OaEOSZOWeMvCA416t4qE7miWPOWIs/SkIl94LHUa+lsSbyMqDk6B0G/U5CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DsAK2e/M";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0115A606A324
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 14:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0115A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsAK2e/M
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-49355a50d11so172216f8f.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 06:13:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652831; x=1797257631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3XpJVpJNOjqdPWC8gaK9OgyOya3yC08eihcM/BQj6C8=;
        b=DsAK2e/Mt8K807Gfa6+AQWDUe2e7XZlTWeaxNwoNTi77YU0hPFrevw40c0EvR7HzIq
         U8mXQ/YD4zggSum9gc2H9co7MjdO4Nt+L5gf2eXHqC6FTh791u97/npO3I9Av4i7p6L5
         fGaTu9OWGGZCDGqBimhM2Er8vlB3hPB+NM3f4kO2vWN4EKCPi6rkaNvbW1mzXeqBeN2E
         3O//MFF2u96BsEupc+3DGmd/nlPCBqeEC098cLEUyNqnAKMKe9RfZW+MVMlslTEdZTmS
         69pmQSgOVvpnOD88cAC7QmjV5XgdaqH8xaepodKUm+KJ10uouGD70Jgee64hsFBfBN9J
         sIdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652831; x=1797257631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3XpJVpJNOjqdPWC8gaK9OgyOya3yC08eihcM/BQj6C8=;
        b=tE7/5qqFdSB4pgKpT2JuwOosL0XRED04eeNKYkbUhKsJl6NsJWEMTJheyEPu0vlsIV
         vUXtpJjgNv03Txnc0Gww1VwkJN0piEjtLIp/eFnDzncca5nZliHSi34T2FteeKWIyM2R
         Czd7/ws4O4IujJnISuLp/81PS+d85i4exL/M9TTxPKT5EcJqRrjeQ6imq10V1YtFROvA
         RrhC4ExHpPvVxnlcJM4Qs+hPjyDg3RyPCbxin+c0zzyjCGzNiTHZn6FmAdc0vOUsbH/z
         GgMRRK1RYrYrk7rmRsNdHqfh+9PAKZLnpUMCKHG8adUHG5ssNNypLuYSUAr/MLuXWJvb
         qeAg==
X-Gm-Message-State: APuU4Z92KXxPSFiIexTjU85lOPBavsmB337jSsGWm5KhHCZpaERY2ovV
	DTJDu13cUceTD5UiYgQ5E48jYrkuccADH8YLVSaXt9N8sdN8eU77lYge8GUi8gcA
X-Gm-Gg: AZFdTZeWDxByLfAFaFxSekyPB85tPGBQ3ooy5Q3goMAXFpSnSM/Ptcl/+ZuX6Eo0N/D
	LMMfva8fbdHvuXaItKtyp6dUg5VIxk2eq68UHpkvgxB79B50v2ow4iaULVFUEfJyz+Jp1sjwSLB
	NhJmtOt7ivuzy1d5aQOF8lqZ9nKY+4kgPxuXEn7KGaXIGo12kov0O7vePfajP1Ec9uwNneVf4Rw
	nONKrKGKbqQhR/ka5+OWj4McThibgrHlU7Lv6R9UNDVlCMqMIOdHI+nf91P9bz5UDjmgKkDNWA7
	kCXHPCViqoMCn0lQpZ+NBkhyy3/LCtWumcWq/zw087qf6BsvkO0VA7PS/l4lyoa69BNB8Rv1zyf
	AtCGb5zG2OW7fQsvtR7B4NgsigyNUhEpjvhqWH1TKulh2cIYNnbCDmFsSVywvf571rs34B26aAd
	eMJCuMtrmj3gU0AeXVnhRytGRlyEURxaT93bbk2vgn3kwltulJknphDJoGjXMgy5T03I5UXEWcs
	C9q8g4bR8WzkVDKWMAx2pFbnr5cO1vytGmZKq2lpAdNE3tGe+IGkqD4r8gYOAvGPOhCcVYtmQ5a
	AX4E8KAb4iABI/PFo9H4otEcE+yHTjJDu36lxwJR5pTm6qM1Ng==
X-Received: by 2002:a05:600c:3f18:b0:4bb:bf7e:e264 with SMTP id 5b1f17b1804b1-4bbf10a980fmr150993025e9.2.1796652831406;
        Mon, 07 Dec 2026 06:13:51 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3a9:da00:24e5:3777:bcfb:6457])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm299174495e9.2.2026.12.07.06.13.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:13:51 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v4 07/12] monitor: Add PAwR HCI definitions
Date: Mon,  7 Dec 2026 15:13:26 +0100
Message-ID: <20261207141331.389383-8-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207141331.389383-1-rolandschober1968@gmail.com>
References: <20261207141331.389383-1-rolandschober1968@gmail.com>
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

