Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276341;
	b=sah1DBcfZNKB5jXBOzHO+7Pop6J/U2/gcqrJ+G6aB1DjTjmZmuu8CfEzxPQzE/Icf+sv
	 hkfkq2El/uZ6iW8MjSmE+1L3T1poE1Oahoaj4bjIzzk5bQUgWq88pJWDEixZTMCdUZk7Y
	 C5ioEQzKHKi8sAFFJN9Q8Oyy4n0zLzCrWmyRWKDm7CW+WPULORrWnjbm8AEXzAoi3mqGW
	 wJy5d7uuLvF1NOyyGknHIIVWuxfuSqIC+ohGn78JlPneIziqtweE3YB5xB7dG+VvXt02x
	 CT6DK4ZDJyLuBD3VvTZl8BCDJ/eemOgsj+jSkjqqu6ziTv3huN1CXjT1HyhUwLl/8TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hNvM+NTW5BHKL5+4tPDJCvgEBCMDJAvC+9S4aqMxkAQ=;
	b=m71m4K65hZbJddDdyteg4nQ8cvvvdYOzJJ6JM2DbLWO37IDET3bkm5IJpNkTzCEvSf0M
	 Is+718MrsRCuukUM+n0QoAZZbXLMaTzB/9iliW/9+lBVC152/y6PeilHrtAYQ9RiqD2VU
	 i/TgFqAfAGjKF/lBPG15ZdhDRxGYoc7D6pcAAKXVaFqDE3ynC7Bb06ffy4RO/YbE0LpJl
	 D9mZrGWut2fB2HNR2hm63FhF55sB5wnBoDKOrdBVMmVDBtcg5eZq1fF+Hco8Gt+GeHpA8
	 QEbDMpKTeTBFHtgQO9eJmywQ4YDkOIKjjUxd1FTO2WyiZybhTp8R3ZD+m6a+UVHcfEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UbP7GhoF;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E101606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 19:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E101606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UbP7GhoF
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f19b5ddf98so230675e0c.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276340; x=1797881140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hNvM+NTW5BHKL5+4tPDJCvgEBCMDJAvC+9S4aqMxkAQ=;
        b=UbP7GhoFP4/24eD5VQ/tnK50uRvg/G1ZCdpJTpNY4JWN3IvMTNYAp1u/jTzq/rqoUk
         UcHvRy29B7vpdfdH9ovgAet6bm75M1PayQJ6570aqz/S9ECwffxjHPdsuHGjvYkPhMpJ
         KCsS/dQaUoAe9VGt+pVrjCJfW7J9OpJb4VdTIPBrrRi4nRLBkVNSkfHB2g6XyhPVto7F
         rrK75r91H/+2KrL9VP5rQf//tNF0XbewY5peHTPCHCERPgJf9NQUaTbOG0wvEMSO4/yV
         cWE2Ljvn9L7q/QVXqcXCCKljYdS9aHAMzkaKowfLZBmI5/+q56Nq6ILrqpsR665b2xhq
         fCeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276340; x=1797881140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hNvM+NTW5BHKL5+4tPDJCvgEBCMDJAvC+9S4aqMxkAQ=;
        b=rCMy6VjBPbdDkLY6/bIUAQtXEUiTN47MDYU/VfvAdbBT5lKjEk9aOyalGjNfBulUsw
         h+eQxMMUDUH5s5IXsGl+TAmEuXY2js8rCDJDPcRfUJEmP6TJHwtaffTw0nyQGdxlsSu6
         3RhRPXh7Ya/T7FVK+1zlqY8hFSAQzwX08ZXlJ30lXCmxSLB8EcKxBIqTJxmDeG8UQIu5
         yLdr3lWWVCWJdSsg+HDa7j8yDA5zkkD5m+F1Cf8XLD4Zv0N/WcSdIFP27tp4GqgnRTDe
         2J8Z1HL9OxsNg12J1BrtPpi9EH4SxDMc7w08VSc/VRF54YCEiKhQNU2BWEJOfaSN4FC0
         S4OA==
X-Gm-Message-State: AB4q+uGQAiFrUTpKS/x/J1anvGfszWBrrYSoLGiJy5Rubx698TU3HHXP
	R7eTX6fYANrotUEay3bFIfFts3547Y1OXXpvlY3YNvBQrUqBlDAzK7m9Zd3xgiBt
X-Gm-Gg: AZFdTZfNLshwW2u6bxrI7/GnUAlcJAd17P2HZ3ZYpFVmJFFBf4O2zrarGbllPAJtpYu
	yOTD7tgqmE4/0ZcDPb3YKOLJd8RQ7Il1+WLdUSCnRhQmoxSR7jqHFEoXStvlHFWUQ1ufvsIhml5
	3Ys7JtuzwbIoKYhpnCVPWgb955hmIXO6v6t0ppTkh7/hjYZXtPY1R3XiNxNjLjbyyHE3SenJsxM
	aL9S9G9fSrQ3Qm4QSTsx9PW3bS0gEjeldNj0zeC5UFGpmBMTLdeg6XRAOesoBB1ZSUfYk97vnmf
	hOaEnmPvv7QOfcYnX68bRPjcOJuhR9AsGB6Yy58icXACVst8mEslsakt3KhWN0jtwDLb+IiCzYk
	nNTdXQuxcWgBU8eslrzsuxcHRq1q1grCTV25ddBiNOfVRYH3Ek4Ti4dnbj9oWBtqfF2flSN0S6K
	j1BVx1xmC07rPAfmDo7Ik6KIS8hKlJkfcgkMAqs8B3NNctzNfpFeOc/9FLsqqgtYH52FUIHRF+/
	3ukIFg6tKg0BN/rg5v4jE9a/lFip0XSE606C56JOua19202ki1bV/JwiZHgjjSXy3Ymvx1GVwnW
	CYXdIgD4lERHjyTAAVGSqOtMz3IyFJqwOg6fo5C1zoTp5NgJiB/Y5olgje7UiptVRgN4h3h/ZGj
	eQfAfrc8rG3gJWDtHA8YE+Qmr63Y44PBDAdz8QFDm2wRs7ba6wkA7E9U=
X-Received: by 2002:a05:6122:e013:20b0:5ea:b598:4547 with SMTP id 71dfb90a1353d-5f1a10d779amr20510e0c.0.1797276340144;
        Mon, 14 Dec 2026 11:25:40 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17df326f9sm2109327e0c.3.2026.12.14.11.25.39
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:25:39 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 3/4] iso-tester: Add broadcast receiver static address tests
Date: Mon, 14 Dec 2026 14:25:26 -0500
Message-ID: <20261214192527.1170503-4-luiz.dentz@gmail.com>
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

Add tests of a broadcast receiver, with and without deferred setup, on
an LE only controller using a static address as identity address, which
the listening socket is bound to:

ISO Broadcaster Receiver Static Address - Success
ISO Broadcaster Receiver Defer Static Address - Success

Assisted-by: OpenCode:claude-opus-5.5
---
 tools/iso-tester.c | 53 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/tools/iso-tester.c b/tools/iso-tester.c
index bfc905643117..a72ee583cd3e 100644
--- a/tools/iso-tester.c
+++ b/tools/iso-tester.c
@@ -684,6 +684,7 @@ struct iso_client_data {
 	bool bcast;
 	bool past;
 	bool rpa;
+	bool static_addr;
 	bool defer;
 	bool disconnect;
 	bool ts;
@@ -2285,6 +2286,28 @@ static const struct iso_client_data bcast_enc_16_2_1_recv = {
 	.big = true,
 };
 
+static const struct iso_client_data bcast_enc_16_2_1_recv_static = {
+	.qos = QOS_IN_ENC_16_2_1,
+	.expect_err = 0,
+	.recv = &send_16_2_1,
+	.bcast = true,
+	.server = true,
+	.big = true,
+	.static_addr = true,
+};
+
+static const struct iso_client_data bcast_enc_16_2_1_recv_defer_static = {
+	.qos = QOS_IN_ENC_16_2_1,
+	.expect_err = 0,
+	.defer = true,
+	.recv = &send_16_2_1,
+	.bcast = true,
+	.server = true,
+	.listen_bind = true,
+	.big = true,
+	.static_addr = true,
+};
+
 static const struct iso_client_data bcast_16_2_1_recv_defer = {
 	.qos = QOS_IN_16_2_1,
 	.expect_err = 0,
@@ -2741,6 +2764,9 @@ static void setup_mic_len(struct test_data *data, uint8_t mic_len)
 				hook_big_mic_len, data);
 }
 
+/* Static random address, most significant bits set, little endian */
+static const uint8_t static_addr[] = { 0x55, 0x44, 0x33, 0x22, 0x11, 0xc0 };
+
 static void setup_powered(const void *test_data)
 {
 	struct test_data *data = tester_get_data();
@@ -2763,6 +2789,17 @@ static void setup_powered(const void *test_data)
 	mgmt_send(data->mgmt, MGMT_OP_SET_LE, data->mgmt_index,
 				sizeof(param), param, NULL, NULL, NULL);
 
+	/* An LE only controller uses its static address as identity */
+	if (isodata && isodata->static_addr) {
+		unsigned char off[] = { 0x00 };
+
+		mgmt_send(data->mgmt, MGMT_OP_SET_BREDR, data->mgmt_index,
+				sizeof(off), off, NULL, NULL, NULL);
+		mgmt_send(data->mgmt, MGMT_OP_SET_STATIC_ADDRESS,
+				data->mgmt_index, sizeof(static_addr),
+				static_addr, NULL, NULL, NULL);
+	}
+
 	if (isodata && isodata->rpa) {
 		const uint8_t params[] = { 0x01,
 			0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08,
@@ -4358,6 +4395,12 @@ static int listen_iso_sock(struct test_data *data, uint8_t num)
 	bacpy(&addr->iso_bdaddr, (void *) src);
 	addr->iso_bdaddr_type = BDADDR_LE_PUBLIC;
 
+	/* The identity address of the controller is its static address */
+	if (isodata->static_addr) {
+		bacpy(&addr->iso_bdaddr, (void *) static_addr);
+		addr->iso_bdaddr_type = BDADDR_LE_RANDOM;
+	}
+
 	if (isodata->bcast) {
 		struct hciemu_client *client;
 
@@ -5762,6 +5805,16 @@ int main(int argc, char *argv[])
 							&bcast_enc_16_2_1_recv,
 							setup_powered,
 							test_bcast_recv);
+
+	test_iso("ISO Broadcaster Receiver Static Address - Success",
+					&bcast_enc_16_2_1_recv_static,
+					setup_powered,
+					test_bcast_recv);
+
+	test_iso("ISO Broadcaster Receiver Defer Static Address - Success",
+					&bcast_enc_16_2_1_recv_defer_static,
+					setup_powered,
+					test_bcast_recv_defer);
 	test_iso("ISO Broadcaster Receiver Defer - Success",
 						&bcast_16_2_1_recv_defer,
 						setup_powered,
-- 
2.56.1

