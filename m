Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807103;
	b=oAWEhXv3LbfbkOyCT+fAql6G7OiTMBTwXLmPMSBWH+7cxRp8z4sOQVw/I1WnPytKTtdN
	 nhmkDCNq1nxAIsKm61DbnpH9m42Ae54P1Tn+RR4xs5//69fr7XWgSLlhlsFUOxtMsDl5T
	 grO3/qvtEcp8tS7Fmk1+A+LX3T/aaYlqv1U3zs2FwxEJ23gk3da12gqwjW6iELtbvVHS6
	 9S7FTKnGc6vEC9bUX8Yq0cTHk77rKtbjl2paWGfj+dvmdMFPFCMoEK9s+s9FGBfl8SFFy
	 4xUeCl8Mu71UGvlvGWskqNTDBqwE8VFFttvwz6emZ36XO9WJVdAsWeucPijIOthAARQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kubRkhm0m/C509e3jFutg79S8V4q3DZ3veA8BC3VikM=;
	b=FU3sTnO5/MOY41q0OyFSbj9v13ph0Knav3k0e1fPmTk9SCbaeuivKbXF0ZtLYweHxN/h
	 I8+kURs4IlUJx1iiBAG/4wDfiOka0N3hcegvKmm/v0BhyeLn2o2DgnRbctWc5g6kCumrJ
	 GnilTiZVXxyzsnBBlwwdKJKnuulioIV0RRqlhrEctGSHfiDgIJ08PH8+EhLInd5DlRi9M
	 TB3QiclnnSciEPXMbrdNKWeaWtJWDSLn5bZlP7sy1wyjworJWueoiezy2dtDkvzi86oLQ
	 gJyyf/LDdDANuV8vdIJ9ZgyZdCCAcweie4Bl8nmlMrnDrvIT9FTYYTY/ZV6zH6oTnFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1vBaKdX;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72CB5606A334
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 09:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72CB5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1vBaKdX
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso1584495e9.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 01:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807102; x=1797411902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kubRkhm0m/C509e3jFutg79S8V4q3DZ3veA8BC3VikM=;
        b=M1vBaKdXdwRwrCdcZ04jRtKfHR+OfjrDa1oOLi9nHxfKhFeBdfdUVoJKHFA2ta0Q+c
         siArOSSwQ0eLlKd6z652Uex/oZ0nMdAlsFWA5eRhyT+eDi03hZ4SLdGa+wj8a4+S6YjO
         5s38OboiaWS+FPQNo1KNwwoPLgidzl19ss0DcOLUGosBHW219wO//fCWhGA7g1sv7il+
         5aYyJAjV0BLaf0KjezGU6vGGAoxP+Dlg2KnFjTTAzZUP/Q2VYHDo4/xQxDxrjSc6GjjS
         KJ5qEfQCtPOMUPji72S6a+L+JaGR6eteGsxwDv0FJ1acjLm0vfWbDtjFtjpwD8HgPTJD
         RquA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807102; x=1797411902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kubRkhm0m/C509e3jFutg79S8V4q3DZ3veA8BC3VikM=;
        b=J5OtKGEWK3SbLFFtqt0yIsSOtJMrYKKbN0i/ZGHwZvHzcPoLO7buwQvFXV/r0F2AoA
         WCmaO+g6JflmhgT0WY/F3z6YhWRPZtBMVW3i57nczUPAusZWc2Rk0BRGAeXECQJFdILD
         ieYutTr8mPN8+tH513uTUgOcdn48tPrkywdMlFhc8b0K7avoXPx6GGOcUqMAqi/M3bjZ
         E0uGN92NhxErtYffDjTO6dao2B/YC4ijsdmepIpOQo/e4NU+R09dLfkJ3iYx/dpWLIGW
         vmHZ0XayK2gCGjfvl//tn+szPen2CqSQIwayeEBKKeIZn0Xtxbp9p6nVz43QqUAtOfgH
         7rAw==
X-Gm-Message-State: AB4q+uGfX/xDRGJzmPmW7lH+2DuEJ3noZCqpIPJaUNJU7juCOspJ5JH+
	RzVAUmTy8Zmm1Iie2MzaJRbtShwnvCtPePdHe+jEaNyA9xA3VyQm5mTcQzXZQBNEI6c=
X-Gm-Gg: AZFdTZdDh0zd8hQD0ot9uawuzUUHxDNGPjqCF+2VXL44Rlw7aASsvV8pOFp/DoQht/r
	Benjap+69oG/duCDY+BZwF47yRfmhYZdt9AnQbD7qt9VUiHipvjUaCICW1hWK2SowSlkfYf542u
	B/f75oDp8nG6ZRo3AulicGeNmx4Pf49U1kZYCe03nAA/COFNlhTCTemU29rMNtlMCSdzVy1aXET
	KUeXN1pkVImyXblTpnU8XQnpj8tZSS3O/0Y2YQHsG78LqTcaAR9e5HMBfJ32Qf5gBP3ERP4OlaN
	/dgzBYkBcfuqoSl09jmciE0IMTq8SCC3iYGO3YIXPK3hLDa2Khmp5c+dgGjOXgMwMWWE4qj920g
	tsCsMn6p8Mn6pGGKT3WDE5XWU6jPaIcpfdA1kDL/35cUEKulOajBkuVjwbrZmTEryJdnovoy4+5
	ZbBMSCa+dX4RnDzr8npwAA4Akmg1VHGvwQpcuD5wNDge201CctNfJK8x06AQbdmI555U3yUkXHW
	xqwgM5xUHmRzta7CUNUMjGoWxVxla/tKHoJhHJXzCfCl/5pmvOIC3ku6b1aBQrLNInufpQe+FEO
	ArSPD0RBQR596hgmcMYLRCLvjSI5gYSVqO8=
X-Received: by 2002:a05:6000:4914:b0:4a8:eed3:770 with SMTP id ffacd0b85a97d-4e0f789368emr1094957f8f.4.1796807101755;
        Wed, 09 Dec 2026 01:05:01 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm4719519f8f.28.2026.12.09.01.05.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:05:01 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v6 02/14] lib/mgmt: Add periodic advertising and PAwR definitions
Date: Wed,  9 Dec 2026 10:04:37 +0100
Message-ID: <20261209090449.175073-3-rolandschober1968@gmail.com>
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

