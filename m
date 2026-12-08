Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735680;
	b=0qFDRpTHbWjeSAYQihpuZsFG5AX8Dylar+v3H+33bTPR/44TiQRuvLC+SYr5bTQ5hYOm
	 dOF3fV0k/JxnRn5mF9ykH0tDsNEM0QTOQT/B1kvEkVLNKFokBJLu7/RFaZxJqv6AlKEOV
	 mixRlRTnSz7pIGXtundnBBLsd1pN/VZbsux0iUfGfTIXJUQysEge7TUH6ZUH8J7sHfGLJ
	 Gn+obLrNXUY0ul+rGTirCSLtDgQDQEf6HC5R7MKdWQlxVIk2KpnDAg3oCvn3EYuR+odRl
	 wTMpXBQpdH8cFzVu7i3sSxBPiIDKpOok1lNsPDkR4Rz+ER3U0sSOY4FozdoQsrLgTog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s+dBRdjlEnIMwZH6aWBxNiFW860tdtJpJVSQotNHwwE=;
	b=PPJ3dVHcUBdBxkEaKE2Hla4zzQ1FEY8MOQ7pBXlnzqcgWrWQOembQFE9faeK7BCp4Pvm
	 geHWM04u69cxZt95M4Zr6o/t+JWsJxwxC4vBcnaJGur/ql/0e5TeQH076pVkYQIZDvEZh
	 ZBcMlVcQCU7533KDpypqU4LrPfqw0oaeI0F8Zc4OfsZLUX7WxcN4ZjwQjbnDmKDfdomrL
	 wfqbklaVfZ13M+c+mELaAM5rTPI+S2J+KN8ZCbMhE8vuaaievP37Yilw6lddDPIhl1foh
	 KZ1xjPTni+MTLkgahjJWOn8YT37nusFH5R6KwdZt02Lz93neaKJ5JrZodR10GIgo9Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yh7WvpSM;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF696606A335
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF696606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yh7WvpSM
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a8eed31158so394460f8f.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:14:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735678; x=1797340478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s+dBRdjlEnIMwZH6aWBxNiFW860tdtJpJVSQotNHwwE=;
        b=Yh7WvpSMYudkvFH4Tp9cueZpgOkKdslqw5m2VDOv6owsdbS1GHAMTpGptu8YWyo+LB
         tN/gsJ68mlGwrE06SUY/uX+vUh2OVaQmmvo9mQkMo1OcGc8KPSnMEIyHi23ihajFC0Sv
         4ObdIgb4ni9Iv9jDDKMH+aUOSNhCFI918OQY5pZWlAxuzlkqNza6StCMdzYtVXRhRv4M
         dFTG0xz7S2VRCbrMoX0eX3Bk39HKfU1xUkht6u6Jh4zBxGeRo5co0/jLOQW+5ZEZRJs+
         0J8aWeyjPIHZWnk761knjVVRpE901uj9fNMXFJSIvkwIlNjBBwv3FCo7nG0HAFfwMeUN
         EE9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735678; x=1797340478;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s+dBRdjlEnIMwZH6aWBxNiFW860tdtJpJVSQotNHwwE=;
        b=YsiH/CGuIPWYOUbX1r2ewhlZFaxFyjURMNk1S0vEmFC8ruq5RKZppbFlzxLt8kcg4Q
         u9OwKO/3t1Mf4iLF8yqg9/zIM7dkS9HQytbhK71ukEytnsb5nzyaE0IbFzZ2NM8SkDuu
         bBASeBfWKEGOoEUtSSiWfQMGSnf+eO610kMXwhNDQXaASRnlFO7yjEIVkNdL0KGoMmd8
         a+fvWZYR0VO9s6sog+I1noezpkWrQCpOaUCfZ/7nsJvn5Oq2zki74E+P7IPJ3PcmthI3
         Srv+0aVkjPdA7G4jJ17Yl1HZQO4MX/q1JfDukMEvYwdqW9Apf1Eqnh4eWfuWK8MSPWMA
         JGmg==
X-Gm-Message-State: APuU4Z+huyykXguxY5GvPerqWnT6ivf0w6UZKYhL3iQmQfic3XgvOLp6
	tQc0e5G6H9E7OxoIlNx5Ar0E0Zom4LOHblqyCnXGfGPBNKLmPiuffXLvf8gxXfpN
X-Gm-Gg: AZFdTZdMp7fUUykGFVTTzI03oppVsw+v2nsj5liK5hw+fZL3q+VLowEjSXZUlOwINbc
	BSbBBJQNg4b0uEh1psU+t8idh7yhsBc1xeKTZowoljyCzLg+N+xY4CAv4nTdp/HV5JK/Syx3ja0
	x3jK1QxKUp8F58Pql7Xk3kdDTXFR0Nd74rhUr6RAD6+jJVYAvBKCUzkbNdjr0Scx9+lZL1Dt1XH
	tbdJZVOl/5wHFdtkmpp4gFFTN7ZldIhzQjplgWd4PsYkd3jT+U9uBRcKVovH8rF4jkAsGidcS3o
	TBa2vMkuzUg9SdH3D+O7Fddqvti9/t1Yr5SRUhXB4GMfGQkDxjuop3acKqWnI+gga9HEOOAi9VZ
	CLlYwNqllJVSh98FdQHqLw1Gnl+SN+xwYRHXs6jbSTiWmE5JBBA6y6MhfEheLUTpVpX+gyZukF4
	6P4oPjVd2DiQozZFkSQ7/Iqx36WB2PNekPgG3z9oWHaKkxSLGIVZ5zQzRKvMCdF4ag5MqtD+pOC
	uezxoJ2u5sLWgnbu4AJwaPZx8hWrIOY37MuKFtjdozvs2TdVgM7oiE4b/8219+F8C/0BWy9KxLB
	R6uzpnVelV+wkuUs9c3srcDYpwNYEEHF209baQ8WAuOVpwo7q8Bi1hOudX3wWyB8TjDUIDs=
X-Received: by 2002:a7b:ce82:0:b0:4bb:a9f6:8bbe with SMTP id 5b1f17b1804b1-4bbf101fabamr149771105e9.0.1796735678136;
        Tue, 08 Dec 2026 05:14:38 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3bd:7300:723c:1eeb:d8a5:a057])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c03ab9sm89663575e9.2.2026.12.08.05.14.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:14:37 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v5 06/13] client/mgmt: Add pa-params, pa-data and pawr-serve commands
Date: Tue,  8 Dec 2026 14:14:14 +0100
Message-ID: <20261208131421.363040-7-rolandschober1968@gmail.com>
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

pa-params adds periodic advertising to an instance created with
add-ext-adv-params, with the parameters of Periodic Advertising with
Responses if subevents are given. pa-data sets the data of a periodic
advertising train.

pawr-serve answers the subevent data requests of an instance, with
the data given or with manufacturer data which carries the subevent
and a counter, and prints the response reports. Data which does not
fit into one command is sent in several. It runs until the shell is
quit or another pawr-serve replaces it.

Assisted-by: Claude:claude-fable-5-2
---
 client/mgmt.c             | 375 ++++++++++++++++++++++++++++++++++++++
 doc/bluetoothctl-mgmt.rst |  51 ++++++
 2 files changed, 426 insertions(+)

diff --git a/client/mgmt.c b/client/mgmt.c
index fa5abec9e..1b1c2cf0a 100644
--- a/client/mgmt.c
+++ b/client/mgmt.c
@@ -2505,6 +2505,367 @@ static void cmd_hci_cmd(int argc, char **argv)
 	}
 }
 
+static void pa_params_rsp(uint8_t status, uint16_t len, const void *param,
+							void *user_data)
+{
+	const struct mgmt_rp_add_periodic_adv_params *rp = param;
+
+	if (status != 0) {
+		error("Add Periodic Advertising Parameters failed with status "
+				"0x%02x (%s)", status, mgmt_errstr(status));
+		return bt_shell_noninteractive_quit(EXIT_FAILURE);
+	}
+
+	if (len < sizeof(*rp)) {
+		error("Too small (%u bytes) reply", len);
+		return bt_shell_noninteractive_quit(EXIT_FAILURE);
+	}
+
+	print("Periodic advertising set on instance %u", rp->instance);
+
+	bt_shell_noninteractive_quit(EXIT_SUCCESS);
+}
+
+/* A number for a field of a command: all of the argument, in its range */
+static bool parse_num(const char *str, unsigned long max, unsigned long *val)
+{
+	char *endptr = NULL;
+
+	*val = strtoul(str, &endptr, 0);
+	if (!endptr || endptr == str || *endptr != '\0' || *val > max) {
+		error("Invalid value %s (0-%lu)", str, max);
+		return false;
+	}
+
+	return true;
+}
+
+/* The data of a command: the octets of all the arguments which are left */
+static bool parse_data(int argc, char **argv, uint8_t *data, long size,
+								long *len)
+{
+	int i;
+
+	*len = 0;
+
+	for (i = 0; i < argc; i++) {
+		long n = size - *len;
+
+		if (!str2bytearray(argv[i], data + *len, &n))
+			return false;
+
+		*len += n;
+	}
+
+	return true;
+}
+
+static void cmd_pa_params(int argc, char **argv)
+{
+	struct mgmt_cp_add_periodic_adv_params cp;
+	unsigned long val[8];
+	uint16_t index;
+	int i;
+
+	if (argc != 4 && argc != 9) {
+		error("Either none or all five PAwR parameters");
+		return bt_shell_noninteractive_quit(EXIT_FAILURE);
+	}
+
+	/* The two intervals have 16 bits, the other parameters 8 */
+	for (i = 1; i < argc; i++) {
+		if (!parse_num(argv[i], i == 2 || i == 3 ? UINT16_MAX :
+						UINT8_MAX, &val[i - 1]))
+			return bt_shell_noninteractive_quit(EXIT_FAILURE);
+	}
+
+	memset(&cp, 0, sizeof(cp));
+	cp.instance = val[0];
+	cp.min_interval = cpu_to_le16(val[1]);
+	cp.max_interval = cpu_to_le16(val[2]);
+
+	if (argc > 4) {
+		cp.num_subevents = val[3];
+		cp.subevent_interval = val[4];
+		cp.response_slot_delay = val[5];
+		cp.response_slot_spacing = val[6];
+		cp.num_response_slots = val[7];
+	}
+
+	index = mgmt_index;
+	if (index == MGMT_INDEX_NONE)
+		index = 0;
+
+	if (mgmt_send(mgmt, MGMT_OP_ADD_PERIODIC_ADV_PARAMS, index,
+			sizeof(cp), &cp, pa_params_rsp, NULL, NULL) == 0) {
+		error("Unable to send Add Periodic Advertising Parameters");
+		return bt_shell_noninteractive_quit(EXIT_FAILURE);
+	}
+}
+
+static void pa_data_rsp(uint8_t status, uint16_t len, const void *param,
+							void *user_data)
+{
+	const struct mgmt_rp_add_periodic_adv_data *rp = param;
+
+	if (status != 0) {
+		error("Add Periodic Advertising Data failed with status "
+				"0x%02x (%s)", status, mgmt_errstr(status));
+		return bt_shell_noninteractive_quit(EXIT_FAILURE);
+	}
+
+	if (len < sizeof(*rp)) {
+		error("Too small (%u bytes) reply", len);
+		return bt_shell_noninteractive_quit(EXIT_FAILURE);
+	}
+
+	print("Periodic advertising data set on instance %u", rp->instance);
+
+	bt_shell_noninteractive_quit(EXIT_SUCCESS);
+}
+
+static void cmd_pa_data(int argc, char **argv)
+{
+	uint8_t buf[sizeof(struct mgmt_cp_add_periodic_adv_data) + 252];
+	struct mgmt_cp_add_periodic_adv_data *cp = (void *) buf;
+	unsigned long instance;
+	long data_len;
+	uint16_t index;
+
+	memset(buf, 0, sizeof(buf));
+
+	if (!parse_num(argv[1], UINT8_MAX, &instance) ||
+			!parse_data(argc - 2, argv + 2, cp->data, 252,
+								&data_len))
+		return bt_shell_noninteractive_quit(EXIT_FAILURE);
+
+	cp->instance = instance;
+	cp->data_len = data_len;
+
+	index = mgmt_index;
+	if (index == MGMT_INDEX_NONE)
+		index = 0;
+
+	if (mgmt_send(mgmt, MGMT_OP_ADD_PERIODIC_ADV_DATA, index,
+			sizeof(*cp) + data_len, cp, pa_data_rsp, NULL,
+			NULL) == 0) {
+		error("Unable to send Add Periodic Advertising Data");
+		return bt_shell_noninteractive_quit(EXIT_FAILURE);
+	}
+}
+
+/*
+ * One command has room for 255 octets of parameters and for 15 subevents,
+ * like the HCI command the kernel makes of it.
+ */
+#define PAWR_CMD_SIZE		255
+#define PAWR_CMD_SUBEVENTS	15
+#define PAWR_DATA_SIZE		(PAWR_CMD_SIZE - \
+				sizeof(struct mgmt_cp_set_pa_subevent_data) - \
+				sizeof(struct mgmt_pa_subevent_data))
+
+/* What pawr-serve answers the subevent data requests with */
+static struct {
+	uint8_t instance;
+	uint8_t num_subevents;
+	uint8_t num_response_slots;
+	bool has_data;
+	uint8_t data[PAWR_DATA_SIZE];
+	long data_len;
+	uint8_t counter;
+	unsigned int request_id;
+	unsigned int report_id;
+} pawr;
+
+static void pawr_data_rsp(uint8_t status, uint16_t len, const void *param,
+							void *user_data)
+{
+	if (status != 0)
+		error("Set Periodic Advertising Subevent Data failed with "
+			"status 0x%02x (%s)", status, mgmt_errstr(status));
+}
+
+/*
+ * Not mgmt_send(): it holds a command back until the one before it has its
+ * reply, and the commands which answer one request cannot wait that long.
+ */
+static void pawr_send_data(uint16_t index, const void *buf, size_t len)
+{
+	if (mgmt_send_nowait(mgmt, MGMT_OP_SET_PA_SUBEVENT_DATA, index, len,
+				buf, pawr_data_rsp, NULL, NULL) == 0)
+		error("Unable to send Set Periodic Advertising Subevent Data");
+}
+
+static void pawr_data_request(uint16_t index, uint16_t len, const void *param,
+							void *user_data)
+{
+	const struct mgmt_ev_pa_subevent_data_request *ev = param;
+	uint8_t buf[PAWR_CMD_SIZE];
+	struct mgmt_cp_set_pa_subevent_data *cp = (void *) buf;
+	size_t pos = sizeof(*cp);
+	uint8_t i;
+
+	if (len < sizeof(*ev)) {
+		error("Too small (%u bytes) pa_subevent_data_request event",
+									len);
+		return;
+	}
+
+	if (ev->instance != pawr.instance)
+		return;
+
+	print("hci%u pa_subevent_data_request: instance %u start %u count %u",
+			index, ev->instance, ev->subevent_start,
+			ev->subevent_data_count);
+
+	cp->instance = ev->instance;
+	cp->num_subevents = 0;
+
+	for (i = 0; i < ev->subevent_data_count; i++) {
+		struct mgmt_pa_subevent_data *subevent;
+		uint8_t data[sizeof(pawr.data)];
+		uint8_t data_len = pawr.data_len;
+		uint8_t nr = (ev->subevent_start + i) % pawr.num_subevents;
+
+		/* Without data from the command line: manufacturer data
+		 * with the subevent and a counter.
+		 */
+		if (pawr.has_data) {
+			memcpy(data, pawr.data, data_len);
+		} else {
+			data[0] = 0x05;
+			data[1] = 0xff;
+			data[2] = 0x59;
+			data[3] = 0x00;
+			data[4] = nr;
+			data[5] = pawr.counter++;
+			data_len = 6;
+		}
+
+		/* The command is full: send it and go on with a new one */
+		if (pos + sizeof(*subevent) + data_len > sizeof(buf) ||
+				cp->num_subevents == PAWR_CMD_SUBEVENTS) {
+			pawr_send_data(index, buf, pos);
+			pos = sizeof(*cp);
+			cp->num_subevents = 0;
+		}
+
+		subevent = (void *) (buf + pos);
+		subevent->subevent = nr;
+		subevent->response_slot_start = 0;
+		subevent->response_slot_count = pawr.num_response_slots;
+		subevent->data_len = data_len;
+		memcpy(subevent->data, data, data_len);
+
+		pos += sizeof(*subevent) + data_len;
+		cp->num_subevents++;
+	}
+
+	if (cp->num_subevents)
+		pawr_send_data(index, buf, pos);
+}
+
+static void pawr_response_report(uint16_t index, uint16_t len,
+					const void *param, void *user_data)
+{
+	const struct mgmt_ev_pa_response_report *ev = param;
+	const uint8_t *ptr;
+	uint8_t i;
+
+	if (len < sizeof(*ev)) {
+		error("Too small (%u bytes) pa_response_report event", len);
+		return;
+	}
+
+	if (ev->instance != pawr.instance)
+		return;
+
+	ptr = ev->responses;
+	len -= sizeof(*ev);
+
+	if (!ev->num_responses)
+		print("hci%u pa_response_report: instance %u subevent %u "
+			"tx_status %u, no responses", index, ev->instance,
+			ev->subevent, ev->tx_status);
+
+	for (i = 0; i < ev->num_responses; i++) {
+		const struct mgmt_pa_response *rsp = (const void *) ptr;
+		char str[2 * UINT8_MAX + 1];
+		uint8_t j;
+
+		if (len < sizeof(*rsp) || len < sizeof(*rsp) + rsp->data_len) {
+			error("Truncated pa_response_report event");
+			return;
+		}
+
+		for (j = 0; j < rsp->data_len; j++)
+			sprintf(str + 2 * j, "%02x", rsp->data[j]);
+		str[2 * rsp->data_len] = '\0';
+
+		print("hci%u pa_response_report: instance %u subevent %u "
+			"tx_status %u slot %u rssi %d status 0x%02x data %s",
+			index, ev->instance, ev->subevent, ev->tx_status,
+			rsp->response_slot, rsp->rssi, rsp->data_status, str);
+
+		ptr += sizeof(*rsp) + rsp->data_len;
+		len -= sizeof(*rsp) + rsp->data_len;
+	}
+}
+
+/* Runs until the shell is quit or another pawr-serve replaces it */
+static void cmd_pawr_serve(int argc, char **argv)
+{
+	unsigned long instance, num_subevents, num_response_slots;
+	uint8_t data[sizeof(pawr.data)];
+	long data_len;
+	uint16_t index;
+
+	if (!parse_num(argv[1], UINT8_MAX, &instance) ||
+			!parse_num(argv[2], 128, &num_subevents) ||
+			!parse_num(argv[3], UINT8_MAX, &num_response_slots) ||
+			!parse_data(argc - 4, argv + 4, data, sizeof(data),
+								&data_len))
+		return bt_shell_noninteractive_quit(EXIT_FAILURE);
+
+	if (!num_subevents) {
+		error("Invalid number of subevents");
+		return bt_shell_noninteractive_quit(EXIT_FAILURE);
+	}
+
+	/* A second pawr-serve replaces the first */
+	if (pawr.request_id)
+		mgmt_unregister(mgmt, pawr.request_id);
+
+	if (pawr.report_id)
+		mgmt_unregister(mgmt, pawr.report_id);
+
+	memset(&pawr, 0, sizeof(pawr));
+	pawr.instance = instance;
+	pawr.num_subevents = num_subevents;
+	pawr.num_response_slots = num_response_slots;
+	pawr.has_data = argc > 4;
+	pawr.data_len = data_len;
+	memcpy(pawr.data, data, data_len);
+
+	index = mgmt_index;
+	if (index == MGMT_INDEX_NONE)
+		index = 0;
+
+	pawr.request_id = mgmt_register(mgmt, MGMT_EV_PA_SUBEVENT_DATA_REQUEST,
+					index, pawr_data_request, NULL, NULL);
+	pawr.report_id = mgmt_register(mgmt, MGMT_EV_PA_RESPONSE_REPORT, index,
+					pawr_response_report, NULL, NULL);
+	if (!pawr.request_id || !pawr.report_id) {
+		error("Unable to register for the PAwR events");
+		return bt_shell_noninteractive_quit(EXIT_FAILURE);
+	}
+
+	print("Serving subevent data of instance %u", pawr.instance);
+
+	/* The command stays running: a script goes on with its next line */
+	bt_shell_noninteractive_quit(-EINPROGRESS);
+}
+
 /* Wrapper to get the index and opcode to the response callback */
 struct command_data {
 	uint16_t id;
@@ -6355,6 +6716,20 @@ static const struct bt_shell_menu mgmt_menu = {
 		cmd_conn_subrate,	"Load Connection Subrate"	},
 	{ "hci-cmd",		"<opcode> [event] [timeout] [param...]",
 		cmd_hci_cmd,	"Send HCI Command and wait for Event"	},
+	{ "pa-params",		"<instance> <min_interval> <max_interval> "
+				"[num_subevents] [subevent_interval] "
+				"[response_slot_delay] [response_slot_spacing] "
+				"[num_response_slots]",
+		cmd_pa_params,
+			"Add periodic advertising to an instance, with "
+			"responses if it has subevents"			},
+	{ "pa-data",		"<instance> [data...]",
+		cmd_pa_data,
+			"Set the periodic advertising data of an instance" },
+	{ "pawr-serve",		"<instance> <num_subevents> "
+				"<num_response_slots> [data...]",
+		cmd_pawr_serve,
+			"Answer subevent data requests, print responses" },
 	{} },
 };
 
diff --git a/doc/bluetoothctl-mgmt.rst b/doc/bluetoothctl-mgmt.rst
index 91406041c..730ee255a 100644
--- a/doc/bluetoothctl-mgmt.rst
+++ b/doc/bluetoothctl-mgmt.rst
@@ -1314,6 +1314,57 @@ Load Connection Subrate
 :Example Load subrate for LE random address device:
 	| **> conn-subrate -t 2 AA:BB:CC:DD:EE:FF 16 1600 2 8 0 4 100**
 
+pa-params
+---------
+
+Add periodic advertising to an advertising instance. With the five optional
+parameters it is Periodic Advertising with Responses (PAwR).
+
+:Usage: **> pa-params <instance> <min_interval> <max_interval> [num_subevents]
+	[subevent_interval] [response_slot_delay] [response_slot_spacing]
+	[num_response_slots]**
+:<instance>: Advertising instance, added with add-ext-adv-params before
+:<min_interval>: Minimum periodic advertising interval (units of 1.25 ms)
+:<max_interval>: Maximum periodic advertising interval (units of 1.25 ms)
+:[num_subevents]: Number of subevents of a periodic advertising event
+:[subevent_interval]: Time between two subevents (units of 1.25 ms)
+:[response_slot_delay]: Time from the start of a subevent to its first
+	response slot (units of 1.25 ms)
+:[response_slot_spacing]: Time between two response slots (units of 0.125 ms)
+:[num_response_slots]: Number of response slots of a subevent
+:Example Add periodic advertising with an interval of 100 ms to instance 1:
+	| **> pa-params 1 80 80**
+:Example Add PAwR with 5 subevents of 60 ms and 5 response slots of 10 ms:
+	| **> pa-params 1 255 255 5 48 8 80 5**
+
+pa-data
+-------
+
+Set the periodic advertising data of an advertising instance.
+
+:Usage: **> pa-data <instance> [data...]**
+:<instance>: Advertising instance with periodic advertising
+:[data...]: Octets of the data, none for no data
+:Example Set a manufacturer specific AD structure as data of instance 1:
+	| **> pa-data 1 0x05 0xff 0x59 0x00 0x01 0x02**
+
+pawr-serve
+----------
+
+Answer the subevent data requests of an advertising instance with PAwR, and
+print the responses which are received. It runs until the shell is quit, or
+until another pawr-serve replaces it.
+
+:Usage: **> pawr-serve <instance> <num_subevents> <num_response_slots>
+	[data...]**
+:<instance>: Advertising instance with PAwR
+:<num_subevents>: Number of subevents of the instance (1 to 128)
+:<num_response_slots>: Number of response slots to listen to in a subevent
+:[data...]: Octets of the data of every subevent (up to 249). Without it, a
+	manufacturer specific AD structure with the subevent and a counter
+:Example Serve instance 1 with 5 subevents and 5 response slots:
+	| **> pawr-serve 1 5 5**
+
 RESOURCES
 =========
 
-- 
2.47.3

