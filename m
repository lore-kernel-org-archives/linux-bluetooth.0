Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528849;
	b=G5mSrifQQVIWkZ46o/D6d/xqe0z2MCSlHDObgK2EHr5H5uWWMQKE7WiYjTtsXGqctPs+
	 GGLTbc4m+NXmYFPJ0D6A137EtkvP1yJObs/3z36A/h8KKYl/dps1Le6yxWn5cOrWVKfIg
	 nMh59rToIrjWvaYfmz/eoYyGs5PQZrogt5qFrNXWh6kM5o5G6N9Mpe68/dJ0MWesNQVem
	 wYzIskIv5Yathmx1Z642sMaGwNVXbgHvt6yR1bqIKZOFedklGq3hqVuzxXVgOi6txhaLx
	 g2YfOTQyhCdnOKPCAl3+uztmXfcnZtr/HB3IYquQhVOZayNNEz7CKvEyqnVk+f8ZJ7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Aid2MM3ACYZUFs+21ODlAj++9lGLTa/OEPnXAftT7N8=;
	b=F/0gUz+CQ6YsrmiLPErgKRZ47sAC2Qo8UhgwaBY6On/gc0UV+jjxMLSVf3PfahLOuL6+
	 c0L8nzEj1Bz0q5GtbZbGK2kI3wqEemT0BGfGAzU6WaGQkiogwqToQKAT7i0ZPVq8WHqOQ
	 yWzWNKERLT7hj58JlscVjnZK68DP74OeNv2c+4eBxY/u9tLXeN4serRPa5O1FWgPROCtH
	 v5NElOorXYkFe/T0acrK2LNeaac25f/vG+3c6Q3y3peCXQia6rn1aWGP9iFgtkknXsVLa
	 FkXkrFrQ7gJnJzG663eUAEBO2IVKBG46rCb6XFm+0RC19rPXfbmHTJpE1a1Y93+vF8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MO4051I1;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6919B606A685
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 17:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6919B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MO4051I1
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5c9e7731b34so558281e0c.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 09:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528838; x=1798133638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Aid2MM3ACYZUFs+21ODlAj++9lGLTa/OEPnXAftT7N8=;
        b=MO4051I1NJB9Df8D45X2HhjmXFpCeRrTP1JFI56L8ySD8b643zi3qTGWQJJDDGTfEn
         qTnwaVDGXDShtlZE1ZYaGpVotAiOfa50Kbamqli8ir+XQxvErmk4jdGaFCaHzKRcBdKp
         iDXtnSc30d/f/dHGm5c+Bou9+rb0GqP+GMRL6DxaWz5fUh++bsgfrhAbyF3ZkZaRyZQD
         z4RF+C52IvhHQif2S8bv8PurBlg6BWDV85VAbG7wxMWssC1ne9TlGt5d4wLUnlLmW8/D
         fFwwqdULd6dEqQZebs/EquQYx9OWmdbYSoAx8ZUJy9rtYXFI3FdcXB6XBz8RVfBQizmp
         mS0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528838; x=1798133638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Aid2MM3ACYZUFs+21ODlAj++9lGLTa/OEPnXAftT7N8=;
        b=XlUaMlYmuXlkOEXtbaqB5+9nW79dHHv/o4BQtkp6zhuomVheZ6v+4X35SF2Wbcvg53
         l1fdFuI/vD8DmEfEBTMHbxSUQCdbFejofrROWLap6fr7W6/nkWSTvGtGuThCmAIwre4L
         vyNZ/O84lC6Dvw6m9hMFCU5KL/DZmmR3c32v6ZTB65uaCAAX/2oJwtJBCKq5v5hLxtqo
         iFFHmNum07LNav/RC6fGCMfpkfsdNGwiqMTf/J6lSnZdGitTC8MbuQ4nkM2kb9hfNKt4
         fBXo8IkvyvB6S379IUrCRj2UJICYM+1rc4RqVBsGwFLOXvA7WAOs/ma2DQuZCFOHdBSX
         GyMg==
X-Gm-Message-State: AB4q+uFjJzdOQ/vv6oBQPmUc1ohFuFr4IN0fUV7p3995ROYTkZznGQ0L
	VWleMenRcF0OON3BgHPqlvkIwk5dQYTQ5xhhCedsdocvVIjwjCOcLRuou2lXC6AFwMc=
X-Gm-Gg: AZFdTZd/yvKw+1H8NCisIJ4gmj9Mi3hPZd+X8AjeoxXUuogzD5Mop/Qdve06QBBibRQ
	lWsbB2Ya9mBmZ1OLmm31Kt6aDErHz7DtWPto5J1ci33vskiwhYnrFSJ8ZsfUkP5jRwmunQE+Blc
	KNHInXhRDrK+bOXnTp11eckRIC22j8zI+BlA7cAeHZJSy68VwYl5mEphNOOwtv/dQFcRRyGpY2j
	4LiDJgJYwkmatQ2uzp8FE2CjeWOStZrZMQcKQksESIljgm635lEaZj4vlNcaHGSdF2NZiL6ayZO
	fhYZGj8lN65WYLhZ2qKaHmM+9XF8NAm3pQpzyVAR5rOa3od9Pxe4UiAWybyS6qkbUBixrPkFc/O
	F7K6Bcw5fnGLityke10avhLFem2H7QoiNFmcI6UA29i6W8M/cV8dhCSgrtSowRiFpP/yX4FpD/x
	tSRX5CNuAoKlrltgcERq9unWKALxSt0JUp3bApSbum4WuA9ScBfJ5aIXMzST73EGhJE0MopBm2t
	LLonzNNWpYCkLc/majyGh8fzr0ea+jg+kmUxxV0cS1+l04rKe+K7EjpHrc/lsIBkTDT+L7y1y/p
	AehCd0R8VazoJAV0gn59OIl85hIkSiNTeHcGMKNVJ9B32c3KLAWCqLTfKdU8XesAnI+nGULnSpP
	CU0eb0g78zBJtu4eZvVDP5njwRfTRxg4iEKs20La6shz8qsvDa7HG+oWa5jvHSBhIIHnknpRaM3
	sP
X-Received: by 2002:a05:6122:e449:b0:5f1:a3a5:f44f with SMTP id 71dfb90a1353d-5f1bfcd5418mr1586729e0c.16.1797528838267;
        Thu, 17 Dec 2026 09:33:58 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1c13f8aa5sm551557e0c.4.2026.12.17.09.33.57
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:33:57 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 2/6] mgmt-tester: Check discoverability across suspend and resume
Date: Thu, 17 Dec 2026 12:33:43 -0500
Message-ID: <20261217173347.918467-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217173347.918467-1-luiz.dentz@gmail.com>
References: <20261217173347.918467-1-luiz.dentz@gmail.com>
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

