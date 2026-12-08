Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735678;
	b=DUnGNJsFvNZ0lJFc8xkf2zAFYHoSG5MPOMtimKJKyeszOUhJQWAYZMbSpfWIajqy7DzN
	 uAMB1PZD1LgDSO6k2wCBrjJKCYaxa3ZByCfnq7GMVug+FW76WL1SpzukOH8+MJ0ESqs7W
	 eiDPAamXsRFxPvBnEBFb/9lVeSkAkRgFOhN5NGWCfYwP+ZEZeVcS3YXnmxI/oBwZqzz9D
	 0SoVlXTyRFs0a516UNWJAmaLZIpJbj5O2OXTy8q89YmaSz9BCZJHsbEi/gqmKW4yGYpx/
	 pUEGzzOEFjBYMMln/4BDQZmki+N3s2BrDIINOEcCl0bDigLbEToXL5MGxiDUM783eJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Wghr28XFlvvWobArINzTn03V0o4wBxrZ8LZXQHVnNM0=;
	b=LiDEVjIUN0oVWY4KpueO59rMWgj1SAJzOg4iT/bPyswN4gaJP9kGFA1YC5Mwb5BZilP8
	 MsigGVk8cNDVfqrbaREqTzLOtssuw4PgfHvx+CpZ2Zf3AkNsCdstrHoSg1bmNmw7whyif
	 vq7cBExnJ+69aWUNMDJePY1h60nsimGDiec8hFsNZBop/L8nQ6xfOgE0YigU8Eb40o3fM
	 egRwUNf4u8fL1vo8zeJiPC3Bu7m0GE15p+pbS+PKi78OI9zyy8qEA5+BY9GTm6X+vvwlS
	 7NK7/ms/5BRfibwdIE58pQBGdORYi+XtAVbphJYy5vCAhqDwMbklzTe39EpbML70eAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EebB2M2R;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E42E606A681
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E42E606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EebB2M2R
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso11471805e9.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:14:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735676; x=1797340476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wghr28XFlvvWobArINzTn03V0o4wBxrZ8LZXQHVnNM0=;
        b=EebB2M2Rp2CHTnCwaZv09tSMe/2cm1Uv348UGeqIBUNaqLNMYwnHBFE8hYPEF7lH9c
         kqoGkUAAQP3G33jljfEO7fSn2bAYvhV7kGSOrNIjSJ3gdsZiNvHQtn1chlASfQPufWvy
         6zDxQY8oq3QyK3HqDQwZ/SXSo5HSr1BUVlSEaD/ELXi+4EjGgwzlTqiT6hXiIT6yAqry
         BRatsEbewtuWKGUsJMTBVo10+2iE+ZCWEAdp7pnXAmTQOxrbjrH8imm8HGumhA8h8ZGl
         1ve59ZEaOZ2q6ShyKSkh6GrbLqHJb+9zo/cLRw9QsfwL7KZsFZo3Dog3j6MUcbe+mHxW
         bAFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735676; x=1797340476;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wghr28XFlvvWobArINzTn03V0o4wBxrZ8LZXQHVnNM0=;
        b=cB4sS7uCQ2FHlAib5D5rGsQVACFSi4iBYq4f8V4hN9+f6pjstOKUJVLxXMisZ9llSd
         G4bUxsr7JAJsPIe5GmkZamiwv8zCXKuusXY4OvvnBgqENoSMbCKHsbZ0yhlL4DomLTfP
         EPi/eA5JXltJJ3l5ZMkQOodmgc68tpJY76LAahuot4D92wYdggKWpWjgLNC/bveD4ZyO
         RV/yEAXjOaSogpQ/QS5KBheWhu9MxEYxWlVcCDylzW4huM+9f5WioTtPp7NCIip5d3pe
         pnjmqMd6IyEl14iqD281r3TZn7GtBDFMwk9jgtZlUo2zvH39CCyL0h6h7s5tOn5ORRe0
         4pmg==
X-Gm-Message-State: APuU4Z9Gy9+hX0UNOMvmvt1ea/zMlgq2h/MCQlwf+8IFwn3oIVeojsiS
	YtXkOHZSdJpwosKWWGwtLS+cOM9bFZTqIyxbRX4ww0OjvCZUdTVflFzvEhwiuqXU
X-Gm-Gg: AZFdTZeQOwgXYE2EQVASXHQgZFYdfC8m5S85/OV/zlptq5CXWhqlDEt/gwnjaOwwarM
	Ie6FgmZa5DpE7RkbbghIhfYGaUzPCrYRn9qH0h0ErpW+YxluPAr4qaDMsY6KA2ITq0HQZ84cfEk
	ok4v6fVX1bdn8mhX/5DooPyuUZ5NT+PnKQWXghid+JKhtIwQ8sP84OoLE7Fd96kYw23khL986hR
	3RYwgCHC1yZl7GYiLhfxW2yD4JSzJUakL+FQx2lEscCiSSNO4W34ingXbU6N9RyWFFUk9Cse2eQ
	PN1rjG45mmrq7PVXDOQkk9x1typqINTj+kTvFqDae+GQfWKg3rW7E95/F4Pv6CcrSko1SKgJYWN
	c8gYxepDXk1pBa745PM4fNJbeAx1ygtKPg1dX+GAJlU48/S2XXPzVVs6XIDsYOOyAluesFxYt9R
	BGrckwkKazWzxwM61a4Xn6MCWGcX81EJYQRBwWT96CGILiSRx2l9OWw4Ny2byFfyanCUiM3NqNe
	7l74oIe7Lh/br4DWV/lwfAo+WgKnwV3+7sB/ku6bHr+B+dxTceHxeTq0WxM/nWc5eVsXA7tTTKY
	qC7xHSxBsqsP/orGqbDw8onkf2fA7Xv9gzeWOX18t0pZ7BKdsw==
X-Received: by 2002:a05:600c:3f18:b0:4bb:bf7e:e264 with SMTP id 5b1f17b1804b1-4bbf10a980fmr211868795e9.2.1796735676340;
        Tue, 08 Dec 2026 05:14:36 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3bd:7300:723c:1eeb:d8a5:a057])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c03ab9sm89663575e9.2.2026.12.08.05.14.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:14:36 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v5 03/13] monitor: Decode PA and PAwR MGMT commands and events
Date: Tue,  8 Dec 2026 14:14:11 +0100
Message-ID: <20261208131421.363040-4-rolandschober1968@gmail.com>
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

