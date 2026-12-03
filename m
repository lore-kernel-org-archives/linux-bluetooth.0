Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336161;
	b=XfLsQrMraHFYrKDacGQnNkFaCQtAec56oTyweDsAaX1VqFVLzQsEV4gMIq0K/trcNCcH
	 5tr/11GFXlGVl3y4kK7jdJkCw9e5qgOCVB34nq+y1gJRCdw+WXQHNf7X2j7PX0PFVVviw
	 3iu8H8De9jFPHxbsrUeeqtS9PeU23oi6k6ygKsF8avUVhpgPSs7JOL1DydGLDwtcsPpAV
	 shQckMzMHALbXFoGgA6TymbaTB+X/RZCkFdRfIrTn8DQH+ohpzCmpgbOK6vHHYU8sK2Xw
	 mrGGPPwSj4ePFuAd9OP8wTDpXlWALxs1L1OsCGTCrreA22IW3ZxJpiJ/GyBF3CEKBlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s+dBRdjlEnIMwZH6aWBxNiFW860tdtJpJVSQotNHwwE=;
	b=NZHroKO7SF/loAN7Mrurc6FFQ8U1Ddv+XMI8pOfR3j0N0fFjEPEt+6wS8eYwkHAQ6b1v
	 EsaLuZiJn2JOBpcGGP1XaxgUObFGaQaygi4R/qiSaYJvp1iGmhtmvlDNvkUC6QXhnohn6
	 OOobt8Vc0mOHCVF+OFXz1XRwFQtbjLPqqTJfz+Vz0gGZaUHzhv+FTuBii6J4xVz9ZxwKW
	 OEX6kjVNR7wlRFQbJotNXzlJ+e1nT0PVh9nE37ECFn07942FqnXSWdwiTNr5TUOA+H8CQ
	 K1Cn9oKGvD9sSSa7z1ss9ysEsEOfjnXbCjHvkLfB8Sx3RXwtApZxd5Xq+F4nbsT3UGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QKd7ydb3;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E25606A333
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 22:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51E25606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QKd7ydb3
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a440c9e13aso48432f8f.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 14:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336160; x=1796940960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s+dBRdjlEnIMwZH6aWBxNiFW860tdtJpJVSQotNHwwE=;
        b=QKd7ydb3r42KHgNN7rJ6tFd3wqQ9x0YGwiFLhx/fq3zFyqMDo8oAf6cqk3deYIhJp8
         X+fWe71339ctYZssssElcV6Fzx+lYvBGqZ9NaW7gBCbN4YucRzv27/SmGSrtz1zYH9Ha
         TQ1nf9lNZj8zl8zJhwB874G/K3FHIOVaJLF30VRjNrkQX4UkU0Q4+qQq7wKJl92g6sVP
         mFz8hbOdcJyrGH990qGPXMmsimNyL5QvjjKNReZMgIEq5Xiqrliehiswvsc4OsdtcWoF
         KSiU52SAXoGs+1bduAOUYxxTx/5Xo7RJndBF1eAfhbUPjVxSiToNOGDHABBLs49KasRR
         uBkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336160; x=1796940960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s+dBRdjlEnIMwZH6aWBxNiFW860tdtJpJVSQotNHwwE=;
        b=nHB8mu37DUPhJV2l5DxPFFh2H267KNMleec+hNCuL8YM3BsUNe1roA95MeThf6s1a2
         8WB8sZ4xq/rRFQKp7sb2R7smWBHvyqL3mTLtdmfWHWW8GMgeS6y4QV5tu0/cUzadZW2O
         cwJp97ckOCcfPl8Wix1XAzN4AnnBOkLaEJg5Nf2/90V7uAYjxta6ikN2X7uWhmGnV2pX
         X1I074fWK1LUlpig0AaG9nxA+Z/F5UObc09xIHFb8BZ8KQ+dv3coEC/fm8NC/hfe5kvT
         lQp3eS5uroARZNROz6gtV9b1qkOnHzKzQS53KUwDq17S/oY52K66gvxBujYQBgDNSjzE
         r6xw==
X-Gm-Message-State: APuU4Z9MQy1rd8FYCSjyCiRcQ4/S9NXJI16cbHbIfXDU5TiragBmW9EE
	tTdlSKxiuncDQny4gP+vifxF5QdHmqR81azISDCi1gk5WjiQM+vgmv7JGzR3tE34
X-Gm-Gg: AZFdTZcaWYziZSOIo9eI3BR5qDd9mNcv2zvx8dBl/YGLt5xodp+ifmWwqL76eGDAC7D
	xln3fn1n7lBu4WXPr/2AMkBLsmvUXFww5UpPZSgN/IbuAR4IjRDBnUwv6eXcyZnCdcIv2D1y39t
	Vl5IT24+xyLHetGpNN2DLRcLyIHwPCgyJhGYZ2s7ldSiQGHRWNPm2WShxnsIZ2mWBFsH02xq1Y/
	EikxxhkV64yR9gw0dctgZ/jSYp9f7GrYA7F5htd+tClM+d4GROoDyyR92ogzYmkFACP4Vz46N6M
	MnFuzbvwsBTWe5QJJ1cKb2v7Ck7iC45PAOg2Rv3IiUx6qRiT6GikJeH1JhmcOBekXCobjeuIN36
	koYKdSZDKw/KCjnJiciT+qJkVmoewkxFboVwj7p0v9XjGvweKD8o/I5Ex673rX5JQX8abFTTw5r
	ufxdgb4VNw/s+LxbaXJzouRkodTCuAXdwKgPRS77qRw80MQq0IPvObEUV2hYdiCDiZyxdEXVCMp
	sogGYdmEJbVUgrb1jfQYdcS50pk7Wsibw/pm+eQuEVX/rwAa3ZCfOhQK/3kEv7ET3/0nClSEjjw
	tT49mpJ2iuongauYfg7CdPFGMOb9yqVxgRJp5EA+1/VAzBxH
X-Received: by 2002:a05:6000:460c:b0:48d:f1b3:7e82 with SMTP id ffacd0b85a97d-4d1dcfd4ebcmr504565f8f.0.1796336159684;
        Thu, 03 Dec 2026 14:15:59 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b39a:7900:a13b:fe74:8c9c:c788])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm1584273f8f.51.2026.12.03.14.15.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:15:59 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v3 06/12] client/mgmt: Add pa-params, pa-data and pawr-serve commands
Date: Thu,  3 Dec 2026 23:15:26 +0100
Message-ID: <20261203221532.682750-7-rolandschober1968@gmail.com>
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

