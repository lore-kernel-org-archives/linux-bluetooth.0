Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821008;
	b=zRIiPiZ0Vpm0LbCVB2xSbbH/Kw9uiPN4lN8hNfxPuJvMppsau0NbmQQqU0YyyRuEuxvw
	 slvclvsxK64AhY94kdv2xC5hYbLNEQG/Aw82KddJ7o8OwPoRXJMaiPan/8PxM+FVXTCGB
	 FP9tcX8bUqrfQIDnCfRRPJSsaImvRCYzyDgCzgtxMu+SPuoZ8KJgeBJjA7SHcTZrNtNLn
	 jOObz1nswUeH654ZRQvAwnPaoLSjr2RKdJdp9MasIg2EdagOHTouou+uuBjWbKhUMOqmW
	 gTfivXWGZBGU5vKFqbaWDK2u7SNTsslbZ14XhqQh+aeh/eaOFR9K3ZzUdWC8x4n+Dzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kubRkhm0m/C509e3jFutg79S8V4q3DZ3veA8BC3VikM=;
	b=4USi9DqbeOuR9LAYLuC7gfdkmKcHfwqsNMEWlDrj6GS8z+XyVSn6FoftUJidcAGRxjdG
	 6OzXPZRDK8hKiCVimDTLw9zg3ifgJCRDPUemBaGXtSa+rVnwTEAuNkCXRL+2D/p5qZ6pu
	 04Au+5txRKk4LR8DmhwQqRa8BgG8SxF68QJeveUBDHzN1WjJD12UCk1xKBnou9p8RgYvx
	 Ihy44bYwKPOb1Q2Ilg6k1PuhoLoYpvnsgXtWQD3+iHh2hed6tITe/YqCZe0uDhOfwYT9Q
	 AAoKXCnspNq8BWlRl7o5oMws+6D+cQF49rRoIfiWSBDC4uEcpHLKa71CprKCaIszhIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bmJhSdnH;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39398606A68B
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 12:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39398606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bmJhSdnH
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4dd794ecbbbso63136f8f.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 04:56:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796821006; x=1797425806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kubRkhm0m/C509e3jFutg79S8V4q3DZ3veA8BC3VikM=;
        b=bmJhSdnHiRlL9rAaJO13BBpA6kUf8rDcjr+mxE+hD/Z/+oqtpQYgVAeEwFazBQevkb
         JdID4UexP+W854K+1C43C9uvSy89wm9fwTNyS4n6MV4ReAjARp/Pk88RYMc9uXf8M19L
         sLNd8zSFlvPofJjTEbGfg+18/iqCB8jICihZ0Gfs9kuCh+McpSYw04mARrMMI5eBIqII
         GzynuOPVcygZCSJB3t5+0+9/uJGr6sUekdVzhP0sJqJFkEG254ltiXEgVO2eKPShJzXz
         Bg2HwhPyEiDi/Ofhf5d7MrSVdgpQSzvB8KfVA/s+4O+8ZOkbC3+SUpGJ7cR4gVujgRa2
         RKIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821006; x=1797425806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kubRkhm0m/C509e3jFutg79S8V4q3DZ3veA8BC3VikM=;
        b=OiPjizh42wcnyVbrb1El6EbPBd3Zt5pm6hPqSaZLeD4LIC4vzi4EuOTpM2HyLdIrd6
         3Q0jSRXRpHCn/iVmKrmMUIcV0ZxOXKw5K7Fl13f2Ob07yeJM9orclrkpUvkUJIBYxySJ
         DNj6UaDuftu+BfmF/pUWXrpbsHdlwwqCdxT6DIRB0IyUB2UJ8R09TLKKEtK5vRV2Azbw
         9qBt2/dnhCBtqRxzPOaUNiSJJ1ZvT4rdJwhBM3yITjpusT/c5pGzweA+Ip3XkUdcWYQL
         4Rb1Dcw3Ea+b249lOt7MRlwfxcnuRVkBoOaG6zhYxAMaWyIaKBjFVbOF8CCNgUiI83sd
         L7Pw==
X-Gm-Message-State: AB4q+uHx3fsVuGgixA84Fh4wXlYsmJwgzcYAa3yzTljlM/057KvleAfh
	/w661v+ccsaQ9sTCwYNNvJNl4kSsohIlJ/Xlpzkb+e7tYxXxGstdG+WUsd3N7WtgCMdsIA==
X-Gm-Gg: AZFdTZe5iT8klJKHNpPQ+vEfo1VguV86G6VuAcIBlKNFDm5tNCJ85sQ53Rq/LYH1ree
	C8TEmWx6fSEEOLGOubj8qbiiPMxE1ByxTctUPScOrRmbLwX0+wk679A+9nbhPMc01YpYaIpul9g
	aP6XU+j9GGi0dyW5ik9x/+8qyQjkKJ9/Ln6mmIb+VtcSjxAAfoqahMJPcaguV9GEUrQPUqqaB8o
	d4d5/leWeBEqhqQfrSZoMVNrqEhP3yUBybCtROjb78XGytvfbk/LkiRVrNAPyXOdEbtGVmb5lGI
	ybEVqydUiy+XFHHu7pl7LsTsl7DjSJHY0+wfTSdcwXC3Zb1H/Lj8NiTJ9QNGfuC9Fj4zouTHyhV
	KHkte4R414DpDmowAn8x/JHF586zsqab1khmqwx2ceRSnzo8U4HMz+XgwyXtyf3Jlc1ACUa+6BG
	LLQgMgc+lHLWf/oCbYeykrptzCZ1zgZe5XbsLNDWysxoerCXY/dWZUFYDDP06P7HPb6JSeTturo
	QTc019qjc5r5H/Sb0qHufbwfg7T/pzejqRxSgZaBSE37pAj6f3WXcN2osELGC+kZLvla68Hohu7
	KKh5ml1R85qeACXn67dMbzgOWlEgcswoeyOKfCqGUALJTNpK96/C
X-Received: by 2002:a05:6000:290b:b0:4ab:cb33:9b87 with SMTP id ffacd0b85a97d-4e0f87feeb6mr2260551f8f.5.1796821006430;
        Wed, 09 Dec 2026 04:56:46 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c22:9fef:ea71:3360:4de9:2d77])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6575952f8f.54.2026.12.09.04.56.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:56:46 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v8 02/14] lib/mgmt: Add periodic advertising and PAwR definitions
Date: Wed,  9 Dec 2026 13:56:19 +0100
Message-ID: <20261209125631.602766-3-rolandschober1968@gmail.com>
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

