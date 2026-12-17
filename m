Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528840;
	b=ikny883w7iHWO77pKLi5xqMfpLYJzTvQK+fY6gSLshwMdy5qIVVyI3s15ZxakKM2GzEY
	 GdkH5UM2xblTm6sDji1Og3QwPgFAHDXkJl3pEVJdep5BlOhE789NOCns+acVIqTDOIRWS
	 hE17vKEWjBKeXnkdtWwvfUMEL9T8Wwv5u+s314Wdr4Y9X9sqwLhbAjxYXDzpBrnNVs61S
	 4i7TXprIaQGYxAgKZPOImSzhh75AVDis7mkZTf2mHSKkIZZaa4Rr8GMVACquH1yNPrlNf
	 KwtSpO0QMFUuf66uT70uGcVu/pJjdoQtL6+/1YLdCH8twPPXG3kkJdPZAVZqlFcskvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eK8zYqVSKKsvf+6kXcs0CtaM2m0ZMJpaOfSu61iDEyY=;
	b=hHhySBt45oucJ9vvckl6AU/fvNFHX27S7Rv4qPzf0N7jz0OHTJyfADlGyLZD8WhzLCaK
	 wCE/t6cZOAPPgKf9LY2duyqm7ZmJOV72/oicI3iYvZGFj5Uo1Bgn8mAzRJ1TeGzlhPj6h
	 4VgRA53fUdlGqw5fNaWfJGXL8tmLOFqZPeBBHbrP+B+kTGIW1mW6xnz2uSRu1+WDTrWlv
	 cIIKp72Rb+YQtM9E8VZ3iQ/uiQTncp20ynPoWKgHao8BsR2LsCH2iHuSMT15o7sCXu0kY
	 gYoNuiNEpQoSqd3Vd5oIdWYXDSh1nIm5Vew6AGAL9hJSTeb8FOHw8alNLuZuNfqvXVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BT2tbfN5;
	arc=none smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F6C6606A69D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 17:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F6C6606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BT2tbfN5
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f1c65634c3so192253e0c.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 09:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528839; x=1798133639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eK8zYqVSKKsvf+6kXcs0CtaM2m0ZMJpaOfSu61iDEyY=;
        b=BT2tbfN5mXsTUEAdjBtZGn+JIxAaGmGS63eYd+J9+uHMNpP85LYppS0kyBk3++bZAX
         bOmCEgdYquXSm7LhVstP4eVVjKIx0A19wTEJ4np6W2vc7N6R1QIVJuHOiKze2u2LOsso
         Maq5E9GSnt0a/hFvHmPQijXd+JSc74JQqROUdVeRyve8/OMa4AcNAf8P5GTUA0o4EHDP
         RH5ZEBAQYrgf7XOBRzg0OdGMFqG4aehGHXcv2WUvyOO+tlV325GhoSaWU4eyhjleX2DB
         SCDjgHlX3fJ8U1r3U1dMq/ckiBH5jSzvzT9a7GioNdgx/PDii/qXnpd0HoptM02ezY4v
         QCdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528839; x=1798133639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eK8zYqVSKKsvf+6kXcs0CtaM2m0ZMJpaOfSu61iDEyY=;
        b=KWJ0ktbNbyMSvN6PQBF+civaWDBbTgU70yea5uSHF2sAC0ADP3gstZ1AISYB2PHBsE
         gMZKBglUuMM/5o26F1AU8aNCwvRpcEHQCiS+LDRQdtszoGmCInBLFnK4kkzN2VPTl77+
         FDYrkwHhpNA4ZoOFAKGD91nsZBTRpWP+ndMP/hI+WmkvFNhDPXPIfJurzhfQdURlKMEV
         HNqpoLwfM7GZJ5q9ZGuuo+zUHb12tUpUSnoIwg8IKTsEwVco1Obbzmpwmj4ocvJUplO2
         Q+eyOVQo45Ix+BBCZyS6yEn8djIDg0xPdXujaMOJSParJ69IusXlTeDEuN2NnYJ5DOLM
         PbFw==
X-Gm-Message-State: AB4q+uF9UfyZp1T6QbgsLYmAD+Yts5lCN56w1E4rmAIosBCRdOP4u0Wd
	2yRK8YwY5ooNIIq3t4a9D/M+V+a2l4bH4HAjThwZA62I4IFsYr4lf1om4JrWo06yLao=
X-Gm-Gg: AZFdTZeg6FIrFgBH9VWLa+6W+GWGGnWFuzeFb6MYGOg01G9U+qIsJ2xC3dc0ymANGSO
	YxH6t2FumSybVcGE21Jnif42f2b1OicOO5ol/qJ128u1pEd/2CI7s//S6vbKREj5jcALK8mX/Rg
	TPgTKm96Kx8L4Sz8Do1x8WZrJk3LTvS21h99bVswf2QEx+EJO5ZRsYxbmPOAl3X/09Ej36oHy/f
	19y+CcFFv22ud47HTSohjFyzMqOV/AxLooJoPxN5Lfo0Ls2PJGfYRRfxpoTkUQRM8L149bAKsPW
	caCs1KjtsEaQnEi8eCxgvdkcDfZmyqGqfIChey4qTWlH1eTpXUUw9WHVXLiKwrBBUt1uRLhsin3
	F+3IlHLCz8yfKnT1rvOh9VDkwbVArvcqMjDXNeoENzfMUHaLh3hSSGz3UxFHSZ7nQTAokAym3ya
	RFoeKQSgkr9gGrpUT2uWokxU8MS7y+c86iQF43BI0Nnk1uAp0TwMvuS/SFAah+nMHewoq7iKFZl
	b/h76eQABU5PRSLO35M/7i8s4pYHqIgXBpnVCQ1ztqEt7/1/AkXRoV+iQkc4O+JuArsxjYFZ0i4
	Ie055z+FOeIxP+AnMtejyHsKfaxqW2lCbfoL851tY6dTTaHhGRguAiZubfdLb8BMAdoLH3RmuEk
	rh9ua6Uyb6GFxM+dWrcP257pLE/8rAMQIwVjdxlX4YqAydCOjkZE4V1/h1XzMjDGQABJAdw3tdG
	di
X-Received: by 2002:a05:6122:6b81:20b0:5ec:d751:a18e with SMTP id 71dfb90a1353d-5f1bfbace2bmr1112534e0c.19.1797528839013;
        Thu, 17 Dec 2026 09:33:59 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1c13f8aa5sm551557e0c.4.2026.12.17.09.33.58
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:33:58 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 3/6] mgmt-tester: Check Set Discoverable after a scan failure
Date: Thu, 17 Dec 2026 12:33:44 -0500
Message-ID: <20261217173347.918467-4-luiz.dentz@gmail.com>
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

