Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276342;
	b=a4AGV3hhbZf1Z4sffepChDMfXnyHQQC09dLywjKqVxLNB0uy47oo4f4GNxTwrBFGNeKe
	 1vP80YIikdhP3oTdi2o/T+lrqBo9GWWu5Zccu4/DnOinNOJ5JqIqNISB/gR6x0wNLWAVd
	 ANpwWhAVD9aWGGUX1F2IXyT+Gh6y0fzeOBV/2ZcPKarU0EIsV45vyEGjKj5VUq6D0tFd9
	 R5LHDeAS3GEf28QoaMmCayGVxcXR0JXxVtx640EXBtSOZEkNL5xa2MDaG2zykCWE85Olx
	 Zp6u9nMtNxuI4FE+VS3vpOXeIxD8t+XUEXFeVuf3FEODv/XJeKk3q28nILakNC1upCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OO4VBpdlY9yY3ESMGjWzjkJdQ7KRTWnJ1Zpi6EJOt28=;
	b=pYWSae01lYXlmxrFz7BTU10PXQwfJrZ3t943KOLPX4WXOYAdhz30Ttu0MeSx7sGgTpZk
	 fMEcB4XqU7Hm/7HQwEalrejcs5tHFTFzt88QSPtmbIBBGA+MvnXAMgjCXQrvLnDruQiH7
	 J2rvZHdPwoZ9v14yfjgnmK9tvUCfhQM5H4Nl7IYpw3wUXo8y3QXhDURy1P10ZKYclDJhX
	 5TR660Y43eb528pEHqDLqEj0xnpeFrdLdVikhohNsDKCmbq1gCu5hEgU3PY1lTOpBb3Eq
	 fFYcodcF4xhduzzXM18LR2XdIOKlBGNlvGBkHE4O+prjnvo5+ZNmSOjFLUGzGzEczig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nt5agEhF;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3BA606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 19:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF3BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nt5agEhF
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5ee36376a0dso1848211e0c.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276341; x=1797881141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OO4VBpdlY9yY3ESMGjWzjkJdQ7KRTWnJ1Zpi6EJOt28=;
        b=Nt5agEhFAGgbLQwfXyUDATbMdknBGoXwVEgi0xIGyXsXSfyDEcLQOBVj6emegioW6T
         cvA6S3eZXDQzLG5d7FMJT5GKn3jC3PQ3n9ZRmqs+0nNUh7ePhEXe+/x/nZKnz9oLIpSx
         vm3b2/gJPneNWNp6LsLcdPM2SjYkPTYR1NX0gi8/FMv5s7LL7ss/fmf2t5xiqn3I1Lpz
         LVgnxPcabRkyYEl7cl6XGQ2UIdqtS9DdwJn9dZlV3m6u1hYBshW/0zV7A6rE8E17QdEK
         RZJTZz25fzKxfeODKU4bw6zo9sPuzIrm5RnhgTHkqpBn3Grv8IVqZbkZLdncnWjT2tuf
         02Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276341; x=1797881141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=OO4VBpdlY9yY3ESMGjWzjkJdQ7KRTWnJ1Zpi6EJOt28=;
        b=hg76WosVWmdfQ/UU0aREjwuaWDBNOS+lSRis8HUaBha/M8R60xKEbjqaCzoSjqRQUI
         TFUBiy6i9eR/YVLvcUi3n5T5zZKDSPPeB6x0Wp3NvqR1Mm1gDhSlN8cW2dr1O6aqFs+w
         YayQKinic+iv4/5IJXWy/gEUakY+ZDBOufZwVAw1hgSXSlEaZO89IjhkDyclaKIECRJp
         PExrWxsSU2MRng1jahn08sIZCJti+w/L55fM7sdZmOHAHyv04+pt+jIaRGneZhYGTRzL
         CrGop970M/DexPw6Kd2tGTvvWKgUB+fx3z9WIjjvzuu2n6L0hE4I1115x/9WRP2fZuo1
         uF8Q==
X-Gm-Message-State: AB4q+uEZTW/4/4O8iY0+48f6BeBxxjL4uzIhq2fyfK4bYgbhigo2TbRr
	BlZES1RjY4FZHtXa5gNA2l60XwPu/Eam7KzO6ljRW/EGgYLv1Q+znngFslPakgQU
X-Gm-Gg: AZFdTZe9QlvTwvTLD3Ft283YFz3/u2wHoJCFpQT4C7xVX8Nprrk6vubCgitmGd4ZyxR
	+Ei5SitHQQ+wnWZw1r5xJnMBeXE56AtF+8SH3IyMdX1G0xPzsPV96BIlpUFSA+9VRvk864uI0dh
	hQSwNNcbuhTlIyHRTu5vUDAiS3ohUz6+3Jb4fEDQiSHbzo8iXZTzLK+FNaI5YVvz07eBfXhtK4Z
	Cs/sMeheZodMzHiJNpmO5vdeqjdgwkAAZzhQmtBKlTOR0Tqgl84A9Z94I+XBvHUxZqpRkK571Md
	uPsLoirmNZkSrlu+udqpP7BL8tdkrNgA9a5Ki7NT3NFVeAX130YTVwYs/JdpqIGmHuYAw/5A+7L
	qsLxKb6QdrGhWsQVgPLMsVEWwav3NcXQ/2HLmASYcHoMCu4XiW8UbSbpvz86zn1MYrjD4KdX2wO
	OvbJdrcdQMcMoKbqrd5tQhPB56scc4JguGJ7JeiDUK3otV3aLyeFGzakjIUv2RqBQZM1m+OoZFg
	vOrNAOfMylbFBNwlaxftu+2RH/K28oc50FtXWv85A3o1UbQZjPqStPGaM6/os/Y2k0mVR3hu8Nn
	FuvYx+YTvtQTgMerE3cSIZr8KWqP9dnB4g5wR7Rbydmfi8DCaXEdKBM2uwxIfEntPG6iM1vVfX4
	kRoUK/qOXHYbPepQv9LBdbAlDVBqDtA0//iW4vQtLSlpCT477Ro3vaqc=
X-Received: by 2002:a05:6122:3113:b0:5e8:c908:d60a with SMTP id 71dfb90a1353d-5f18027749cmr3821290e0c.9.1797276340880;
        Mon, 14 Dec 2026 11:25:40 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17df326f9sm2109327e0c.3.2026.12.14.11.25.40
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:25:40 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 4/4] mgmt-tester: Test discoverable timeout during suspend
Date: Mon, 14 Dec 2026 14:25:27 -0500
Message-ID: <20261214192527.1170503-5-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214192527.1170503-1-luiz.dentz@gmail.com>
References: <20261214192527.1170503-1-luiz.dentz@gmail.com>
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

Let discoverability expire while suspended with limited privacy enabled.
Check that the controller receives no discoverability updates until
resume and resumes advertising with an RPA, without discoverable flags
or Inquiry Scan.

Assisted-by: OpenCode:gpt-6.3-astra
---
 tools/mgmt-tester.c | 146 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 146 insertions(+)

diff --git a/tools/mgmt-tester.c b/tools/mgmt-tester.c
index acf40b8a2aad..c06b60cd72ec 100644
--- a/tools/mgmt-tester.c
+++ b/tools/mgmt-tester.c
@@ -80,6 +80,11 @@ struct test_data {
 	unsigned int settle_id;
 	int sk;
 	struct simult_discovery simult;
+	bool suspended;
+	uint16_t suspended_cmd;
+	bool advertising;
+	bool discoverable;
+	uint8_t own_addr_type;
 };
 
 static void print_debug(const char *str, void *user_data)
@@ -371,6 +376,7 @@ struct generic_data {
 	const uint16_t *setup_settings;
 	bool setup_nobredr;
 	bool setup_limited_discov;
+	bool setup_limited_privacy;
 	const void *setup_exp_feat_param;
 	uint16_t setup_expect_hci_command;
 	const void *setup_expect_hci_param;
@@ -7851,6 +7857,9 @@ proceed:
 		}
 
 		if (*cmd == MGMT_OP_SET_PRIVACY) {
+			if (test->setup_limited_privacy)
+				privacy_param[0] = 0x02;
+
 			param_size = sizeof(privacy_param);
 			param = privacy_param;
 		}
@@ -14276,6 +14285,139 @@ static void test_suspend_resume_success_10(const void *test_data)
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
+
+	switch (opcode) {
+	case BT_HCI_CMD_WRITE_CURRENT_IAC_LAP:
+	case BT_HCI_CMD_WRITE_SCAN_ENABLE:
+	case BT_HCI_CMD_WRITE_CLASS_OF_DEV:
+	case BT_HCI_CMD_LE_SET_ADV_SET_RAND_ADDR:
+	case BT_HCI_CMD_LE_SET_EXT_SCAN_RSP_DATA:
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
+static void discov_timeout_suspended(uint16_t index, uint16_t length,
+					const void *param, void *user_data)
+{
+	struct test_data *data = user_data;
+
+	data->suspended = true;
+
+	/* Let the two second discoverable timeout expire. */
+	tester_wait(3, discov_timeout_resume, NULL);
+}
+
+static void discov_timeout_resumed(uint16_t index, uint16_t length,
+					const void *param, void *user_data)
+{
+	struct test_data *data = user_data;
+	uint8_t scan = hciemu_get_central_scan_enable(data->hciemu);
+
+	if (data->suspended_cmd) {
+		tester_warn("HCI command 0x%04x while suspended",
+						data->suspended_cmd);
+		tester_test_failed();
+		return;
+	}
+
+	/* Resume with an RPA, no discoverable flags and no Inquiry Scan. */
+	if (!data->advertising || data->discoverable ||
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
+	if (status || !data->advertising || data->own_addr_type != 0x00 ||
+						!data->discoverable) {
+		tester_warn("Expected discoverable advertising with public ID");
+		tester_test_failed();
+		return;
+	}
+
+	trigger_force_suspend(NULL);
+}
+
+static void test_suspend_discov_timeout(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+	const uint8_t discov[] = { 0x01, 0x02, 0x00 };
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
+				sizeof(discov), discov, NULL, NULL, NULL);
+	mgmt_send(data->mgmt, MGMT_OP_SET_ADVERTISING, data->mgmt_index,
+					sizeof(adv), &adv, discov_timeout_adv,
+								data, NULL);
+}
+
 #define MAX_COREDUMP_BUF_LEN	512
 
 static const struct devcoredump_test_data data_complete_dump = {
@@ -16473,6 +16615,10 @@ int main(int argc, char *argv[])
 				setup_suspend_resume_success_10,
 				test_suspend_resume_success_10, 6);
 
+	test_bredrle50_full("Resume - Discoverable timeout during suspend",
+				&suspend_discov_timeout, NULL,
+				test_suspend_discov_timeout, 7);
+
 	/* MGMT_OP_READ_EXP_FEATURE
 	 * Read Experimental features - success
 	 */
-- 
2.56.1

