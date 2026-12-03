Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336158;
	b=Zi2pIgnCsX0PMVhWqzs4Rk17iWj/51KMVhZlwy6IgEl/l3Elh5SB4IDHQxU9h341YtUV
	 Puf/sFDx5WER8DWjjE5OKjyCDiSvXCtf8nWsbqfnKMRJoAM5l8lBe99jLBj0UOYBjFgDq
	 5mZ42MLFhTFiNhmwb2BL4NtohfRobO5289I1I1hpqYgq1uhyH480T5m9hC45BbXK+Quqz
	 7a4nmKqrJlBFHhqNsNjVRCsrCsR77BnFd/t/Wt4Kebe/KeSI189Hp5iwO1/8VKmR26Mrj
	 qF/EEKihDE63V4HIsm2FNMTp+hPG1OJrnWZ8DrSHdJQKL3ZodXwQkr1Qj21kERuiEAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kubRkhm0m/C509e3jFutg79S8V4q3DZ3veA8BC3VikM=;
	b=u9u/fNKaw9XmtWSwjevdlZM5AeyLl+adWpm8G0OTKJ1wzXdp7NoKAROoX9GKtPjqrki1
	 EpJiNy66crCSEf6RSmB/KplCjc9m6n7YB/p88Eg9ghj8EpWOUCq/RdO6UUvrevQhm/9UF
	 J1YOc40eJkgnoWKwYe395ADCGrexvMFBQwFF0elAm+PHgVF4B0ZwiB6l9ym1EMFXoaJSS
	 g4G+ZxZzJPmUGQ9y4vkAsI1m9NvH/EjkrRkyiDPA8IDPkCGw3oQAj0nLW9+HvlcURj3jE
	 ljVE9Owi0FdmOI5RGu/rATuiLYqKeJF8nfXmC98Hm6gxuLP+hploeyR2daia3k5a0Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TqHxF5ho;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C449606A334
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 22:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C449606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TqHxF5ho
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6756bb1cso221485e9.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 14:15:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336157; x=1796940957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kubRkhm0m/C509e3jFutg79S8V4q3DZ3veA8BC3VikM=;
        b=TqHxF5hoLWCw6158YWBgi2s9IvUZahtfgNRdZwVn9zK6YqvBFWw+yxyQqH07Wh5fkU
         vVIvAp87qru59YkkpFJ0LTnCezjp1wbCEhlIruSpzFapT1T5kxEWzdGEyWY5w+97Blsf
         jruVkbXbcsOz9Dc89J/1WKpUFwZzDIXsCsxKbFZmjFas/g//bpAddu15bAYylXDvqbDH
         a972u7KblkiM/+JRn3O2DlCfj174lC53znol/Po/Q3d8VWjLsLqCJ9MDtucYp/PgvBlm
         sf3F06BGgkkfKESEr2dR5+ORYcoCKasAw76eFKVlhAIsx/5aT+6hctk91s0NMgbYGf1n
         f/hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336157; x=1796940957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kubRkhm0m/C509e3jFutg79S8V4q3DZ3veA8BC3VikM=;
        b=HTobyhN4MwqcQp/iC2UkOXkbK05Zybu01/AHIyUHOCb5XmVLvSDxRQ/J+TS6A6JlrM
         Ee/e5A5Y6l5o9igjQ59y85Qf/L7bm+TnNv8PblMnN8Q0C5kcZyNS2hddp1+1nF5Es8gI
         qhjmm1WET0ZkhhPipQYYlsbL1Sb+zh8th2B4jaJPdP257Zp2Gqqw/jMukWfjOZqiI/SD
         cyMwQlZprJj6Hp9MQbmhbrna2ZCjY5LQqTLHZ6/zidLKgkQazAJYpCl9I0tW3pqR4H+K
         vgmMaNqjRAFJtP+ktybyCJg558C+Z3J50XqWMhIV8vx6DZ7SH1gB26aeZak1+2d+ctRy
         gdGw==
X-Gm-Message-State: APuU4Z9l0yScoOUhQWUwogAIM92qenUngm8PeJ5V0ooY6zKmnB2qGwHP
	Q8180zbXGwiP0mXw48z1yV7v5Hu10Fz7IXdD3mtHBeeb/Z+JLEZFoWPKnWMOkENa
X-Gm-Gg: AZFdTZciTdfq7V5ZTeMU9fC2iRn+l1dzfoj3r2l2j3MA7wuIvaQOOWGEW4Db7A+jiNF
	FS6WPodJ81+IATFbPrbWr7gGRKE87RNnHWSTSKpwg0GosBMvKVwJplA0hpRiiyPBuRDuSmxm56b
	hUsnyr/TYh64+bPVCDP268r1uFH6arErjrDASJGH/eP/vI/v6rfDhEJZjt84Wza2VFLgNHzE9eP
	I1mWao0DVBGJ08rt1bSVteZmMNXPtHVczW+nJggsQicVQMy94GipszCQqtvgsSenayvn8n8+dCh
	Bxee8i9Tx5kXTT4qUiS0jqb/C1JZvn3jEFA0GGbo6MRKJXdIT/WCDvVPuKIL8/2Cm/DTZGui94o
	ZytYrSAZ9YmTLf8M3mkFu/lSd484WMsrSeoDaEHX8n+RXubjagdj4rg45sjp/9YWVYuwSvbpbip
	4dS3rNHMAUloBPBlRIEspKW5xTfQ9+/IAeosofZVAmWoP3QPDNQpK5vk8XDbvElKCR6fHd6BgA7
	MtBR/yzYdJ/wt6tJpyZ+ACQuvFJyS7XWILe5K8jU0wm5BlYzWGqtaBMR2FfxjGT6ZgLeWUWRV5Y
	6cYyshK8FPqnyLzKRHjKbzgNEykl6rSRLAgms2vC/D0VIOI+
X-Received: by 2002:a05:6000:26ce:b0:491:2367:1dca with SMTP id ffacd0b85a97d-4d1ebca0b0cmr402604f8f.3.1796336156959;
        Thu, 03 Dec 2026 14:15:56 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b39a:7900:a13b:fe74:8c9c:c788])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm1584273f8f.51.2026.12.03.14.15.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:15:56 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v3 02/12] lib/mgmt: Add periodic advertising and PAwR definitions
Date: Thu,  3 Dec 2026 23:15:22 +0100
Message-ID: <20261203221532.682750-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203221532.682750-1-rolandschober1968@gmail.com>
References: <20261203221532.682750-1-rolandschober1968@gmail.com>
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

