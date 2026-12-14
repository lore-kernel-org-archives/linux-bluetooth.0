Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281337;
	b=HHod7Y4QgAv+sNpAJnTTatPWh0GANlVJhE4b0WBHwBdCqYzoo69xktTOuYFtHOBPVqBM
	 crLVj+Q06qEGLrOyfDZ8PKomcjvWZagWtdHr5CYW+w2C67sVJ0ojeZ2t1PJ45vJuovMik
	 U0UFCKrTKbPejJu3hNjVKI6STtWAeY5Bus8YDvtcZRVVacan7W24ji85Ay3QjTnElElJX
	 HT7dBjIPmhIWV9V2c4O7iaVSCQqmaX/ao7uaER6xPyPDuIlDzlq4RkV0nC32Dzzi8ZtC8
	 wLIyK0KjZmF2dN+xsTrqgX4HtOUY4kn6fvEm1wu2EZ5MDbNFFXZTnagvKOo/XH7S4vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3JC3GSxqd0hICGPM7GFl2YU6hp6hyO1ikoXi5ZLctS8=;
	b=NGrLHgfo6bitB4KOeLUdMVDITyF7hlj9Lp3ryxmDXsf0g1EysgRJUniZjHa+rUuvfq/5
	 +DPb9A2SeqYAPotkClVwvkSzEdr+U9Dj6ZwcEYQcHdaj4n1pMqvRxuEaZqINI4TvKCuaA
	 7CZXK/NroK4tFBmKbyzaDIV1YJnep87MXFT+0kX1GYBIDYAWZnQB95P6GLrRNFrYY8Yh7
	 kJgi46UDgKII8PKlJXuJz9TBTQDr3FozVzUEZpEB5WSET0NXQK/RTbGzadhn9XVDK48wo
	 wxiUjZVlMpqEAbW0YTtxpJPnXPIdl3Jemg1+rDeLFxyCl3eFPcISoqGpGB78ZhgBaIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4cIuoVV;
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C9A606A33D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 20:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08C9A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4cIuoVV
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7db1bb9523aso377003137.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 12:48:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797281333; x=1797886133; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3JC3GSxqd0hICGPM7GFl2YU6hp6hyO1ikoXi5ZLctS8=;
        b=L4cIuoVV+IAcW72gPTYB3MQZze6MrcdSUacTHS+9UiTtmJE+8rGtw2WsZ8Lnzd1slH
         wjYT/huRhdI/nycHyj4WhGFiS8koD95CN9/qE/5nD0/+Jot/Ke5ostr1yhUInbbwWwvx
         UQWNCR2LDY+PVL+NLT2Qow/CNkpJJLfNaVC7/2FMl9T8pccl1aZQfYK76ZsMWZ9kRpVq
         66U7GdNcnRolme722DfZoDh5yADJXVjXHS8LTBu+j32XFIY8XhSgy6j5/dtl4ta4js+R
         /tU12jZ1GNSpLufVNkluRJ9z50R/0dcb8//g1kAz/zCYYuUir0MJImKGyhLIgBxdeqCX
         ew/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281333; x=1797886133;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3JC3GSxqd0hICGPM7GFl2YU6hp6hyO1ikoXi5ZLctS8=;
        b=wWBsoU4574RWRNSR0923T5HYdabq1fzA/DgGBYotEV2UnxEEoV39CocVyDi0m03Jyt
         4yhI4rS1jIdbrKe1GPfO3gtIEsZSYpqua1P5MQVgWX+ZMF3zQlcWI1YRGHh6R2pp5/Bt
         /12YNe74M7tBq/R8H+uVYsjTcjjf20iA02GuRFzxiKwoc/O4Ee00MruRs6H3r5mS5hOe
         C7P611jN2jYrloj/V0gE2jJAn35k4dN3kzKnG4xo+KVI7O7SPIU3JVcFxPodXzsShWGC
         EJqeHsCPonwjGVDzy4jpL2oHrkYVo/X9sMYxaUMqGVOTW/OY9FfNmYrE3rMeT/G6xyGJ
         g2iQ==
X-Gm-Message-State: AB4q+uH9MFPRhWB7QphzUzkSdrc+WEImAsIK3t3qKA6fSO8yefQHv9Gw
	48TCfUvKXTJqTAqtVuqp4g0fC0cXTuwOITqe/DfO3Q9gSeFO4hA5D9lvlRfPLUNm
X-Gm-Gg: AZFdTZc51DhJGiknMKHZS5aE51DsdrspbjjVvukg3I29IhEWlbpPBa+Eu/LbsdN9NXQ
	ecIaz6P4n8gWlcmwzx8f+U21xma2P9ggKBgln+ySinwMKqgHkH9mkPXareCSL63iNm9HA+hRs3J
	Sxj5mlXzmU3DQWOLvd2sGRcOV6DWeOYrhDvoCklkSLxEdy6Y3hj796tDDiKsHf4tINZTAf0t14K
	DnAtd94UAqOkHzqZ+8NdtdF/hSKx29lR5NPruVEDKbud8iWT15mfrJ8ZtijrsVB5tDytwcU+FCn
	zO8FlP/0Jiswkhobcgq01wccs8KVTuMJUL/fNuCBWyubO6gLNJJgv+OShJExtB9HvwQ4Z3l4qJ8
	pTYPzAvuKtaBNxFWmZnK1C4lYgA2SEBTR7BM2UUygRCYQ5yad9EHh4CGnt4xID95xqGcsNK9s85
	wnNyKpTSLWIq5e99dyhUM6HR8P9Im/394UBpNbnMcfHInjxccXONwOMK3vmnNdZmDy4Vm1zjlYm
	NmPo73KKrp4srvNGETMMc3QVHIDz6qA/MCTLV133O9L5atFuTp0ea3HzeVn7ev41VTZuflhsEPv
	P9jLk3UN6PbBugrydmc8KjrOF0ofYxFUMQi5TU0JNyS0tb+CseTS/fU0OXunh36xvM2qtHpTnEc
	fQSFdjsisPwWic9wWJ/htlKeAHRh3JNmOVC1RFCZO1Xw/+T0785XMkc4=
X-Received: by 2002:a05:6102:5120:b0:7db:2e75:9dae with SMTP id ada2fe7eead31-7dbbd6389bbmr65025137.45.1797281332947;
        Mon, 14 Dec 2026 12:48:52 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a147993861sm2483456241.4.2026.12.14.12.48.52
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:48:52 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v1 2/3] Bluetooth: hci_sync: Cache legacy advertising data after success
Date: Mon, 14 Dec 2026 15:48:40 -0500
Message-ID: <20261214204841.1369990-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214204841.1369990-1-luiz.dentz@gmail.com>
References: <20261214204841.1369990-1-luiz.dentz@gmail.com>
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

If suspend cancels LE Set Advertising Data, caching the payload before
sending the command makes a retry skip the write. Update the cache only
after the controller accepts the data, as for extended advertising.

Fixes: 89fb8acc3885 ("Bluetooth: HCI: Set extended advertising data synchronously")
Assisted-by: OpenCode:gpt-6.3-astra
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/hci_sync.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 49d2c1091d7b..d043f6155f7b 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1446,6 +1446,7 @@ static int hci_set_adv_data_sync(struct hci_dev *hdev, u8 instance)
 {
 	struct hci_cp_le_set_adv_data cp;
 	u8 len;
+	int err;
 
 	memset(&cp, 0, sizeof(cp));
 
@@ -1462,13 +1463,16 @@ static int hci_set_adv_data_sync(struct hci_dev *hdev, u8 instance)
 	    memcmp(cp.data, hdev->adv_data, len) == 0)
 		return 0;
 
+	cp.length = len;
+	err = __hci_cmd_sync_status(hdev, HCI_OP_LE_SET_ADV_DATA,
+				    sizeof(cp), &cp, HCI_CMD_TIMEOUT);
+	if (err)
+		return err;
+
 	memcpy(hdev->adv_data, cp.data, sizeof(cp.data));
 	hdev->adv_data_len = len;
 
-	cp.length = len;
-
-	return __hci_cmd_sync_status(hdev, HCI_OP_LE_SET_ADV_DATA,
-				     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
+	return 0;
 }
 
 int hci_update_adv_data_sync(struct hci_dev *hdev, u8 instance)
-- 
2.56.1

