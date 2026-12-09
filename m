Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807106;
	b=UkQoUyTjfMaONk2vkwjy+ZZ26nsLOucLA5mE3gSu5ZEeYuvHvsA13rSihW7ZNGHSp2yI
	 yKxE3cXd+wYVOSCKe2KhbHTLERMBcvYD9uwTLUBglfna1Ij8emByY2mTWtkF5LD250+lF
	 ibzW1gW1GYT78BXwK9GTTwTfhikyFIus+KcSAmHKTnCQZFvkyHNQK9mVy4FWNrDKqoGXQ
	 Fkk5/F2pKLmcd9dbkIlv4xbrzRlAHkEh/wz+zSOXSgUhFDRV++Hf1Ycil938OL9eQocp8
	 GW1WhCWvEj785q9xVJBTuyI4aWe+9/VrYqBI9WMq1j0oV8zqPme9LPjqpgjD5UCde5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3XpJVpJNOjqdPWC8gaK9OgyOya3yC08eihcM/BQj6C8=;
	b=2V04AtsFtUwJ/vfJeETHwlIT5c3qx8RoMEK99jbYmUQ0r4YrMvsjT/B2GN6Ti2HbJYGf
	 C79F3C+ETOKdZQ0o79YhmvSbp0AqGLopf81eqjwwyq4t8yvSehYooPZR45ijsrIpnfHO7
	 4Z1zHrZSBzfXcPn6UKFBHCb6//MnESUivnEMRzs12+o6GkxXthHEI2/kmlWx51sBSzWT2
	 nOG+0CpzuGSn1fkH8r2HxjGtUA/ws2wE0tEEVJl/nd/gyXttRIgKZWo2zvIePssjg2IGj
	 zggKo3NJCfmR22uktab2PMhA754bFf5svR2M9LW+sPIC+raVaTfOdhkNPHZiJlWUWdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fv5n6/3H";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6862F606A33F
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 09:05:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6862F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fv5n6/3H
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-490b7266f7bso89109f8f.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 01:05:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807105; x=1797411905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3XpJVpJNOjqdPWC8gaK9OgyOya3yC08eihcM/BQj6C8=;
        b=fv5n6/3Hh+FZJd19D6SplXo11WE+dA7jSuLFBAd6NOTVGs8D0i+AJicBEHUB5FbUw9
         xHnELJjlk4ED0HCxm6Dx3gsgSMnKtWWWRMCTrWeh+l2Tez25/C0iNFs8fWJERn1edAEm
         0k9ZJaFbck9fB1KRrRfRQ7bUftWoe3QcjStMQ1qoOUwL0FOG55U/kfBnR4Ki+Yfm8XPL
         42nt3i2VTGQXE71l0Z329/dg2vox+zaiXTMfhF1adFc0GovhcK7noeSh0fVSm+/b8VnS
         7o7YuibeT0zeZD/hJWXh5rrbzaQ8yl94Ix1M749dPFFo5Ay2USD0m9uoyTdzv7JdlU4R
         XwsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807105; x=1797411905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3XpJVpJNOjqdPWC8gaK9OgyOya3yC08eihcM/BQj6C8=;
        b=xwlrQhAcI84KyVYncYzRyW4a6kwDJ0fkQyntQSGh1xhAEnUlcUv2CSuvsPloPhOSst
         gj1JRgez06v0j+BuvoQxy98ODQ47aT1xn+b92UYWnLJKY56ZVdBcNaOgw7v3x2MedNrM
         Ike8XJ2x/PWsSAKBdL7oh4iI+g30DP6MjiefqpKDz2K0ibexjGk9IGFrsXlpsiGnL0iU
         jQ5wpBdVS1Z2fM4JQVntKLy8Tb3EFbGVZPk5f3B6V8qA2Yrm/PlZDFxhPfpyZZ7aEiCU
         9sLpyNbUqS4h4lgJd+C1WXSEex8ymkbSvFKbKd96B8I0vKm1zSnbdSfy4sI59Ssdcb2J
         vzHA==
X-Gm-Message-State: AB4q+uGdKabnE+MLJx/KQDvHYLCVq4VOYZa62M2sJSWaPeHp3GErIEhi
	GUnG9LhMMH+lvjliDCad1jTrS2b1/SkzgPxlq9gUdyyoe1ur5m8e5qfYGthEJEjSpQ4=
X-Gm-Gg: AZFdTZcPwNFp1lf9ERMMSfSP2fhxhF1vOwgm4qGpvhPhhRpLyBPUpG+zLSqSBKan7oY
	Vxvoz/rlaQB8kn7BMeGKWOK2v5PW8xXX5VE8dISu7EfrV3qBty93EpJMZAzVVz/S0TBT0LtgSv5
	rkVSdmWZE3anbmofXN+YO3LUBJWeRFwAo9JWzhR14CplxatzZVQ69iC8lyk8kQPuX5EU7Q4Qs8w
	zS5nktpbpch6zWqEmurIJTunBYFJV3VCJAd4nV+T8TkzKYqjMuq5QntVok7GSwITolM75LYvcTp
	uAfGEvsvV8uCHGr64x/OumRdzxG8eUDutStmXh6K08y9SwlNSXQHSaaFQTwxk5OxTNBQip4UKaW
	u2bGaqXGYsPaphYGXO8wAAD/65YLiAvwHnyEbO0PbDyU7fYNiXqsHzZ1JEdL3tTXtMFq+hFobiX
	kBfKJWv0wDO4p0tQiJft/Xix5IuN0R86CiVI2hgoNO/t8C6PRaoY4a5AsEjFTrSwffDA2Xgyw1B
	z00HS6YP3lECMSiROS+s3VETDM1maMo0BrcL5CEJNsjT/l0oInnA99YaRzyKdtd0ZzeqpDtHj/Z
	o1RMhmNslIjnPcSq9BGAZTbJzrZ6y1eFYbs=
X-Received: by 2002:a05:6000:4558:b0:4e0:f861:2ad2 with SMTP id ffacd0b85a97d-4e0f8706e79mr684697f8f.4.1796807104807;
        Wed, 09 Dec 2026 01:05:04 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm4719519f8f.28.2026.12.09.01.05.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:05:04 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v6 07/14] monitor: Add PAwR HCI definitions
Date: Wed,  9 Dec 2026 10:04:42 +0100
Message-ID: <20261209090449.175073-8-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209090449.175073-1-rolandschober1968@gmail.com>
References: <20261209090449.175073-1-rolandschober1968@gmail.com>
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

