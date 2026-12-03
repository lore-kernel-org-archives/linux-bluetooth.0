Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336159;
	b=Gd6UdnQIgsCYBQJQEwbM6+g8r+M6oEN/k/swBvt83Z0Jc5FaL2ztiFItn/rTgYw5sgpj
	 Ev/7MLjPj1DEf50dBXtBRbEztzjSz9+PCoci/RHy3x1v+0c0W7AFqktNQZfh3Uq1l7tT5
	 7+MrBtLkWoV02xiGu9sFnMsqQvD7AwjwrSqrAy3aU25w/FZoA+tE1vQTj5LdA+w7e/Fel
	 4lCE6cUDQpuHUD+BaVrj47vD5FdMmnXEWsjxhh+5Om8hXanAQjlmf5wjAHkqJo9KO8UCe
	 20/2PBune4iCeSuj+GVesmjQuTStM+sQ92p6ntfjSdBzFdyYYXmZ7ram6ftk/+uo5Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Wghr28XFlvvWobArINzTn03V0o4wBxrZ8LZXQHVnNM0=;
	b=K7/c3jQBuWRx+r2nxZRjNx2TRc+Iok8KhsuhGgAGCUzhNv8zboDH2zUlj86/93aeby9a
	 Vf3/MfavLsIg9ufYYB4/xszrqeJc+hQiF3zoogiyuyziGONrrp9e5W8a42Hieo7pv/LTc
	 01lKQbD22ROUqii0KZRW/jJ6goZdv9FOTbh0AXkvnZtwbeFGhm2a4MUDk0wHvD0fgVfG4
	 VF9avGnLhA4eLUn4x/W7gPO2SolFk15snF7hKIn0ArLdUV4QXkfStvA1bY3ei2uqPK2PP
	 had0ATkWDUq7DU3Vg3sej0wZYZJ2Nig8LeMkc6tuqn/RpSwdRc8I4GgpjtKACPSiMBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MeLHewX2;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F439606A339
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 22:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F439606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MeLHewX2
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb76bb36c7so269265e9.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 14:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336158; x=1796940958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wghr28XFlvvWobArINzTn03V0o4wBxrZ8LZXQHVnNM0=;
        b=MeLHewX2YEoHaSHO9QJlAGe+wkQYq81KBDzPDXgMBraxI0Z3S+p10mGByS4wSKxnYu
         o/K/j+LHiZPuuvX5bXuh5zIysFr8vlA8/ugG3Xsa9ZqTp+IfEAd+Em/EHkRdeV2wIwkw
         hs8jc8vmXDFuPk5cnSM6vVVekz/4IOcGl3TDKPpX2XnWCSUgZWj7bk7e8hINK7pMPxPa
         ctB4uOsglIN4pdcRNXWVFo3UXwRmId1QzCYZpDn2mCIfaSqaNzAFbo78JlthbLDzoi2f
         S8hJGrhDvdT1+RpynEVG+bNfOeAD2ixcAYSoyu8fvSMHvlUYi+pkezt/MIVO5qdgr2tC
         C0aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336158; x=1796940958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wghr28XFlvvWobArINzTn03V0o4wBxrZ8LZXQHVnNM0=;
        b=DQ+wc4JmKnAR1PBr8EkgVgLj7OQ6ep3xhwPFUeZKB85lEL9LGQw0QLVT35oIdiXjKV
         OzIj8oZ4bMaFnTBSGG6qSsf7mbFFJY+150WRc+2l7kuRHjX1xT+WZ+Dc6VSMzJDTV8dp
         XUvnGORSad1lp8V+QJl23VUEoBmOYFPP3sQ/OZzGl2ZJpxUners8boZdfam0S6GV0Giv
         sCRQXrIxTfFA7jmh93cwtFNeZi0zJiCyo3MRs+2Beu2XW8b3cxsyUqf32oK60WQkg+R+
         xGzwdXSEOGt+M2PLt5KrJhiYeuFOqiuGYIdA6F7L9/eCRimBS7OsrTxv8FZzbfqupvNP
         iL7Q==
X-Gm-Message-State: APuU4Z8NxuaZgyTHf6vjrFAheTZD/tpQQ0Sbp1K5ZLEXF/0NcT4YFA7T
	gGfIvHgAfCYS9f5dK1tJy49e7++iBEmtowDA4l95AMTR6yY//e+L/MWu2yhlv2F6
X-Gm-Gg: AZFdTZdsi+myExHh1fTg56rPZ7WxQhy3WQj6E3/B7weqCT656NqcLKFEjsq68Zd8NZZ
	Y4hH8SsUMsLGZ+jgKZooe+2zCIfWAHDlFjpwJo4R84xP0EzUFfriM2pMXzAXrJZUT1cUzLAqcMN
	ap4DFpJMzLwFSJaQ/Qw0Tni6R77xp5ci/cbBDt7lGbFt2MbhjWkQIJK7jGdo3mPbvT2jUnvD6Ok
	dzjDvjM/x929tJIMkRjoV35VLpjThJ+yUv0B6wuC+P1KfxsbhE0RaPXdIRt/kTonOs3y2KPSU+K
	2D2XF37TUMnBPdIUkkW0KuODLUFAqYwpHLAUTf+LqDj7CUgKhnv84/E3lx7ysJLEsrLhwAO2XkE
	rxHM22g9BQzzU3SsEQ+gqg4SdCV7sbEE73pElyFeI2/gAWci6O1U/XW4y8TqMLZ7gQAg/wwjyJl
	dQ73eUy3uAIx8lt2YzfL2/ECS+JhS5BFnamf0GpJl7/2Ww8Ke5/1Ilqndi4fcrsFBUVzTq7vcoF
	owGJLa3Ll044hOIs14pLTDPiqWnMXzzlYNusm5cYmPvhNbnCTjA8hd36jJvW7jKaajjMOXPV8kN
	El0BxcH8I5ikoybCBwcZDp4EQWOa21kAglINAA7dQh7iE20y
X-Received: by 2002:a05:6000:2c04:b0:4a5:d259:4c57 with SMTP id ffacd0b85a97d-4d1e5629de4mr385081f8f.2.1796336157546;
        Thu, 03 Dec 2026 14:15:57 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b39a:7900:a13b:fe74:8c9c:c788])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm1584273f8f.51.2026.12.03.14.15.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:15:57 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v3 03/12] monitor: Decode PA and PAwR MGMT commands and events
Date: Thu,  3 Dec 2026 23:15:23 +0100
Message-ID: <20261203221532.682750-4-rolandschober1968@gmail.com>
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

Decode Add Periodic Advertising Parameters, Add Periodic Advertising
Data, Set Periodic Advertising Subevent Data and the events Periodic
Advertising Subevent Data Request and Periodic Advertising Response
Report. A train with responses, a request for the data of two
subevents, the answer to it and a response:

@ MGMT Command: Add Periodic.. (0x005d) plen 10  {0x0001} [hci0] 2.872447
        Instance: 1
        Min interval: 318.75 msec (0x00ff)
        Max interval: 318.75 msec (0x00ff)
        Num subevents: 5
        Subevent interval: 60.00 msec (0x30)
        Response slot delay: 10.00 msec (0x08)
        Response slot spacing: 10.000 msec (0x50)
        Num response slots: 5
@ MGMT Event: Periodic Advert.. (0x0035) plen 3  {0x0001} [hci0] 3.329062
        Instance: 1
        Subevent start: 4 (0x04)
        Subevent data count: 2 (0x02)
@ MGMT Command: Set Periodic.. (0x005f) plen 22  {0x0001} [hci0] 3.330232
        Instance: 1
        Num subevents: 2
        Entry 0
          Subevent: 4 (0x04)
          Response slot start: 0
          Response slot count: 5
          Data length: 6
          Data[6]:
        05 ff 59 00 04 03                                ..Y...
        Company: Nordic Semiconductor ASA (89)
          Data[2]:
        04 03                                            ..
        Entry 1
          Subevent: 0 (0x00)
          Response slot start: 0
          Response slot count: 5
          Data length: 6
          Data[6]:
        05 ff 59 00 00 04                                ..Y...
        Company: Nordic Semiconductor ASA (89)
          Data[2]:
        00 04                                            ..
@ MGMT Event: Periodic Adver.. (0x0036) plen 16  {0x0001} [hci0] 4.776838
        Instance: 1
        Subevent: 0 (0x00)
        TX status: Subevent was transmitted (0x00)
        Num responses: 1
        Entry 0
          TX power: not available (0x7f)
          RSSI: -59 dBm (0xc5)
          CTE type: 0xff
          Response slot: 0 (0x00)
          Data status: Complete (0x00)
          Data length: 6
          Data[6]:
        05 ff 59 00 00 18                                ..Y...
        Company: Nordic Semiconductor ASA (89)
          Data[2]:
        00 18                                            ..

Assisted-by: Claude:claude-fable-5-2
---
 monitor/packet.c | 204 +++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 204 insertions(+)

diff --git a/monitor/packet.c b/monitor/packet.c
index eddf8706a..1ecbe8050 100644
--- a/monitor/packet.c
+++ b/monitor/packet.c
@@ -18436,6 +18436,99 @@ static void mgmt_hci_cmd_sync_rsp(const void *data, uint16_t size)
 	print_hex_field("Response", data, size);
 }
 
+static void mgmt_add_periodic_adv_params_cmd(const void *data, uint16_t size)
+{
+	const struct mgmt_cp_add_periodic_adv_params *cp = data;
+	uint16_t min_interval = le16_to_cpu(cp->min_interval);
+	uint16_t max_interval = le16_to_cpu(cp->max_interval);
+
+	print_field("Instance: %u", cp->instance);
+	print_field("Min interval: %.2f msec (0x%4.4x)", min_interval * 1.25,
+								min_interval);
+	print_field("Max interval: %.2f msec (0x%4.4x)", max_interval * 1.25,
+								max_interval);
+	print_field("Num subevents: %u", cp->num_subevents);
+	print_field("Subevent interval: %.2f msec (0x%2.2x)",
+			cp->subevent_interval * 1.25, cp->subevent_interval);
+	print_field("Response slot delay: %.2f msec (0x%2.2x)",
+			cp->response_slot_delay * 1.25,
+			cp->response_slot_delay);
+	print_field("Response slot spacing: %.3f msec (0x%2.2x)",
+			cp->response_slot_spacing * 0.125,
+			cp->response_slot_spacing);
+	print_field("Num response slots: %u", cp->num_response_slots);
+}
+
+static void mgmt_instance_rsp(const void *data, uint16_t size)
+{
+	uint8_t instance = get_u8(data);
+
+	print_field("Instance: %u", instance);
+}
+
+static void mgmt_add_periodic_adv_data_cmd(const void *data, uint16_t size)
+{
+	struct iovec iov = { .iov_base = (void *) data, .iov_len = size };
+	const struct mgmt_cp_add_periodic_adv_data *cp;
+
+	cp = util_iov_pull_mem(&iov, sizeof(*cp));
+	if (!cp)
+		return;
+
+	print_field("Instance: %u", cp->instance);
+	print_field("Data length: %u", cp->data_len);
+
+	if (iov.iov_len != cp->data_len) {
+		print_text(COLOR_ERROR, "  invalid packet size");
+		print_hex_field("  Data", iov.iov_base, iov.iov_len);
+		return;
+	}
+
+	print_eir("Data", cp->data, cp->data_len, true);
+}
+
+static void mgmt_set_pa_subevent_data_cmd(const void *data, uint16_t size)
+{
+	struct iovec iov = { .iov_base = (void *) data, .iov_len = size };
+	const struct mgmt_cp_set_pa_subevent_data *cp;
+	const struct mgmt_pa_subevent_data *se;
+	uint8_t i;
+
+	cp = util_iov_pull_mem(&iov, sizeof(*cp));
+	if (!cp)
+		return;
+
+	print_field("Instance: %u", cp->instance);
+	print_field("Num subevents: %u", cp->num_subevents);
+
+	for (i = 0; i < cp->num_subevents; i++) {
+		se = util_iov_pull_mem(&iov, sizeof(*se));
+		if (!se)
+			break;
+
+		print_field("Entry %u", i);
+		print_field("  Subevent: %u (0x%2.2x)", se->subevent,
+							se->subevent);
+		print_field("  Response slot start: %u",
+						se->response_slot_start);
+		print_field("  Response slot count: %u",
+						se->response_slot_count);
+		print_field("  Data length: %u", se->data_len);
+
+		if (!util_iov_pull(&iov, se->data_len))
+			break;
+
+		print_eir("  Data", se->data, se->data_len, true);
+	}
+
+	/* Fewer entries than announced, or octets after the last one */
+	if (i < cp->num_subevents || iov.iov_len) {
+		print_text(COLOR_ERROR, "  invalid packet size");
+		if (iov.iov_len)
+			print_hex_field("  Data", iov.iov_base, iov.iov_len);
+	}
+}
+
 struct mgmt_data {
 	uint16_t opcode;
 	const char *str;
@@ -18719,6 +18812,15 @@ static const struct mgmt_data mgmt_command_table[] = {
 	{ 0x005C, "Load Connection Subrate",
 				mgmt_load_conn_subrate_cmd, 2, false,
 				mgmt_null_rsp, 0, true },
+	{ 0x005D, "Add Periodic Advertising Parameters",
+				mgmt_add_periodic_adv_params_cmd, 10, true,
+				mgmt_instance_rsp, 1, true },
+	{ 0x005E, "Add Periodic Advertising Data",
+				mgmt_add_periodic_adv_data_cmd, 2, false,
+				mgmt_instance_rsp, 1, true },
+	{ 0x005F, "Set Periodic Advertising Subevent Data",
+				mgmt_set_pa_subevent_data_cmd, 2, false,
+				mgmt_instance_rsp, 1, true },
 	{ }
 };
 
@@ -19383,6 +19485,104 @@ static void mgmt_security_level_changed_evt(const void *data, uint16_t size)
 	mgmt_tlv_list_free(tlv_list);
 }
 
+static void mgmt_pa_subevent_data_request_evt(const void *data,
+							uint16_t size)
+{
+	const struct mgmt_ev_pa_subevent_data_request *ev = data;
+
+	print_field("Instance: %u", ev->instance);
+	print_field("Subevent start: %u (0x%2.2x)", ev->subevent_start,
+							ev->subevent_start);
+	print_field("Subevent data count: %u (0x%2.2x)",
+			ev->subevent_data_count, ev->subevent_data_count);
+}
+
+static void mgmt_pa_response_report_evt(const void *data, uint16_t size)
+{
+	struct iovec iov = { .iov_base = (void *) data, .iov_len = size };
+	const struct mgmt_ev_pa_response_report *ev;
+	const struct mgmt_pa_response *rsp;
+	const char *str;
+	uint8_t i;
+
+	ev = util_iov_pull_mem(&iov, sizeof(*ev));
+	if (!ev)
+		return;
+
+	print_field("Instance: %u", ev->instance);
+	print_field("Subevent: %u (0x%2.2x)", ev->subevent, ev->subevent);
+
+	switch (ev->tx_status) {
+	case 0x00:
+		str = "Subevent was transmitted";
+		break;
+	case 0x01:
+		str = "Subevent was not transmitted";
+		break;
+	default:
+		str = "Reserved";
+		break;
+	}
+
+	print_field("TX status: %s (0x%2.2x)", str, ev->tx_status);
+	print_field("Num responses: %u", ev->num_responses);
+
+	for (i = 0; i < ev->num_responses; i++) {
+		rsp = util_iov_pull_mem(&iov, sizeof(*rsp));
+		if (!rsp)
+			break;
+
+		print_field("Entry %u", i);
+
+		if (rsp->tx_power == 0x7f)
+			print_field("  TX power: not available (0x7f)");
+		else
+			print_field("  TX power: %d dBm (0x%2.2x)",
+					rsp->tx_power, (uint8_t) rsp->tx_power);
+
+		if (rsp->rssi == 0x7f)
+			print_field("  RSSI: not available (0x7f)");
+		else
+			print_field("  RSSI: %d dBm (0x%2.2x)", rsp->rssi,
+							(uint8_t) rsp->rssi);
+
+		print_field("  CTE type: 0x%2.2x", rsp->cte_type);
+		print_field("  Response slot: %u (0x%2.2x)",
+				rsp->response_slot, rsp->response_slot);
+
+		switch (rsp->data_status) {
+		case 0x00:
+			str = "Complete";
+			break;
+		case 0x01:
+			str = "Incomplete, more data to come";
+			break;
+		case 0xff:
+			str = "Failed to receive the response";
+			break;
+		default:
+			str = "Reserved";
+			break;
+		}
+
+		print_field("  Data status: %s (0x%2.2x)", str,
+							rsp->data_status);
+		print_field("  Data length: %u", rsp->data_len);
+
+		if (!util_iov_pull(&iov, rsp->data_len))
+			break;
+
+		print_eir("  Data", rsp->data, rsp->data_len, true);
+	}
+
+	/* Fewer responses than announced, or octets after the last one */
+	if (i < ev->num_responses || iov.iov_len) {
+		print_text(COLOR_ERROR, "  invalid packet size");
+		if (iov.iov_len)
+			print_hex_field("  Data", iov.iov_base, iov.iov_len);
+	}
+}
+
 static const struct mgmt_data mgmt_event_table[] = {
 	{ 0x0001, "Command Complete",
 			mgmt_command_complete_evt, 3, false },
@@ -19484,6 +19684,10 @@ static const struct mgmt_data mgmt_event_table[] = {
 			mgmt_conn_subrate_evt, 18, true },
 	{ 0x0034, "Security Level Changed",
 			mgmt_security_level_changed_evt, 8, false },
+	{ 0x0035, "Periodic Advertising Subevent Data Request",
+			mgmt_pa_subevent_data_request_evt, 3, true },
+	{ 0x0036, "Periodic Advertising Response Report",
+			mgmt_pa_response_report_evt, 4, false },
 	{ }
 };
 
-- 
2.47.3

