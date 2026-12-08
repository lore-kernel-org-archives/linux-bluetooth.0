Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735677;
	b=efwiDZgsPHLKcYCD/BXJQLMafI1fURm1PC+uIVI73LhvHzJtgCiVxZ7y3wKG1gjHEp45
	 x30S/SwkcdaFQVayRQQ7ClPFsLpoGkF0o3Dtl0DkucuLqCEWdSmqYeyye270rQ5tHzfYM
	 w1SWbkD9XBIAPpn7jvDWI5/kBVdCzeD+qO0xVsOHTuuAlQVtEI3kmbOAfICTDiKWoUt5J
	 LUP95//f7ikse7NIjqDh++POE/ICVGZwTLdmmMAasM95ThkLsgn6UvKjel4SGWezMqVSS
	 8fQwOlwGe/Sva/sSK21n3zjkxPURirA68czPma88S2kK+1k7wKGadDPsn44cEy8eiRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kubRkhm0m/C509e3jFutg79S8V4q3DZ3veA8BC3VikM=;
	b=cmP1ynVPP0e/72Ti3fzTdMVNSstWmeSsXAJLsw9dbKNqSH0gDupKBl3guJ4MSyAFsWqe
	 XnvwTx2Um0Ezb6kp8AsT/gbh82frOCWYCKXnHTiJxPw6KzrtIRlE5As3U422E5kzfzsrE
	 oBNkNbn24imz40LOxOBg5hK5YGNlaFdlN97XkASmcoRQpv6Am2f3wC7k5dBFMB8LEJhHL
	 +G2TT3R/tfvNflGRrZqwHPJcg2vO73eJNxhinUVKxsiLLrCToDuLF8zx01wz9cmfI5UtA
	 aRiLao+DFZ875jpVgl1sjWpW2/ATlbQrwUq3VEpvJ+rV7LKeugKspHQCt4k5vEisiCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8+qYna+;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B87606A339
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86B87606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8+qYna+
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4dd794ecbbbso47403f8f.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:14:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735676; x=1797340476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kubRkhm0m/C509e3jFutg79S8V4q3DZ3veA8BC3VikM=;
        b=Y8+qYna+lPrZF6IzmJi+AjL7xWHUe0P+utVv03K5bdK2ClScaGhemgBt7FJCwvfjyk
         4k5O08MvoE7C/tpvpMaFWr5lhp2ABxdqfpOS5+O9X8fQs0tAL0wvk2TFErwsfflDM08I
         9BtkYlXvdhbrvaWx2Xo7ZWYfHLYNwpBYKEI6VdyJXDtT+vIplP6e1dcr/Z/LsBEPZ7Kk
         N/ceoKFNfk7utaiey/5NKDlNydQQnFm3E92Swm0h+CI9+VSNWpbolKamMZHL4hFnfIhh
         WafhaJyczEGxJHQnZXBTZRDGkuZMFIOn0bN8+u5XqFe3sE3vyAR8UDKLH+ZHbI8oLSZi
         SN4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735676; x=1797340476;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kubRkhm0m/C509e3jFutg79S8V4q3DZ3veA8BC3VikM=;
        b=uUu0mybsQpCVonjvQXsWEFwvW/QUh5279bcHo//m1UCDvb1hsK5SbV9UYae36ZZ3Qw
         e5dnX1MCieTecDjMe3teNLkumsNUaUO2U+PgbG+Izrd6vc1M7lkSZFKzhlfXUKxBY0E2
         ZbfMRvIGxaO11RlmI3vUENQAuPZBEv6xFYATvz+BSNIUYwbgIlCVYgUJ/Hb7gGoJrrkz
         SjMoKwNbHU0Z8q1Ukkl+fzJKhURo6LVGm752wYgFgerVRrRooxTWJ8YRq2semdNw2bmY
         UQlVd4/lCW6XU/mRu4dYZro0GGBgkoJPltVsEVIJoUh6jKrIOwa5zU7b/mboSPb2TuEv
         GhWg==
X-Gm-Message-State: APuU4Z8P0OLjPpp0azxjfbmO4paWzwtBXXM75MFhNJ9NAGtJ52YXPpPl
	JUGseewfXx54hB+2+Nb5PskCUdRwOEo6L06s/ajVkI9sfjuqe4IYnEleGIW9gWoh
X-Gm-Gg: AZFdTZe4RRWoiMSB5PbvAk7sg0DpDtyPFNFBwc2pTQ46azyVkNbiNdGeONVNtpZdiHB
	6W9Tmx+YwU6jSQ4tzwx/5d5gaJf2qFVQb6ptl7sVlAW0DuDVP/fiAxQvrdjmBQiZpR+pd7Huo2P
	OkdtX/l4f++LFarzRTHNovH7fjn0L8M53n/m5Cw9dFc363MGY05l82O8sx7WuvM3Gx9Dfz/1quS
	ltAgUrrqQs+0+/mKGgo1f9trGKjmZ1qieqbR8K0RtkO/qZ8O1SPxpx9voYNKL0/LoGA29tbBanv
	9n3e7qXpXQETlj9K97cp+wO8IFUwXMelr9IA0Ugh4kJxIVvbbAKXjJ5C/Ee7LtAp/6dWLsASZyx
	eQgrUqtOcJoeTrIGpOJLl6gDZBVgZTd87kEOrnZBdrRfyP/wIsGrbvR+UIL46h7jkRsxrsYv7kL
	Pbd5w7kHY/lzHDpYHqhxfw6UxqvFar4fKNlW/DDY21vW04oNPCWZhwhgnCnS/jWr5Mrx6L7T8RE
	UmmVKSU1KJCZUsSDrmQX7nfLFo5V/i87cKSdMMyWsy+oxrDvZw279LhVs8SAbKXbfAiVqjRe8SX
	BUpHSYbAwYKg0wFxiJCfWOEBWHpm9FVxdkmuoQSpC8fQQb+Nfw==
X-Received: by 2002:a05:600c:1512:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bbf10aa40bmr139612565e9.2.1796735675711;
        Tue, 08 Dec 2026 05:14:35 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3bd:7300:723c:1eeb:d8a5:a057])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c03ab9sm89663575e9.2.2026.12.08.05.14.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:14:35 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v5 02/13] lib/mgmt: Add periodic advertising and PAwR definitions
Date: Tue,  8 Dec 2026 14:14:10 +0100
Message-ID: <20261208131421.363040-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208131421.363040-1-rolandschober1968@gmail.com>
References: <20261208131421.363040-1-rolandschober1968@gmail.com>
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

