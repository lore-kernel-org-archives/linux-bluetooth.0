Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524343;
	b=saJN9ttd5dEYZs8wujzKqI/PRH5wJ7NIINW4i9Hq1Kyxg+Q5G2PNQHmyBHrVXrlY+BgC
	 DItfcBMehbcWhPwM6rbHBXWEerH34I2EXv7KOZ8TAibT13LgGLrsF363+mIPUJjEAnyWT
	 S+fGw16OLpzBL0UqhZgvhjp04AGoK+EVbOUZOK4oNHhjleFmJecLfMGyaITOABMf03mGR
	 4HG/Z1ZGhEgvKKpxWjnZ8eLPp1VW7qwXN75w8qcIccViJc24jkdOkCNLkxa9BPXkxbwem
	 ZspkrUQb5QwFAAnEd8VJmk42/f55AefKNlV9yT4m08fKv0jPA/E0BqoLOV4REfTmMqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eK8zYqVSKKsvf+6kXcs0CtaM2m0ZMJpaOfSu61iDEyY=;
	b=h7gT0qkmqMsJca+W1wySGmiP6EijY/QgQN8oCjpyKq5ANHc2Qw5uV/Gj/wBaV43J2dY0
	 AXmq80g331bSwn3mx8do2Lzs+MCfV+LjPTTXiE8opxu7zY8r2k7+2WtBy3EG8MkE+WCAR
	 iO96a5Rrdq+ZMNPbLqxPi3stLuXZN6Fc/RDaJ++8OenfmyYfV634B7KUkfvENFuE5nGA7
	 mXaO/l03fnEeEDNrqO3dd9PyKYPfifrLe+Zv2jS2oIZVimGCE75tFfQyaXpXqLfAeR56f
	 UJIjB2D/c+o1DhvlW4YGXgi13Z5CzSnO11ZHN4MEuyj3v2vmiIBGi7O8xRlJc+hYiyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghIu89zP;
	arc=none smtp.remote-ip=209.85.217.45
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com [209.85.217.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F29606A329
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 16:19:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16F29606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghIu89zP
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-7cc2bb73cd9so282184137.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 08:19:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524342; x=1798129142; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eK8zYqVSKKsvf+6kXcs0CtaM2m0ZMJpaOfSu61iDEyY=;
        b=ghIu89zP5rqalP37DxzdIoz9VxfLTllBM45jBxS6YkvLFrZbQZGMLdFGpQCbUd6vlb
         J0b7vu2a1zsAXGyEYo8qxaGX/FlJUppPJ6AYhYztjOO7o/PpFRy2LJXrf764livTvjk5
         Qx6V0Zm7XgrEflaBLKTPDZDZCtQiOBRKwSF2Vu32r4WtepeZkgWxe1qNRxG7911H0fZU
         ln+uOPjRzkESEqR4cavn62nZaHzfsqwF0JPmx1QfLD8i8/P6dJYF24t/FwyfPkpHwOOh
         rEhju8gQRe6IrtNmOgM/pN42mwo/rjijRszYzUFVd6RcTI2TlH/dRQg+PP5uFyqZfnc2
         zKUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524342; x=1798129142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eK8zYqVSKKsvf+6kXcs0CtaM2m0ZMJpaOfSu61iDEyY=;
        b=MiDr73KmFQLCfDUQi7HSim8CqeLBMbE2AbK4wCgtJ80hNus/o4LDSHA4OpXkavqG0C
         EKEkHhV9rSMp7Jz8ocIYRQzpHJT/ANv7P7qHCmOXdniqCAid3h1AG2qz00XN1ghll1vu
         ml0fkawtIL/dbvy2MqsVWvstn/kd0Xqc2i1/4EkIbDXKZUxcSWZQqOBnhKPsMz08XxVu
         uXzC4xipmRRLLJ/zMuG1Ar92zrS14BtBwsZu8KY0I9vHgShWJrJz7WN5DsvW3BgL2sMV
         F3haJBqjsm7/W4rPL/qy18h9vHRvtvqGqOy99Wjh0IJMwF3wNPeelipiAIc7cMP+BfVL
         hO2A==
X-Gm-Message-State: AB4q+uH5zLUKxCsFnavUY8fUwqwVdqaQ9dMIWRFbHb1L+QueXfp3dlUr
	NirHojDlP35vMe/ShvDNSRnp+mZQmNgx+ZbCE0Nr7gwMBJ8VaHCS1zyqObE4kHOGBbo=
X-Gm-Gg: AZFdTZe8sQTa5xGDg/WE7QAxhy0tdWJ8BolkvfW72zSOVwpftDjlGxdpl+feDPOqv1G
	6bd/mP/e63uiQb90eq0xXtXIOjQLHBNo/ZLkuXq7/K1Kiznxnx7/40yFALDWTT8Fc4PJVzBL5HA
	S3QYfastE+s2A6VJf40Lm7vHWuuE1CSrzGOICHgzxKIBOiN9U0qT19LLK9EwddMDhS5O/k1QtwP
	buyAZbUpqwlYM1uW77nVfNv8zjTygYnsnQEU4vMl/M69PP4clC2YlTbu3CEmtSPhNt2fW5T9QSL
	TPbNpdnrrHhQSzKw1kXsMfY7C/gW6RWlmx7X6aii8pt/1MNzaKAb94RlYEQJpt9ZI2vhzsjP0dQ
	1JKnJxaAyGQYtt6Qmh/vTydluizV6AGWh86iQx9OWqu32hI7PSPOAO1RHSLRcWBbKwcbb+QVpd2
	rWcKRTSNN60NKMW2dfQE8YKZTk0X8aSRQj+uocVaHPx036BrIgqAQTIwyWRwGC8Dq3jznLAE6CS
	45g9tg71iERKB/C85UT8cBmhmE6p4uAtMqy1zI4iDLA/8z5xzMN5BZJLK1EBc54XQn5kHM3RBDb
	jPUAYz5oAGSpOJhV1DLSB47DgdVPRNcCbx80GmuEBW8Lf03xfH4Ug37zW1JDxa7WhQQWC/yf9Jw
	J2T4nTYI1x0xJvA2sSNM9osIvS74lC/8cjmBci1eCSU/qowrCB+cyXbEsU5dmWAIxb6ksl1vohF
	T+lg==
X-Received: by 2002:a05:6102:5347:b0:7db:320c:8f1d with SMTP id ada2fe7eead31-7dd6c1c1bcfmr1082722137.20.1797524341871;
        Thu, 17 Dec 2026 08:19:01 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc07ccfd2sm2829083137.7.2026.12.17.08.19.01
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:19:01 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 3/4] mgmt-tester: Check Set Discoverable after a scan failure
Date: Thu, 17 Dec 2026 11:18:48 -0500
Message-ID: <20261217161849.754040-4-luiz.dentz@gmail.com>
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

Reject Write Scan Enable before the emulator changes Inquiry Scan.
Require a retry to program the controller and a failed disable to
leave the original limited discoverability timer running.

Assisted-by: OpenCode:gpt-6.3-astra
---
 tools/mgmt-tester.c | 71 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/tools/mgmt-tester.c b/tools/mgmt-tester.c
index 205d3baaf609..b25037a4aba1 100644
--- a/tools/mgmt-tester.c
+++ b/tools/mgmt-tester.c
@@ -14313,6 +14313,70 @@ static void test_suspend_resume_success_10(const void *test_data)
 	tester_wait(2, trigger_force_resume, NULL);
 }
 
+static const struct generic_data discov_keep_timeout = {
+	.setup_settings = settings_powered_connectable,
+	.setup_send_opcode = MGMT_OP_SET_DISCOVERABLE,
+	.setup_send_param = set_limited_discov_on_param,
+	.setup_send_len = sizeof(set_limited_discov_on_param),
+	.send_param = set_discoverable_off_param,
+	.send_len = sizeof(set_discoverable_off_param),
+	.expect_hci_command = BT_HCI_CMD_WRITE_SCAN_ENABLE,
+	.expect_hci_param = set_discoverable_off_scan_enable_param,
+	.expect_hci_len = sizeof(set_discoverable_off_scan_enable_param),
+};
+
+static bool reject_scan_enable(const void *param, uint16_t len, void *user_data)
+{
+	struct test_data *data = user_data;
+	struct btdev *dev = vhci_get_btdev(hciemu_get_vhci(data->hciemu));
+	uint8_t complete[] = { 1, 0, 0, BT_HCI_ERR_COMMAND_DISALLOWED };
+
+	/* Reject the command before the emulator changes the scan mode. */
+	put_le16(BT_HCI_CMD_WRITE_SCAN_ENABLE, complete + 1);
+	if (btdev_send_event(dev, BT_HCI_EVT_CMD_COMPLETE, complete,
+							sizeof(complete)) < 0)
+		tester_test_failed();
+
+	return false;
+}
+
+static void discov_rejected(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
+{
+	struct test_data *data = user_data;
+
+	hciemu_del_hook(data->hciemu, HCIEMU_HOOK_PRE_CMD,
+						BT_HCI_CMD_WRITE_SCAN_ENABLE);
+
+	if (status != MGMT_STATUS_BUSY) {
+		tester_warn("Expected Busy, got %s", mgmt_errstr(status));
+		tester_test_failed();
+		return;
+	}
+
+	/* Retry a failed enable. For a failed disable, send nothing and
+	 * require the original timer to turn off Inquiry Scan instead.
+	 */
+	test_command_generic(data->test_data);
+}
+
+static void test_discov_rejected(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+	const struct generic_data *test = data->test_data;
+
+	if (hciemu_add_hook(data->hciemu, HCIEMU_HOOK_PRE_CMD,
+					BT_HCI_CMD_WRITE_SCAN_ENABLE,
+					reject_scan_enable, data) < 0) {
+		tester_test_failed();
+		return;
+	}
+
+	mgmt_send(data->mgmt, MGMT_OP_SET_DISCOVERABLE, data->mgmt_index,
+				test->send_len, test->send_param,
+				discov_rejected, data, NULL);
+}
+
 static uint16_t settings_limited_privacy[] = {
 	MGMT_OP_SET_LE, MGMT_OP_SET_PRIVACY, MGMT_OP_SET_BONDABLE,
 	MGMT_OP_SET_CONNECTABLE, MGMT_OP_SET_POWERED, 0
@@ -16696,6 +16760,13 @@ int main(int argc, char *argv[])
 				setup_suspend_resume_success_10,
 				test_suspend_resume_success_10, 6);
 
+	test_bredrle("Set discoverable - Retry rejected enable",
+				&set_discoverable_on_success_test_2, NULL,
+				test_discov_rejected);
+	test_bredrle_full("Set discoverable - Keep timeout on rejected disable",
+				&discov_keep_timeout, setup_command_generic,
+				test_discov_rejected, 4);
+
 	test_bredrle50_full("Resume - Expire discoverable timeout on suspend",
 				&suspend_discov_timeout, NULL,
 				test_suspend_discov_timeout, 7);
-- 
2.56.1

