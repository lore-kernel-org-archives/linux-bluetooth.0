Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821013;
	b=MlmmPnal1KLHoGBPSmr94OJs4ZeQ6z6+EcEoPcM97kEuHmJPveoSGbZGs5u027MUQJAL
	 9wi64XOOJmVzXCbViUZrpwoqgEOVO6FudlOTlHEPcANKyaeIlObmOyrMnWddw45sgWJRH
	 xLRF/UPCJUnspwtins2HzmSBIikzwmE6B8yNm9OBlJo0MMT1fHxO/7ZSR655q9xgNkhAJ
	 MNUlcCmlW5Y6lfWLAtwm5HK+gIrbjVh+/suLYGl95HnXzWLpqyPDtnIRusp174igr1kUf
	 C+6GofdQxKnNozgvkX6VL6wcoIt+3C327iV0hp4dymgJpYJB6gNUsWVMyFTPapMp1ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3XpJVpJNOjqdPWC8gaK9OgyOya3yC08eihcM/BQj6C8=;
	b=WpBOLQdLX0oXDhUeInPypDAgAlqaU7/SQXEk0KS3SXknsUKK+ZJakIXzCVOo/zBFyq4k
	 xRCTgPlVb66bJYKllBX2+obsbkbtOv2GXYfMfAy7htC49lq9OpPemumF4mPPoaUvgDFYK
	 VcduJ90Xaqa3djYKJOW3c8fElAd6GdvJx1joef0IsyX01dH92o+Khbzr2zKh4eDdwDTFP
	 tm803AqNR8Ba56wcH2HQw2AJnV+KX1lsRNHafWhE+ftQ/ZHxhd5Pukz20Gw3l2qJ59D32
	 pTFJBRfGhujzoKvyaUuWqbFhbntR88sxPAiXbiFKMkPB/l27msFP3yLr+m9if/H6Gow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M6mm1xkH;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F49606A336
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 12:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8F49606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M6mm1xkH
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48df3912dd2so118422f8f.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 04:56:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796821011; x=1797425811; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3XpJVpJNOjqdPWC8gaK9OgyOya3yC08eihcM/BQj6C8=;
        b=M6mm1xkHwhvdHIEuKJMFh/kbHbDjc7XDbZ89xG8M/1DhmB3CbC6kb1g2ykeNYAn1OR
         g6HkzgpdqNISmt+PMu5oPVQdWgiAw3rctUnXDgVUD22G6zxbN1uWPyqTvfFESZQM1faf
         BMpyi0U8S/UD/vvbm2bbbB4hjSA3I/R1dqFd3jeA7KlXBr5o+JQ689n1Q5gCRbLDDxNR
         Dk4Pjr+9ZPShdrlDG++nya759t30w8MTAAbNCgVHNuZS8YQjtwBOqsfsmvdPbtddTdwg
         FJVF5p+c923lOOGwJLuPvHoJFS54pWa26LE24jT33Z77PK7x4sC8IuCoBDkwMop+E4Y1
         d6aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821011; x=1797425811;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3XpJVpJNOjqdPWC8gaK9OgyOya3yC08eihcM/BQj6C8=;
        b=AQ1xoRMNcmsBf2TXrWrEGT747K+7j882UTIseixdMZSO5rUjuEf8lhfiblN3mUtKZu
         bvdW2kEPXaxEv6XWnFNKgvIgFMeCvg1KwWX5O+KRB8qZCiVtr6Ow2QHj3p5CIJZwoFm2
         pZ9p8xp4E7edBI393z90/IR/V00xREuTECYrwBUAiuyCxbPgnQ4r6QbgwZHxlir7SPDA
         fzwguLxZC5BzirSHBPpBFInC3dlfi2F3IXa0OjrwNCsqCyclsbTbe3CHLK5TvWQo7A6L
         4FyZXkA8Q4/qVcqKBTknxKAcrrMX8njjzMChuAiVEjy3ulBexe5TFBAFRwiP2JvxURjb
         2Ekg==
X-Gm-Message-State: AB4q+uEWq4zzkLog06DtKvsMpIrd4LNkMrj5qdNgAci/3fHpVovKi/60
	UIqtHd5QIVe48ogY3LBsEhqkqMPOe+wtBi7TZ0HlvchDi4EVNwpGgBeHRD3gtg8X+sJIPg==
X-Gm-Gg: AZFdTZe4BbZdAnt18WitYbBZd9L4VRRkVU7m0Lt2QXrM69wuasN8r4ffAqMmNBmoOpj
	NWNI/3mYhD/EaqM+htTccv/176HU3azBzPsFYBUI5WR/BxUyZl62qyEbuCA/+sloHNgB/tb5UvP
	3nsCGY3JqYzIRuCkqSmt656ulUUiCqwe9k76Eh7OX8WWmC6+vjE3a7xsg15L3072GRZm0OaiLNT
	i5P+QsOWidyQThNRyrr4sqDXO5o7WwubQ1Acq1TkX8XIcvcxUymc+q9/e99+kcCcMzCQGi0r4gi
	Xmk+ejaGEZsuNK75ARJzQLznefVKQGL09kprSuAgtf77vuQAeLOdFrMoCggZZwOWscxDzBIVKKc
	JlAfPbrPJ8ZpmoBDGqo5S1Lh851gwQuYEYdSLtHhAFNAy8tYXFmIxj6XaZvqbPMp6hhnhXcDvf3
	CCNd+ueS+p9cszE4VOGHQDRWO1LMm+RCK2rjxD05O35dhnAusu7nOZPjbhWkoylqtv64ZaG54lI
	18RS4CF2ooAw2QNaoIIky5894kJ3uiyZcn0mZ7lS8jT6IuVZz3iM1g1ImAGOaQyiZysV+kAHBHC
	uwaY8futv0tbQDCfzHLgci2O84oPxJ6XUAjULmEqCs/bGOEzUifx
X-Received: by 2002:a05:6000:4558:b0:4e0:f861:2ad2 with SMTP id ffacd0b85a97d-4e0f8706e79mr1440739f8f.4.1796821011072;
        Wed, 09 Dec 2026 04:56:51 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c22:9fef:ea71:3360:4de9:2d77])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6575952f8f.54.2026.12.09.04.56.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:56:50 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v8 07/14] monitor: Add PAwR HCI definitions
Date: Wed,  9 Dec 2026 13:56:24 +0100
Message-ID: <20261209125631.602766-8-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209125631.602766-1-rolandschober1968@gmail.com>
References: <20261209125631.602766-1-rolandschober1968@gmail.com>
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

