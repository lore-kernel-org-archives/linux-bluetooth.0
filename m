Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281440;
	b=Ex2/OK15X2+HBHemQ41ufXisrjeuvduaGYS2n+4OSCPkmno5FIvK8EtVjy908qzDkZC7
	 GB/2SzGiZ3SLFSv06D3rHMRvNIGeCDPEaRtSQ//LhQHmjXt4Mll/zdTEmryJdQicTHLJl
	 e1ljwSEEu/H3YTyfTflPobUlaFUzX0nXMpODt3hNIwSaAOCPewhgm0hbS2bPMZ1ibSfcR
	 fLQ6Elx0gGBYEaWZOd9K5uoj8Neh4ucr+bnA5wUfFgWjBI1JYPAiFFhMmMAmMqABSl+q/
	 +Okj2iMgRXAm345+a2JdOXg44BeGY3BrJFyT1uNaJX7Oeu36epXb/PFXU5LbZ8FiyLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Aid2MM3ACYZUFs+21ODlAj++9lGLTa/OEPnXAftT7N8=;
	b=WU5uRJailWX71GmsaE/N2+p5F2TI1mcv8UUgOZa2fcDAH6Rqawk2a8kfZUztOZbbn+7W
	 jjLmDjETek628eHi1koWu7sigkFRHogYhgOFk3Q0usiRsNvjv8zrayWhqLutHRUY5EcSg
	 fNjAw7tS3nMKIkhiPGCwmbvzmerfAP1D0EiOrg8k78wgYMK2tIBUYCsaipke8446EYklL
	 VsuXuY0HzSPEfDhXj2HbPY87S3ww8lCL/Mr8NrYJOZ0x3Sk7P5gVuBwAyMFFCW/0excNe
	 69kPCbkT8hLx7gYCP2KPW099X5+sU8K5THNXC++lVpOochBZ/oHSBEqzIRa47n/BMzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zNQY4+YS;
	arc=none smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907C5606A32D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 20:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 907C5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zNQY4+YS
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-9908c849564so1021245241.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 12:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797281439; x=1797886239; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Aid2MM3ACYZUFs+21ODlAj++9lGLTa/OEPnXAftT7N8=;
        b=zNQY4+YS/zvwgTrLOhQV/DPGcnO+xyXJ+RUPYRsZpn/cy4zsbXxThNHEKPZf6qJbU8
         4eC1AoR1wkKO/wdFp1gxXUAqvjZ4A7PHllQvB1hL9bYD3187IC0jcJew7WC9TMgrCN9e
         lttbOBd/h/1khzY5ZOdGYJ5SrGwhGFdNYxg70+cnjunx/+g/WAav4rwFmqqZ+vz3kzOL
         TdDwbVRUvVkJ2ka5IlO2s7MaIX7wTYdTWgaRgS019/yjHTmivRD0nPVT/fl19rSgCKhS
         TwXFVnknbWzQRVkC8hFWpj/UdlU91Wx0JLL9AcV2635F+UMK4pUE3HeHFxPySis61v5I
         79vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281439; x=1797886239;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Aid2MM3ACYZUFs+21ODlAj++9lGLTa/OEPnXAftT7N8=;
        b=Xu+ckrnmxXur4/OKNthT01pkiAGhpz4jmKBY0+V8EJ+CmiBWalUsmrPb3MNLAbLS8T
         lDiVYIaJN2pqfYulOjJnVeQOC6HVSWmXYpPJAd7v1ASIQdiCLSw7XJfu0qzUYCjFOqQb
         8wKW43pvYDafVB9vZ/pugoKR2yAKa/BM0JVm4m79TpfX8uHYgZZHQJ3tjmW6UTGOy+dl
         Xxva5BrSEvV3dIKKPz2Xawy4VOufV2bAZpK25xJRQFtvSWwlDYINinLP72EE6+vRgK5a
         qmy0AqcftMu0m00UI0/5FRl4flBDENAQX8v2ZexRWTQsVIgg1ixXyukIWOZkGoxDtnRF
         CctQ==
X-Gm-Message-State: AB4q+uGkUyMXiNV3K0J2IYTkkQf6Axj2qAv7Ll4q6hGFPsPFVmYambYZ
	CW4V0t3mIOiL/txMXezpM6Tb/SxWXsS0ylKHhNqCNDe3QpDkUMDNMPeJLxBbvPGb
X-Gm-Gg: AZFdTZfHZKkg21c26EtQx1QvgmxqkZi54li4V83AeN68fzX3OiUi2yu83uzpfVAmmmF
	+pZPhcvtpUGSnxdjBhwH5oinONSc4eRxg1cg7BTMnPqCONyJoCRbd1eCzIigK/dpw4B3drDBrmu
	vNMXIdmVAWqRNxaVvXj6W+h6ceihgr/5UDNA8tFEUfg3ipskEq4cUN9y3Ue/lqu3NDf7p6L2hWp
	Ibt58x+L0hS8QuXv1lzeHDpKjJRa1pzhJMPCW7AQw/DNs+k3eOmuVymNdY6KJb3MgC3qGIh8Qw7
	rPKpuVmyhlyADSfMT/ATHlplgDtLfaGtUYpJLBOphQ8szh34WVREFRnVFh0KnQxb9o13bju7HWo
	KHFGvuKmt2rsqLWgXP1h+MF6pWdBi1RIeGKv/clrXqYArRhLRTSP2Z7jgz5/JrbswDTaSkRAaAi
	hPuGDuimnwHo2TSzVPIOuB0d0ej+QJzcD9aHyy4qVwA3xXHt4vLloLsh2EYQczVooM6Fg2gyNoA
	tp33Ft1LSRm9ermIxAPK8ymsTWlNKDe83x88YYEGpJhENEx9R33UZcEqCg9NxYLKdChU9Jw5Gce
	nBxSHZn2UcpJNr+Kwp+CdmereiE+nFMOeEdeI91yLOEjJSDzBUP/SminKgtkcQjS9pRWCuJljdG
	wje8aUlEWjs+rNfsCBZ7HPaDB/XjjOjENoFSVnfHLZ/GjAL6xQlC70qo=
X-Received: by 2002:a05:6102:5494:b0:7c3:472d:be6b with SMTP id ada2fe7eead31-7db89073b32mr4184010137.33.1797281439362;
        Mon, 14 Dec 2026 12:50:39 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbbe2deff7sm18401137.5.2026.12.14.12.50.38
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:50:38 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 2/2] mgmt-tester: Check discoverability across suspend and resume
Date: Mon, 14 Dec 2026 15:50:26 -0500
Message-ID: <20261214205026.1370609-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214205026.1370609-1-luiz.dentz@gmail.com>
References: <20261214205026.1370609-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Suspend with a timeout longer than the test to distinguish expiry on
suspend from normal timer expiry. Check New Settings precedes Controller
Suspend, advertising resumes with an RPA and Inquiry Scan stays off.

Cover both general and limited discoverability and verify that a zero
timeout preserves general discoverability.

Assisted-by: OpenCode:gpt-6.3-astra
---
 tools/mgmt-tester.c | 203 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 203 insertions(+)

diff --git a/tools/mgmt-tester.c b/tools/mgmt-tester.c
index 6b4271ef1732..205d3baaf609 100644
--- a/tools/mgmt-tester.c
+++ b/tools/mgmt-tester.c
@@ -80,6 +80,13 @@ struct test_data {
 	unsigned int settle_id;
 	int sk;
 	struct simult_discovery simult;
+	bool suspended;
+	uint16_t suspended_cmd;
+	bool adv_rpa;
+	bool discov_expired;
+	bool advertising;
+	bool discoverable;
+	uint8_t own_addr_type;
 };
 
 static void print_debug(const char *str, void *user_data)
@@ -371,6 +378,7 @@ struct generic_data {
 	const uint16_t *setup_settings;
 	bool setup_nobredr;
 	bool setup_limited_discov;
+	bool setup_limited_privacy;
 	const void *setup_exp_feat_param;
 	uint16_t setup_expect_hci_command;
 	const void *setup_expect_hci_param;
@@ -7877,6 +7885,9 @@ proceed:
 		}
 
 		if (*cmd == MGMT_OP_SET_PRIVACY) {
+			if (test->setup_limited_privacy)
+				privacy_param[0] = 0x02;
+
 			param_size = sizeof(privacy_param);
 			param = privacy_param;
 		}
@@ -14302,6 +14313,188 @@ static void test_suspend_resume_success_10(const void *test_data)
 	tester_wait(2, trigger_force_resume, NULL);
 }
 
+static uint16_t settings_limited_privacy[] = {
+	MGMT_OP_SET_LE, MGMT_OP_SET_PRIVACY, MGMT_OP_SET_BONDABLE,
+	MGMT_OP_SET_CONNECTABLE, MGMT_OP_SET_POWERED, 0
+};
+
+static const struct generic_data suspend_discov_timeout = {
+	.setup_settings = settings_limited_privacy,
+	.setup_limited_privacy = true,
+	.send_param = set_discoverable_timeout_param,
+	.send_len = sizeof(set_discoverable_timeout_param),
+};
+
+static const uint8_t limited_timeout[] = { 0x02, 0x0a, 0x00 };
+
+static const struct generic_data suspend_discov_limited = {
+	.setup_settings = settings_limited_privacy,
+	.setup_limited_privacy = true,
+	.send_param = limited_timeout,
+	.send_len = sizeof(limited_timeout),
+};
+
+static const struct generic_data suspend_discov_unlimited = {
+	.setup_settings = settings_limited_privacy,
+	.setup_limited_privacy = true,
+	.send_param = set_discoverable_on_param,
+	.send_len = sizeof(set_discoverable_on_param),
+	.expect_settings_set = MGMT_SETTING_DISCOVERABLE,
+};
+
+static void discov_flags(size_t i, uint8_t len, uint8_t type, uint8_t *value,
+							void *user_data)
+{
+	struct test_data *data = user_data;
+
+	/* LE Limited or General Discoverable Mode */
+	if (type == 0x01 && len == 1)
+		data->discoverable = value[0] & 0x03;
+}
+
+static void discov_timeout_cmd(uint16_t opcode, const void *param,
+					uint8_t length, void *user_data)
+{
+	struct test_data *data = user_data;
+	const struct bt_hci_cmd_le_set_ext_adv_params *params = param;
+	const struct bt_hci_cmd_le_set_ext_adv_enable *enable = param;
+	const struct bt_hci_cmd_le_set_ext_adv_data *adv = param;
+	const struct bt_hci_cmd_le_set_adv_set_rand_addr *addr = param;
+
+	switch (opcode) {
+	case BT_HCI_CMD_WRITE_CURRENT_IAC_LAP:
+	case BT_HCI_CMD_WRITE_SCAN_ENABLE:
+	case BT_HCI_CMD_WRITE_CLASS_OF_DEV:
+	case BT_HCI_CMD_LE_SET_RANDOM_ADDRESS:
+	case BT_HCI_CMD_LE_SET_EXT_SCAN_RSP_DATA:
+		break;
+	case BT_HCI_CMD_LE_SET_ADV_SET_RAND_ADDR:
+		/* The scanner's random address does not configure set 0. */
+		if (!addr->handle && !data->advertising)
+			data->adv_rpa = (addr->bdaddr[5] & 0xc0) == 0x40;
+
+		break;
+	case BT_HCI_CMD_LE_SET_EXT_ADV_PARAMS:
+		data->own_addr_type = params->own_addr_type;
+		break;
+	case BT_HCI_CMD_LE_SET_EXT_ADV_DATA:
+		/* Non-discoverable advertising may omit Flags altogether. */
+		data->discoverable = false;
+		util_ltv_foreach(adv->data, adv->data_len, NULL, discov_flags,
+									data);
+		break;
+	case BT_HCI_CMD_LE_SET_EXT_ADV_ENABLE:
+		data->advertising = enable->enable;
+		break;
+	default:
+		return;
+	}
+
+	if (data->suspended)
+		data->suspended_cmd = opcode;
+}
+
+static void discov_timeout_resume(void *user_data)
+{
+	struct test_data *data = tester_get_data();
+
+	data->suspended = false;
+	trigger_force_resume(NULL);
+}
+
+static void discov_settings(uint16_t index, uint16_t length,
+					const void *param, void *user_data)
+{
+	struct test_data *data = user_data;
+
+	if (length == sizeof(uint32_t) && !data->suspended)
+		data->discov_expired = !(get_le32(param) &
+						MGMT_SETTING_DISCOVERABLE);
+}
+
+static void discov_timeout_suspended(uint16_t index, uint16_t length,
+					const void *param, void *user_data)
+{
+	struct test_data *data = user_data;
+
+	data->suspended = true;
+
+	/* Resume well before the original ten second deadline. */
+	tester_wait(1, discov_timeout_resume, NULL);
+}
+
+static void discov_timeout_resumed(uint16_t index, uint16_t length,
+					const void *param, void *user_data)
+{
+	struct test_data *data = user_data;
+	const struct generic_data *test = data->test_data;
+	uint8_t scan = hciemu_get_central_scan_enable(data->hciemu);
+
+	if (data->suspended_cmd) {
+		tester_warn("HCI command 0x%04x while suspended",
+						data->suspended_cmd);
+		tester_test_failed();
+		return;
+	}
+
+	if (test->expect_settings_set & MGMT_SETTING_DISCOVERABLE) {
+		if (data->discov_expired || !data->advertising ||
+				!data->discoverable || data->own_addr_type ||
+				!(scan & SCAN_INQUIRY)) {
+			tester_warn("Unlimited discoverability lost");
+			tester_test_failed();
+			return;
+		}
+	} else if (!data->discov_expired || !data->advertising ||
+			!data->adv_rpa || data->discoverable ||
+			data->own_addr_type != 0x03 || (scan & SCAN_INQUIRY)) {
+		tester_warn("Expected private, non-discoverable advertising");
+		tester_test_failed();
+		return;
+	}
+
+	tester_test_passed();
+}
+
+static void discov_timeout_adv(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
+{
+	struct test_data *data = user_data;
+
+	if (status || !data->advertising || !data->discoverable ||
+			(data->test_data != &suspend_discov_limited &&
+			 data->own_addr_type != 0x00)) {
+		tester_warn("Expected discoverable advertising");
+		tester_test_failed();
+		return;
+	}
+
+	mgmt_register(data->mgmt, MGMT_EV_NEW_SETTINGS, data->mgmt_index,
+						discov_settings, data, NULL);
+	trigger_force_suspend(NULL);
+}
+
+static void test_suspend_discov_timeout(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+	const struct generic_data *test = data->test_data;
+	const uint8_t adv = 0x01;
+
+	data->own_addr_type = 0xff;
+	hciemu_add_central_post_command_hook(data->hciemu, discov_timeout_cmd,
+									data);
+	mgmt_register(data->mgmt, MGMT_EV_CONTROLLER_SUSPEND, data->mgmt_index,
+					discov_timeout_suspended, data, NULL);
+	mgmt_register(data->mgmt, MGMT_EV_CONTROLLER_RESUME, data->mgmt_index,
+					discov_timeout_resumed, data, NULL);
+	mgmt_send(data->mgmt, MGMT_OP_SET_DISCOVERABLE, data->mgmt_index,
+				test->send_len, test->send_param, NULL, NULL,
+									NULL);
+	mgmt_send(data->mgmt, MGMT_OP_SET_ADVERTISING, data->mgmt_index,
+					sizeof(adv), &adv, discov_timeout_adv,
+								data, NULL);
+}
+
 #define MAX_COREDUMP_BUF_LEN	512
 
 static const struct devcoredump_test_data data_complete_dump = {
@@ -16503,6 +16696,16 @@ int main(int argc, char *argv[])
 				setup_suspend_resume_success_10,
 				test_suspend_resume_success_10, 6);
 
+	test_bredrle50_full("Resume - Expire discoverable timeout on suspend",
+				&suspend_discov_timeout, NULL,
+				test_suspend_discov_timeout, 7);
+	test_bredrle50_full("Resume - Expire limited discoverability",
+				&suspend_discov_limited, NULL,
+				test_suspend_discov_timeout, 7);
+	test_bredrle50_full("Resume - Preserve unlimited discoverability",
+				&suspend_discov_unlimited, NULL,
+				test_suspend_discov_timeout, 7);
+
 	/* MGMT_OP_READ_EXP_FEATURE
 	 * Read Experimental features - success
 	 */
-- 
2.56.1

