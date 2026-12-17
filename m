Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528843;
	b=vvsrRdZePFYn5K4oBIhvZkhd6WoWkDXTgXw3r0utw1cPARTe+hcp/4VGluW6v7170POv
	 lvMDnmcM53Cu10ci0Cz2O6LgMCbmQywTLvYGuFVGXiIieA3P0n1fzf7QiK/cr2i4VNdAU
	 TTRvJjHbcypjac3PS6+3vO9BjbnexRuZN6DaVJw9MiyHoAcNY1NZzAZSNMbkvUbnHSUOq
	 veR5zl2UJm0ws0IO1IMu97in83Om42Ow4grjZ/7G9bdKUTcuIWWt+HEXrn7fepkwwyD/T
	 udDhy8arVyKgBXxyyTxLlzNFlmrH42g/yopD4QJbeHprKVd1lOhGRKNyWKIBHWPqoOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dFRCc9CNehNem1OCvpJ98DkcNJDw+kclF9WjwnBzzjI=;
	b=k9c7ft1468Yb81mbqwULPCi/wxBBrge5LG6A6CPWPxvRSXeqHskcR2Y4399m5w6QRtJG
	 Gn9kOYHRZfKyx/+ZxOjctMaGXz86+M9GVLYqZ4xfnZxo+erQHZte1bBZ9oeZzZs/7QUpN
	 NFCP3+lfID9eyN7SS22czD6rw+PUoFUm7Q4Ytc6i/6O9/+NDPjl9pFd2U4yGDlVNTWlRy
	 3S2DDkucyxp+wEOexFpzAxWS61+g72ieR9m0MdAMucugRg2xA2HcE+cLpzhskyXkGk2jC
	 4LVB6/1Wr+pVck5Y9dciYlS76S4P0vk6fmbVo/D1xA4iujNrg47fdzQ2aoKRIWjjvjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+VoFM9W;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC57F606A329
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 17:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC57F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+VoFM9W
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5ecd9a400cbso613221e0c.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 09:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528841; x=1798133641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dFRCc9CNehNem1OCvpJ98DkcNJDw+kclF9WjwnBzzjI=;
        b=f+VoFM9W2Jxu1SOf3Zu2SX67DBM/P4IfEFcRaldz6WbaVuOsPPkhgksdKj6TjO/dYZ
         stBLmUwdK2mhforLStNWdw6JXbZJXsOsYJAhKKeHHrRk0qGtVkRrRH6A0gWzmXktj3YS
         gfDhBD+0+y+WaA7ao6lm5iw+Q52+C2Vj30AMMl/UBur048t2ULo3IKgR+BIhal04zCNZ
         WmX+9VF4ytnENGFRU5tWjcyUPrZ7/My/s1nXBDNgibSToMX8f+eopcvzrB+bom06GQzB
         WTPr+RlogvErKt8kq5j1ZRfZUvCOsSAXZFOsAAaq5Gk+5nsayJsQLeVkEhd2/WjFuXEi
         WHmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528841; x=1798133641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dFRCc9CNehNem1OCvpJ98DkcNJDw+kclF9WjwnBzzjI=;
        b=hd9It6J04ZTTpQVAWJNITEoahOLu/2/9PJQPbdgjHMvyfjyme40ywcyB/PLyYDfBVr
         Hl+eoB7Dcc1qEFlhRm9SpM0kyp0QIrqlY1KgR5fX0EPKIZQYKufUgNtxzgJt710KX7ha
         qeYeWi2qTM0nicKjgckg4x/a31UDPTLzPfi6TwXmMF53rhcmBE7d0GWCj58tJ73vEdf7
         Zbyyb9uMsfSQjc0TNEtwgI8D+ZSYSfztx3LWYpAN7pxF9/Fevsb3d8GTa1YPoB4qQqMx
         D2oFpq3KA+4wXhs0pMilALtHqaKJEK3U2zCUIXF647XdOoAM/nAzbrW4zfWU6sU6PfWh
         ln0Q==
X-Gm-Message-State: AB4q+uEo466m6SKSB3yXdcjBoSdNFHmqYqKIrhQ2+OjWe/feRXP+tFaz
	e5S921KKI4nnjbDHTeVXfCD5M/pSwSXol6FKTpnp7PhqNNCakjrMcMVJgPUU3EPFj3s=
X-Gm-Gg: AZFdTZcKC3/oqINVGDoZGga8QvvKjOgx+YP9oiOKvBmJ/O/ar/lB3DCJIvAzZbhBIzp
	OeGMj58SXyxWS+1YS0eIpvReASnnjz2oLYzYw0UcwtTw8NoPg94LI1dJ0kj3NDMADm14UDw+aDk
	i1zXzUPRyz00l5ISbYUgzrhpjNu267lP6ypvOCdHHVG/Gbkq2Gr9/l59dMAboMfD5APPsCo2JrI
	2x24TXW5+SOQvVci7XLCSt/cNjwPyEpkWfKfB819v0oEldPhxeVx6g+LCoSlMU8WmNJ4Jb2wXRy
	9kD3uNUf667XA9WfKEVBPC00UK4QOpc92yC/n1c8yA1VuIRnUV71DYGHD96E8Oc8g2PJsPnqiYy
	2AgLJaUQXDMOmHUuUjVI2Xcd4MDQT48sIAVyRiQztrcM0wHx33FR4B1LD5cPA0IOau48kiUKQJu
	ufmy686Sq9iAjxu9xRAfHQVIf1Xppe5fCizYMzAeiOGFMok5EnGh1+Fb7RBjSFeMW0IIgld9SRS
	u0GfysAa9QiVD8DPCAXa9WmLvlU1KJ66b5l8YAsbM/znGXSacbdFmDVgxSpaeTY++ONHcn8E3Cz
	ajMVur9z0VF86ksJtx3T0w/GnihHVaBA3WDSlhTGS3XkWelGJ7Blpx/XZuseB2WE9QW9ho0EBqW
	mk706zuCEKHOswrymieuxOFOai+OMKEWj/KuBNJ578lHCzO4LaE9horRMYh0xo8hrvxdY7YOkge
	ZI
X-Received: by 2002:ac5:c98e:0:b0:5f1:c5e3:9ce2 with SMTP id 71dfb90a1353d-5f1c5e3c2f9mr938477e0c.18.1797528840643;
        Thu, 17 Dec 2026 09:34:00 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1c13f8aa5sm551557e0c.4.2026.12.17.09.34.00
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:34:00 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 5/6] mgmt-tester: Check rollback after a partial discoverability update
Date: Thu, 17 Dec 2026 12:33:46 -0500
Message-ID: <20261217173347.918467-6-luiz.dentz@gmail.com>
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

Reject Write Class of Device after Inquiry Scan has been enabled for
limited discoverability. Require Inquiry Scan to be off again when
Set Discoverable reports the failure.

Assisted-by: OpenCode:gpt-6.3-astra
---
 tools/mgmt-tester.c | 47 ++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 40 insertions(+), 7 deletions(-)

diff --git a/tools/mgmt-tester.c b/tools/mgmt-tester.c
index 78164d511677..cf5a3655c4f5 100644
--- a/tools/mgmt-tester.c
+++ b/tools/mgmt-tester.c
@@ -14331,14 +14331,22 @@ static const struct generic_data discov_keep_timeout = {
 	.expect_hci_len = sizeof(set_discoverable_off_scan_enable_param),
 };
 
-static bool reject_scan_enable(const void *param, uint16_t len, void *user_data)
+static bool reject_discov_cmd(const void *param, uint16_t len, void *user_data)
 {
 	struct test_data *data = user_data;
+	const struct generic_data *test = data->test_data;
 	struct btdev *dev = vhci_get_btdev(hciemu_get_vhci(data->hciemu));
 	uint8_t complete[] = { 1, 0, 0, BT_HCI_ERR_COMMAND_DISALLOWED };
 
-	/* Reject the command before the emulator changes the scan mode. */
-	put_le16(BT_HCI_CMD_WRITE_SCAN_ENABLE, complete + 1);
+	if (test->expect_hci_command == BT_HCI_CMD_WRITE_CLASS_OF_DEV &&
+			!(hciemu_get_central_scan_enable(data->hciemu) &
+							SCAN_INQUIRY)) {
+		tester_warn("Inquiry Scan was not enabled before class change");
+		tester_test_failed();
+		return false;
+	}
+
+	put_le16(test->expect_hci_command, complete + 1);
 	if (btdev_send_event(dev, BT_HCI_EVT_CMD_COMPLETE, complete,
 							sizeof(complete)) < 0)
 		tester_test_failed();
@@ -14350,9 +14358,10 @@ static void discov_rejected(uint8_t status, uint16_t length,
 					const void *param, void *user_data)
 {
 	struct test_data *data = user_data;
+	const struct generic_data *test = data->test_data;
 
 	hciemu_del_hook(data->hciemu, HCIEMU_HOOK_PRE_CMD,
-						BT_HCI_CMD_WRITE_SCAN_ENABLE);
+						test->expect_hci_command);
 
 	if (status != MGMT_STATUS_BUSY) {
 		tester_warn("Expected Busy, got %s", mgmt_errstr(status));
@@ -14360,7 +14369,21 @@ static void discov_rejected(uint8_t status, uint16_t length,
 		return;
 	}
 
-	/* Retry a failed enable. For a failed disable, send nothing and
+	if (test->expect_hci_command == BT_HCI_CMD_WRITE_CLASS_OF_DEV) {
+		uint8_t scan = hciemu_get_central_scan_enable(data->hciemu);
+
+		if (scan & SCAN_INQUIRY) {
+			tester_warn("Inquiry Scan still enabled after failure");
+			tester_test_failed();
+			return;
+		}
+
+		tester_test_passed();
+		return;
+	}
+
+	/*
+	 * Retry a failed enable. For a failed disable, send nothing and
 	 * require the original timer to turn off Inquiry Scan instead.
 	 */
 	test_command_generic(data->test_data);
@@ -14372,8 +14395,8 @@ static void test_discov_rejected(const void *test_data)
 	const struct generic_data *test = data->test_data;
 
 	if (hciemu_add_hook(data->hciemu, HCIEMU_HOOK_PRE_CMD,
-					BT_HCI_CMD_WRITE_SCAN_ENABLE,
-					reject_scan_enable, data) < 0) {
+					test->expect_hci_command,
+					reject_discov_cmd, data) < 0) {
 		tester_test_failed();
 		return;
 	}
@@ -14397,6 +14420,13 @@ static const struct generic_data suspend_discov_timeout = {
 
 static const uint8_t limited_timeout[] = { 0x02, 0x0a, 0x00 };
 
+static const struct generic_data discov_reject_class = {
+	.setup_settings = settings_powered_connectable,
+	.send_param = limited_timeout,
+	.send_len = sizeof(limited_timeout),
+	.expect_hci_command = BT_HCI_CMD_WRITE_CLASS_OF_DEV,
+};
+
 static const struct generic_data suspend_discov_limited = {
 	.setup_settings = settings_limited_privacy,
 	.setup_limited_privacy = true,
@@ -16998,6 +17028,9 @@ int main(int argc, char *argv[])
 	test_bredrle("Set discoverable - Retry rejected enable",
 				&set_discoverable_on_success_test_2, NULL,
 				test_discov_rejected);
+	test_bredrle("Set discoverable - Roll back rejected class change",
+				&discov_reject_class, NULL,
+				test_discov_rejected);
 	test_bredrle_full("Set discoverable - Keep timeout on rejected disable",
 				&discov_keep_timeout, setup_command_generic,
 				test_discov_rejected, 4);
-- 
2.56.1

