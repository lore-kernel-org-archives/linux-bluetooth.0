Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524342;
	b=AS4S1QPpQJRT50SVe4hvm551sz+1MQYFz64oVbDES60STMLWxgPIrdKwEQ5okwTTacgj
	 6l9powM3rGXzHc7ZRK2QA+Hjc1XTxf1XTUaDDsmExy5AsviKkYqo500jZZHtxDyld5aHV
	 K4o13SbFoyInYYnvi6wT9L08xgjfehMuw3NBKmuaq9vZFKlUPWITy3J++X54bma1vgoiA
	 2PjuJCZpCEwOJvlFMN8m+j003V7wWA7Tb7EJjWY5+0T+S+Yw/0cleRDEAQY3xZaXM8QJy
	 YoWfIesUDLxCwPDA1I0sI9NWqOOxkBd9guwGRbwtVcf9Zm4RO+9iriWoFDw+RgtpC+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Aid2MM3ACYZUFs+21ODlAj++9lGLTa/OEPnXAftT7N8=;
	b=iF+pSMDuVl3xYNRB/Sh027uRxnK9I4NXcLYOYUPxLAfMf8TC7AlhQH+ZbFJzAKgElR6a
	 OJIztHLn9j8itvTNCkA9Pk4oYjH7aJhpQxIqcbsZAnv35JKF5Fc/O5LQ0A8J/1kS9FLbK
	 0BDqe4JqhvHGuzAAK99Uq013mUJjF4io6gF9EI1zfuXAMlHuufbIkZ3USGP6m4BcUW1de
	 XFTsBNktLy099sa59xEhtA2ymeWhMlFlFTHzW5bp0VVPQ25TLNjkySIVcemc+C82RHbyf
	 kKaNe1PdgCLnY6ilCLs0SQlakGxhp4jS5WSpuM1V1S8OY5bSTD41B5GIitRqWWlW7uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bc7KIlj3;
	arc=none smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5386C606A332
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 16:19:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5386C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bc7KIlj3
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-9a184ef6f7eso566863241.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 08:19:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524341; x=1798129141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Aid2MM3ACYZUFs+21ODlAj++9lGLTa/OEPnXAftT7N8=;
        b=bc7KIlj3W4uDlPOzAglsGnx3kh6w3vhAMxj8PcprncY6hFLW6ewPw17yKyn6WtYqh2
         yfUZuWiiJbgUzzXoZQaEETnoA7xS0qM22FhV/oLiNGtFYMKWZaGEA8lnK14bqBq3tSsP
         JYxs+GqIHCJuCNS9XMI1gBODFWQLIf0H9FqhWFyKfB7qENt/X17mH0fj8598yIFDzzma
         gWcYjH9+BYb1YTzrOT8aFRgIzVj20JI41e6/Jmzhc2Q7Z/UPpxF4z0czGaxzTeDMDWXS
         O+gzuUmd387esRcKqPldbgdjLqplU4b6ZPzQubFjIoH98KVz4INRFyo3tcSjwN2B3IzE
         8NgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524341; x=1798129141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Aid2MM3ACYZUFs+21ODlAj++9lGLTa/OEPnXAftT7N8=;
        b=fNV4AvLdj/LtSVptChjYrlMAKkIHQ+Aglm5q+6dM0JdQJJ1CXcEokvbKxqcVA6h4+Q
         uq8i6G2/gVB+ML0sj33I7f5M4bTeMNB2bMZ/394CjpmSibiC8SLZyf4RIJc1tMZYAxOM
         d2T4Aoq9tEeBn2Rb3ADFtWxHUm8Ft2HRLB+z4x+PQjdKHJouao9Ic0ZnWs/6/bL/b49m
         VGdUIOyyvIZWJHw21csRFtB5ns/CQzwuYyBYl4HS8jESnqu9SH4b98U1I0P/NnjGMctv
         oCEEsP/yDt6sFrhVWdojSRQr3aL1LYSqb9aE6yqvXwOLDrpr6cvm50Eoyfn4DKnNYcSS
         g35Q==
X-Gm-Message-State: AB4q+uEbuMjqTNjrvBcaorlF5pfnevvKehnIWEeIptCxB47qBOhjE3j2
	IxN02Z9/JpGZh4oUGrhtmngQLyou3spRa3lSEprtrR+FowwK32wwDZ6A66TWfzzctZo=
X-Gm-Gg: AZFdTZe4uDG03iGdCC1BM5d1cDUGMobqDUBM1Wf3djrxueSfFy3BUSvOhMQDX5B0OBA
	e5+wJYXC2i8jGnYJxS/8d7ZwMOIP/F7tRiU0PApM5Td+PAiUhiM4JIxJ4RPGop+d18rPwfZDdmY
	Mb6VxjFVP8WIOpiG/YMOCgIBRsICWwi9NUiod01t58CUvWGNK8JW4e2Z9EdNwq4Y8uzoQ61vg0G
	sQMOUR2EjpqoU1wNZZxTGcQWaAPTX/VpULwW5/9Ozk3SQIin8IFoTWUJRn9SmRnTMsedA6YLvEL
	hCH+Uc0nwCBXO/YNHM9OO7dbVB63Syyxg9Uz9tIqfqmhtKGQy1x9gx+OpFf6ipc7YfP3zc35Uud
	goRhnrDXWlRiSPXF9LYVeMEmiZVeIoe15R5Ur6qdS5agsQR66KKB+cAH0bunOqBOTTNa/3IKRA7
	dqCKHkv/Pd12SEvHkqoggZmuCkVQhMr2hsWsFv2p3lDKoGB+6vERBQ+QQXhgOfD12+gAWRyipSt
	uQMXncwG3R/j3AORK1hKNSa2tB4iQ0Rb83pd5rIN3H8PocmImGv0jSbr4mknx0KZpuJbv9L94Mc
	uum1F0+Lv6DfyDI+59ucjQxqx/b9J33J7ZczhE6C6cnpSk1zMG3IaAr4BDgMS3OSaH6n8Ju6jhV
	6PNdqzDziss6WbKiDC9QqHDMG1QCLXslDQFVMYhC5wvzZG1t2j9LNAwiuzDNl6xl2V5CBYj0JLu
	xg
X-Received: by 2002:a05:6102:508f:b0:7db:9530:8bab with SMTP id ada2fe7eead31-7dd5fbe2811mr1369793137.35.1797524341219;
        Thu, 17 Dec 2026 08:19:01 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc07ccfd2sm2829083137.7.2026.12.17.08.19.00
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:19:00 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 2/4] mgmt-tester: Check discoverability across suspend and resume
Date: Thu, 17 Dec 2026 11:18:47 -0500
Message-ID: <20261217161849.754040-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217161849.754040-1-luiz.dentz@gmail.com>
References: <20261217161849.754040-1-luiz.dentz@gmail.com>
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

