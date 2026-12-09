Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816533;
	b=ZHFwFS4Pjf+Nvm15NiSCPq02wcGfu8PrA/X3xrbQji/FP80KEYB3fU6wvmBSE5u0eEpV
	 Gs8oSwgw9WzCdw5fmfKut6WB3gvKofD1VuR3vSELoefpYoUcnQbzbS84hUAYpB7JhXNTq
	 F4f6XxCeENPcuswqni4mQERrXh3l5EndWGa4LwvIk0779fPhz8/K/eX4JYs6LVCld8+Qj
	 sg+ahSrCxiUejptpqu8Se2K+ecH1ie97pvPDIqj374Bs6YRYcq+k/usGhLCppKgH1B9kA
	 3xcxgYmCSIxAQdkUU0kfdLYhQ/6GtNrwMB8BNe4T4H6/UPN6xBSY07UzijXu/591XbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kubRkhm0m/C509e3jFutg79S8V4q3DZ3veA8BC3VikM=;
	b=W/DnyjwnWX+jCs1hKPKUPA6Rsxw6Kn7dPyyllkwjwWLYUNg/aPMcnA39zK59BgDlhYKz
	 3IGRU6q0n65ePItAKLEMLussX429phRS3NPoMMZJu+NQxZK5fLifgbEsdJSIokwx9Czl/
	 n0Nh7S/YUtAhx0mRXgeaOSMys/4LfUFM+lOQ+iMJwY021zlAOIDkERTrBCAVjoSjtriWe
	 EFmJg2Ob3ZbfrSK1m+7oubW4wuV1c4yEuPLink9zKFrcZ2P0+gwKDRVo+f1ugN/gZv9Ka
	 Qp8LZCvKVo8GefWDsaUrOZoSdH86tp3VBG+UgMUJUSVW8rU4/NwS8s0eDxO+CgQuEBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gY/jTica";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32927606A33A
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 11:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32927606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gY/jTica
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4af52002471so544665e9.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 03:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816531; x=1797421331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kubRkhm0m/C509e3jFutg79S8V4q3DZ3veA8BC3VikM=;
        b=gY/jTica2Hc9SNu3FRR+3/854vXVztBzGhMCDPwdgNyTmXJuECdcGJ4jVLx744Ij0S
         R1tcV6G7L9Dr3ruMkkctosrNlJIGwVURxEWPxEjt7du5/swR4DII8MvAakSQ0FIy3Sqz
         mZnjX/cUmaVNy9OrjuZ+NIYFnvJ+jdK6179r+UJNvIp96fQDvtdcXCs9tFuGZD6wiYMY
         O/B5HpQ4XLrgGBn2sxtQEXkdncQlWQXhXddeljHe7rcHSwi2/SdhYpJh3QcCWsidEf0p
         HDRnEoiSXFmIKFmjh2KhKYWgMfQUzLA4f6kkGrOSH8m2CGLuER0k8WRmtguBviTKs9EM
         qFlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816531; x=1797421331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kubRkhm0m/C509e3jFutg79S8V4q3DZ3veA8BC3VikM=;
        b=N5G5V7O2jKW9MHtLX87slVL1sf/xjpBXLfdjvlPa78ITJqbVoPTyKpchzIzsLeAJRi
         23h1kI4afZcB8tvVQmrS9ppj6DYE5Z8P7Vy79RBitj0lV4AEm8iwhpPCJldLYqo9g4fc
         AZjhbphWwvcUlI1eS38Gv78Ln5nnLLpnYGEhUK8GYQi8nDBySaZM4eBIXVkqFpy9yBT/
         iWRBCVc4LBrnJsgzbTslKLXD3ru/m7SfJb0E9o1ll+iy/pxETTPen27IhutTYbgBKZQo
         XYc7Y0kQg2ABnDMuwfSvG4MmGZypumiTshN+9bTxZ3kgiiY+YfinsXwh3iJDC/qk7hqt
         QqqQ==
X-Gm-Message-State: APuU4Z975b4NenB4OgYjlmYNTkQJ18/8SWNmiy9/537G4V2iCEZyTQ0x
	CZn0X2PtYt/Bd9UerOZMAwYdeZEqzA+zaYDiIPV0pZqJq5OS2moOitxoUiRkaUHk
X-Gm-Gg: AZFdTZdgCDfxFLHv4vUupXfj4V4RzZBBqLtGMWbwyAgtYGyP5BXKAwBvBYTrOIjx9LA
	o422mpZL4T7iMySHVHERjlSBNBN5afQDKO1jq8dgf3/Y5M5s9UFtlPiHNAltbPtLaDuQR8sYoRp
	Kup0/NKIA7RsPgQBm0FhCqyK8jsLi8TlqUtNuEpsH7x9yp+2Koq595S2JeQsuuDeOA1vW1eoW4g
	teCWZNQ4aCkslUtd3H7aneyJ5TPXLmu0cFtQQxc+7X1TSdNOaa2QqWcMhvKJYrakF0uk78hR074
	QGI5So5UwtIfZRQ/mmHO0tdpPe5y+NTHBm87EPCrN2aBY5uZEs34qZJo9l8ffhsqk/7Nj5inpr3
	OcB6LNq9y9+U5JWtfjk2VvEaVmExrWJfgiPKkyZlg71+G8hgOG0ja/7vYSQqtV2QHM5cEYt25kQ
	gNcytBF0estkvSNeRKng4+SNv/PTqYrHXcZ+XA74BmkAoxGKMAbdbjtFQWfSA/WuLZpkBSWKLwb
	MYmn8EGuqLs3tYfIMcJWHuep+qdlDNnmohs3DlDRnXH4TaRX6Udty8beTz60y3ZVsAc5sKCB8NU
	9lbiUQ3SI624LK/IgPsHqpZnf1GAw7ymNI2BK0PExv0GOzqboyyhgA==
X-Received: by 2002:a05:600d:4443:10b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bc0ee4b33dmr27403975e9.0.1796816531383;
        Wed, 09 Dec 2026 03:42:11 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c21:9035:1c71:6374:8d37:f532])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm44566875e9.5.2026.12.09.03.42.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:42:11 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v7 02/14] lib/mgmt: Add periodic advertising and PAwR definitions
Date: Wed,  9 Dec 2026 12:41:45 +0100
Message-ID: <20261209114157.419428-3-rolandschober1968@gmail.com>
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

