Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215978;
	b=JulOIhRS1hfcUQzgQiMOnzVtnaqUVL32q4/Ybnglp9fsaPTfSStJtT0oDBC1VRir6+mT
	 YTba/c9FNiPBsOcgozdQMjs0c6dM2ZWuRqxNu4rmbvCK7AxgakYo2xdXBLa7vj7kK9b+P
	 VAO+D9G7upRctMch1hUzoC3Nz1K+Jnn45+aY2tKDn3e2P/AKHgGxwKQb4Pv7ufrJPggJ0
	 GYWGssjGBirfPt1srq4Cp2ipxw9wGmAtmLVpia5233W2b1jtqNEPNnJoWRqS/5R0valxM
	 uHUSreBbac+a2vemN6eciOV3OotbcLIO6+Xg3QTSOIDIt92I4mlBkRlB0JldS2QIV/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kubRkhm0m/C509e3jFutg79S8V4q3DZ3veA8BC3VikM=;
	b=JuTyeqKhXozLaNmvkAW1SMY9sCUEwj1iUNPn2ihgZgA6ewmQETE+zaxtUplTubSXRYoz
	 EFuRq3x+MIWD3mUbs1rGwCqoEBeWxpdlkB/UwQgobExg0tFEgsZfh7ReUW6MgZVWkbmPK
	 fDC8BVc0f6XhfzP+JIO+24CT++oJHXMcvYbKXwcGzgT073Kc3ejzpqkGpPXf0VoRaETGG
	 s3yBO8st5xKsihWFHlVzlKFMgsKOm8egSdZ4NuynIWHzJq750pK0FPMj1wYC2WwWM0QXN
	 2CwJv0opN98S2WE4Z4ClIbYURBnWdv9LTY59ybwNpWVMnBusKW+gKVA5yujW4klQt7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qk5VJKId;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1257606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 12:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1257606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qk5VJKId
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso29657755e9.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 04:52:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796215976; x=1796820776; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kubRkhm0m/C509e3jFutg79S8V4q3DZ3veA8BC3VikM=;
        b=qk5VJKId3thKcqpz4wHGqySh7Cwz6zAVq6sXHUHxN6wH9FnW5cP18J6SwBr8BbzXCk
         294lEUn735UocGg20ZauAKvtGQm1ZxwL1By3ddgPVvtVmrBCnzLc42DYl8DYXK8E7A6n
         Bax0m7d/OcdTY+XmToWmcyeI8+qQRsODW7kXzS42G2g/3K60fMbj/wlM/t+146IzUX6T
         torAd80go2N2uu7WpKt69gzyxZq73+2H6r3ubyV/p3dsM3lQ6oZlvRlUnzBZvR+C6ZxD
         wWtQsdhJl8jpfW+Zfc4cfYpG0SGpGu3BJBK1XHdoNGEFxlQWMQ5rPGvypACcFzCY0Q7J
         fu5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215976; x=1796820776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kubRkhm0m/C509e3jFutg79S8V4q3DZ3veA8BC3VikM=;
        b=jcLmn5nh2+v1XNYrUwDb0daBYMd/r/VjiWuDjg+2WhJTAxZ7FFwL+8qP9lbBroLrM9
         5xpzMy0X4YiGky1NQ7xdh/4RfVfsbccj+VlZkeR2QUqQyt79v9wnfkj2/9mC3nO8bYbT
         ORbTu8kZQzYiq4HUXjlimzUTZFklemWopNbZFz+ZKzpDyhnXO7TPVLHC6ak146fHQErE
         IlnIpcB7JNXSf/tHghFthDFnjQRlv6fyj1n7sd9OORVxNP8I7F9dzUKB1uIdQpXd/GhN
         /kYpRZyQ6MVMOP+SBQdpt6q6X5C0c7QUcVYqXM8kR5ziqjONwvE+E90A173DdtuKMiDg
         0L+w==
X-Gm-Message-State: APuU4Z9Hx4zDXfaZdAlFQQ1NiFeob3Nr/DLKLaKuXtfTkbIULewqCJ3l
	/p6URK9vd7rvU1au100Lb1eSwH62vL/kHntmyZoUW+pex/921hmaaiWLgdfitTlc
X-Gm-Gg: AZFdTZeT3LJOrHllrgb56dhGl7nrZ4MrMxMM7m2ZOps27HiDS77zdcPGr0hxVj5FRj4
	/POKFPd9d5kRNwRUu8OkOneGWtXgR29uoiWh5v3uqXdQzZQFpxAQGeIkJi/V3zyCpaS0nuOFclS
	ndxVF0r7Rcr1BlZ3zzZsYbg82pwFxrbfoXYijFumxX/4MFhCUi/7xXi/BSzGZ6re5eKpGu4t0x0
	14dOIXwUJNQMl3xHeXM2I7JRUSTcrk/IXdEETKXuLjpbf4YEJLxrzBpiL7sQV1/UxYssEi+JMq2
	rpCDP94Gv3atGolLFzLVP8ZKd00fSFOHkkV7Y0ZXq/pQ7EcS/lKmoljCdf+aAGI2o7Sy0vJoESM
	bTovCUPxYmjq7OD888yxwrmRb3LcLZB/B2YJ4HnJS3K4B98/OpuUjaLrghDuvhr3MxnZiiorVMa
	cG6bX4TpPmXW/iwffIarLifQdd2KzkDHovjETpLL89hDgb4y1wd7PLzdUB8gFw/C0xfj9Liqn3X
	TjiVJLde3ji0lLGPccFm+4PA+dlf0kPwtDTFjWW8tQYajC4BPkH1JTQo9pZD+Xaycg6lkWSS+8n
	6F8+kjaLnoCsxD9w83zAE5LG3y2cYaOP0UQ=
X-Received: by 2002:a05:600c:34c5:b0:4bb:bf7e:e264 with SMTP id 5b1f17b1804b1-4bbbf7ee3c5mr252673825e9.2.1796215976111;
        Wed, 02 Dec 2026 04:52:56 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb97e5356sm441538475e9.4.2026.12.02.04.52.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:52:55 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v2 2/9] lib/mgmt: Add periodic advertising and PAwR definitions
Date: Wed,  2 Dec 2026 13:52:34 +0100
Message-ID: <20261202125241.348452-3-rolandschober1968@gmail.com>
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

Add the MGMT commands and events for periodic advertising and Periodic
Advertising with Responses (PAwR):

 - Add Periodic Advertising Parameters (0x005d)
 - Add Periodic Advertising Data (0x005e)
 - Set Periodic Advertising Subevent Data (0x005f)
 - Periodic Advertising Subevent Data Request event (0x0035)
 - Periodic Advertising Response Report event (0x0036)

Assisted-by: Claude:claude-fable-5-2
---
 lib/bluetooth/mgmt.h | 74 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)

diff --git a/lib/bluetooth/mgmt.h b/lib/bluetooth/mgmt.h
index af71be828..450d20afb 100644
--- a/lib/bluetooth/mgmt.h
+++ b/lib/bluetooth/mgmt.h
@@ -838,6 +838,49 @@ struct mgmt_cp_load_conn_subrate {
 	struct mgmt_conn_subrate params[];
 } __packed;
 
+#define MGMT_OP_ADD_PERIODIC_ADV_PARAMS	0x005D
+struct mgmt_cp_add_periodic_adv_params {
+	uint8_t  instance;
+	uint16_t min_interval;
+	uint16_t max_interval;
+	uint8_t  num_subevents;
+	uint8_t  subevent_interval;
+	uint8_t  response_slot_delay;
+	uint8_t  response_slot_spacing;
+	uint8_t  num_response_slots;
+} __packed;
+struct mgmt_rp_add_periodic_adv_params {
+	uint8_t  instance;
+} __packed;
+
+#define MGMT_OP_ADD_PERIODIC_ADV_DATA	0x005E
+struct mgmt_cp_add_periodic_adv_data {
+	uint8_t  instance;
+	uint8_t  data_len;
+	uint8_t  data[];
+} __packed;
+struct mgmt_rp_add_periodic_adv_data {
+	uint8_t  instance;
+} __packed;
+
+struct mgmt_pa_subevent_data {
+	uint8_t  subevent;
+	uint8_t  response_slot_start;
+	uint8_t  response_slot_count;
+	uint8_t  data_len;
+	uint8_t  data[];
+} __packed;
+
+#define MGMT_OP_SET_PA_SUBEVENT_DATA	0x005F
+struct mgmt_cp_set_pa_subevent_data {
+	uint8_t  instance;
+	uint8_t  num_subevents;
+	uint8_t  subevents[];
+} __packed;
+struct mgmt_rp_set_pa_subevent_data {
+	uint8_t  instance;
+} __packed;
+
 #define MGMT_EV_CMD_COMPLETE		0x0001
 struct mgmt_ev_cmd_complete {
 	uint16_t opcode;
@@ -1156,6 +1199,32 @@ struct mgmt_ev_security_level_changed {
 	uint8_t	tlv_data[];
 } __packed;
 
+#define MGMT_EV_PA_SUBEVENT_DATA_REQUEST	0x0035
+struct mgmt_ev_pa_subevent_data_request {
+	uint8_t  instance;
+	uint8_t  subevent_start;
+	uint8_t  subevent_data_count;
+} __packed;
+
+struct mgmt_pa_response {
+	int8_t   tx_power;
+	int8_t   rssi;
+	uint8_t  cte_type;
+	uint8_t  response_slot;
+	uint8_t  data_status;
+	uint8_t  data_len;
+	uint8_t  data[];
+} __packed;
+
+#define MGMT_EV_PA_RESPONSE_REPORT		0x0036
+struct mgmt_ev_pa_response_report {
+	uint8_t  instance;
+	uint8_t  subevent;
+	uint8_t  tx_status;
+	uint8_t  num_responses;
+	uint8_t  responses[];
+} __packed;
+
 static const char *mgmt_op[] = {
 	"<0x0000>",
 	"Read Version",
@@ -1250,6 +1319,9 @@ static const char *mgmt_op[] = {
 	"Mesh Send Cancel",
 	"HCI Cmd Sync",
 	"Load Connection Subrate",
+	"Add Periodic Advertising Parameters",
+	"Add Periodic Advertising Data",
+	"Set Periodic Advertising Subevent Data",
 };
 
 static const char *mgmt_ev[] = {
@@ -1306,6 +1378,8 @@ static const char *mgmt_ev[] = {
 	"Mesh Packet Complete",
 	"Connection Subrate",
 	"Security Level Changed",
+	"Periodic Advertising Subevent Data Request",
+	"Periodic Advertising Response Report",
 };
 
 static const char *mgmt_status[] = {
-- 
2.47.3

