Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632472;
	b=257s+K2O7uBSakyKW3cKyFjeDuFDrhWdN97WguFngThanUzyTUA1Y9tawuCxKCB3uDyt
	 wZRQFN3yPqQpmtQ9fHVNGghZPQSU+ZioBcnzySq/+vz+/+o0cZj8HNnFjH1qE3gJi1b/q
	 LTgpJT4SAQhc1D0JF/8QXnnaiSpuP4pl4yujNasu1k2TRPWCykqUeIIOvfcd2grwxAIBQ
	 RnjrExPKhDXdgKeyUt/ZlYy7B0+8CGCXeL+OmFoPTGBsSnY//SohH/Y9nRZcqHpBfp2rV
	 E2eiaGjqhY6Ep/G6qsCvKGcj7LdeY2FMuWFefF5v1XdYGIKhPwfXimqiPpztZ94sGgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yXvWkbUIO3CNUvSUXtl9XFz6bSClRg0SEZoO6eP2Zvs=;
	b=5IG+okDvqKkYIX0X7TVngiIiASWpJxTzGw+/v7ipWJJZCp4o+4osAVM+8JkW3ZWtAKuu
	 DR2AHBikEEqQJJkSQseiahZu3i3MsfiCoxbc0vfEzS0EfMqKWljxoX6IKSPj5+OtKAaur
	 4yIJPlfNFqc683G7G7IKT1yQgeaf9jX/H3rXZ+R9KK75JgpE28Ma9rQNe046uLtQ6dPtf
	 wOIQlDuLvVoS8w0VsFn0IQAR3NLsnKgHfTSzhH80xkkP3NNq/OpazZmlNtNs9N9M4a0j+
	 HJn9sj3FBKg08bSjGSWpHpSb7NH7fFIQq4PfIzP5Eq4PxJZMRy79k7enRhCikU07r8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tmY+ZwSd;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDA4606A335
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 12:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFDA4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tmY+ZwSd
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bf45a5ff7aso373085e9.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 04:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798632470; x=1799237270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yXvWkbUIO3CNUvSUXtl9XFz6bSClRg0SEZoO6eP2Zvs=;
        b=tmY+ZwSdQXZXCX1fqhs8AUjtLiDaaSXxB+yZ2hm2WMOnzALC3D/2XgKABNOAxiyFOF
         kkJLyBvDDyJCFxDV69M6w3oy52RTMakb9PDbL8FkLefhHDHS6JhrDuOG1Io1p0AFniUF
         jETKYqLcMXbH+X04pUimsK8cdeOe8EtAvpgfPNfqMzGfMtAkfJdQKMwCuP0uu8m2WR5W
         wbiNzf0j1JVuKgGU1UysaBBn+uCmfMqyE76JE2q5MZeACHKy+QH+ICrqCOVICc12lnY3
         p9K2YEMZS/9loZ7kQsow/CGh/pyk/xHOklrTMDN/QCBnEICcsw/lCrCSXhBDnurflE/W
         85hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632470; x=1799237270;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yXvWkbUIO3CNUvSUXtl9XFz6bSClRg0SEZoO6eP2Zvs=;
        b=SRF3xywVyWcsYSZaco9bZBwifLs6iPcdQttFscHFzW92A22qadX21/lnWipgjiF2OX
         861zFSJQGlu7wZE1BH/bKIBxTG6jboX3dLsPWFEOM1mSqUY2mLbOU60dsS0XLsuyc6/X
         eq4nFRDymV2ax47zE4UFxEuOTkjBun9xOuf4ccmSW8aznnMGm/hV48DR1MO7wE5KYJeV
         9IvbLfmxGYZevQ4pzcHaiqlt/Ul7WHQPh9gn+/tkOdtflznuH1JHIiHfZiQTG0JaPXQo
         iGJP28EKnzSGvsHTYjzwpNIn13Ur9LPhIkpJFgDUs9pZ9sdD+IWdVye7u8AnvSluSxj9
         BhXQ==
X-Gm-Message-State: AB4q+uHcLWg8VcYIa8S9q4eUDvp+6KJDI6kpN8+rdAAuCexFoslJ3KAy
	lIt+NUAq/K4E0JOdk5wyZI63Nra+C4d+vOKlKp0n34a21QB0AeZq1bmqNN1rSw==
X-Gm-Gg: AZFdTZfNNClKL9ZT0upbAgM8Np4gUQ5N3Uu1aWX1DBGIE96aYjmq7m105yBnvNJWeOu
	vpfQjhunNDfIJ0xzE5a6B1vvp/E+dF8zEhBl4bUNLil/FzqfZRfoRRgHG9dHCAbLzstNdqUjouS
	nsslraNiVrQctfIWK+D57LcEhpCcj9n5X9uS+R6M5gaT2rCnsKk9v+Aliqjbmt8RcDsxvfiwRQV
	Z5GCogk8vHphnAdeQLbpLp9arnKzySdIUtNJWRjZzZYAnzMJz9WXTX8GbiwSXKu/i+53nnSIFo5
	RP40I5LVDES6DYR0BqZz0zd4RxvwNMc7+j4GOEiYUfPa7Fe7xqUDfTC+86vFeXNSUXfsuk7nCAE
	yh83roCjFWPpOh7AK6aKN5cLVoB8kZmUisy/eNNIWjw8zEbHOJ5a+pFd0/PExnMt4fuhpvmOdaQ
	LoNXHdjQruCuOU2TSGX3OiWmoGbKH1w652ZKrTarZcqJLkQ7phiuRvlOR74/ANQ8QWYzbGZiy8c
	MuGUvodmgbclNmxICj1tIX4S4oOHc0ooKCizyErl6/2DQTfbryWPlzgQ3jPsh10MmlsnZqz8zZZ
	a6slQR7pMFKRcYM29a7UY4ZFlFUObjDaF46/ZadW2UUe20oz9l4a2VBAe/am6KKOlS5HX9MBHH6
	RHvotDkH8Xu0xClkQTqFx
X-Received: by 2002:a5d:5d0d:0:b0:4f1:4171:251 with SMTP id ffacd0b85a97d-4f141710428mr36153464f8f.6.1798632470086;
        Wed, 30 Dec 2026 04:07:50 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3bc:7f00:2919:6681:3446:5e6e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm50194183f8f.41.2026.12.30.04.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:07:49 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ 01/10] monitor: Add PAwR HCI definitions
Date: Wed, 30 Dec 2026 13:07:28 +0100
Message-ID: <20261230120737.1566024-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230120737.1566024-1-rolandschober1968@gmail.com>
References: <20261230120737.1566024-1-rolandschober1968@gmail.com>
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

