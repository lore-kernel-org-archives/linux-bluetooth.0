Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713533;
	b=1aztEUnbHgFdtTm++YbeCihrYYslzXFZORKOVpbgj4m9St9Ftr5PWOkJxH9Ee44iOyoi
	 V6duYBMTnt34wVlRYNybcpfs1Be4cGduxE7yv6ZioTuWPdLVh9MyY8HS39LtMZPU1zPg+
	 rmENAM8qdR/HMhjs+jeC3QZQ4lofxYW0UwW6ZFdZHGBl5FKFjj1eSCHS8zfRTTtm1sLXc
	 tdspoZYV0sU2rEBXNTh+2nrutxFNJf7Uc0aCXLklwS59NbrNIAkMuhIspPEF9V9VCZBrX
	 SnMxCqbOCzkbqiWc5sH9NFPzrylbgDSrtnS9DeUuL+fKWsfe9+X6XJG1vI6magXJN+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yXvWkbUIO3CNUvSUXtl9XFz6bSClRg0SEZoO6eP2Zvs=;
	b=iQNpNaJSXrFTX06TAA3ywPwR0RtaQO4wiOfaeUmQ1NDfyLzlHLSyXqCIn5UhftE57IBm
	 40NSZ5iuuf+4Nbvos4vFKVugy1gGn8Dls/UJTaoSoJz7dbyJX5VdLZkNsPOSYOoN0m9Jt
	 encGK2Xz0o6MVLpK5jhygQXMvGKqh71KznBwdaqGgPDazUfJpW16CS6WJSrVxctoH8sEQ
	 UJsXvPV444NVWfPBDG56Jcsk97gahUaft+iOmcGeFuCs0hRRBJMrGfCUFuMj03UHV4oUZ
	 18LyDDwUbuWiOmOZvbaxrYan6hy6fpatC5xmyjVOl86EKUxiva8OVVuSs5cMIQy/iIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nNyHmqdt;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A14F606A685
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 10:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A14F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nNyHmqdt
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdc0b9734bso4123475e9.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 02:38:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713531; x=1799318331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yXvWkbUIO3CNUvSUXtl9XFz6bSClRg0SEZoO6eP2Zvs=;
        b=nNyHmqdtKmW/s7ThI5hCSMtRPFjZmEO4P+UB2w8m473NkW93E6Kgm+yZLQWC7DvX5/
         Ca7GqnDWV9Jm/yzFJhlstS2yugiKKFbZmAtSJ4wP35gEdMsbR+cCC9fuPSeJzpYu2cYT
         IWGa9eb3y5YEEvfAMqLEFqQGTSjtuUnjJcfKNUHrQ9iO0scALUiFXZQExUOdGx5130Ec
         T+ywIhrx5YLd33bQIZgf2tNjzmfEUvivR0Sh0HCtAj/AUdJejYdaRHM4q+u+jxUdi4yh
         a+U4Fm9H68DQd4+stIuhw9XHQI/6nKETq8lIt3/T48OifC1LiPPr3xGK4PqmR4OmMJL6
         8FlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713531; x=1799318331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yXvWkbUIO3CNUvSUXtl9XFz6bSClRg0SEZoO6eP2Zvs=;
        b=EU7b4cYhDmY90hwHXaUiVQbNaK4EChgeX9Uj4s3/DaYqmncRgfop7/rXGnqV0bievN
         gpaYIO7FkD3vDF3Bv2XeILOmkkSoBDmXcpPrY9MkWTIdFFsrpxrii4K0vfeFntgIl6jH
         nH/3jPfCvQc08EvKbQpgdpsscHR73fGodPxd9JlL637NcO5ZBBNN9UcUF6LnKcQ0/nCi
         L706A1VhyhrNryGfUTcGHYNz0DBtHPMYLe55bqPETx6aWaV/MZBKC1GycgC+PH2W9FWc
         2ISgih/ZWQNZAA9yNFnL7qybZHyO3IKsiXb442kAKFZ/Gk0nLPW+qaBKFud0fYzw9YuZ
         rfKg==
X-Gm-Message-State: AB4q+uGMnv527dPNh/z8HmH2d/v1co55B7KMo+7gAv20MRHliHlhnbBG
	vnqALAgLkBj2Rq0uXMzla0wSZGQjwPPuk6faymkTAhKWzBvN6W/h3g7Q+eiimY7A
X-Gm-Gg: AZFdTZeFYDhHyWiu5Ddv875yY8eTw3LpKqWU86lBVgmTlDxal/TOoNAxMH3Q7RSyT9r
	7Y8vONEgxEmbqxKa4fJQ0pCJQrX94EJenmrYzizBmvVyVzYfsU4HzUbqRmapURqxsfwd1gbQ0y9
	lNzsI0kBavHrk85F1rwLu+6+2QHH7DUzrjbPbVjd8hlr4SGgDMMPxe0r5p5tKp334lrh7Cb2fUV
	z4Qm6gJF1EQlOO1Z+XbvVpUiFyxtyN2urEuoRRd5MpK8npNJLMOnqohEZkbJxrAnNW8Ot9ybS/X
	JycZ1o2q8/VnTW+ABuZHJavy4Gcbwh/feRd4fhMRUVFhWq0IxIrBd7QInqjdFl8P/m5WeUcHgKV
	CJytZWJUzmBRL2WbIJvbuGnuS0ygQRy4+CGSi1HmCKhP2As2Jx3Rk4E1o+OWX/8mzA+xXq20MDo
	fzm1eVmKn6D6c39MSi59ZfC1gXrM9aETRmb1vLUn0nUERZau93sLwNh99LqKCYnOfJiCACFYhx0
	z1fcgi+WWQhy7KYgUyM2/BwuQghxK9xxoOkSJ0gAoPOdONJGiznkNcMpJGqsb8hVQcNfXtwgk9y
	NBRy0tIi3RxP3bDpg4mJ1Sg+3K/g1ugzpcywPA2D7CnA2OjJMCsWvx33eph970sUwhqBLDXaqEs
	=
X-Received: by 2002:a05:600c:859a:b0:4bd:8f6a:97ed with SMTP id 5b1f17b1804b1-4bdcf808602mr327843065e9.0.1798713531457;
        Thu, 31 Dec 2026 02:38:51 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b38e:bf00:260d:f00f:b858:8c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm401134555e9.1.2026.12.31.02.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:38:51 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v2 01/10] monitor: Add PAwR HCI definitions
Date: Thu, 31 Dec 2026 11:38:30 +0100
Message-ID: <20261231103839.1924720-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231103839.1924720-1-rolandschober1968@gmail.com>
References: <20261231103839.1924720-1-rolandschober1968@gmail.com>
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
index 0e4746f06..f2fea4615 100644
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

