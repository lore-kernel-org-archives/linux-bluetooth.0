Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798675139;
	b=HZiR2vw4UXlT61zbnsseHTk1IM2KL0neMnD9HzA/AVriCMWabhkZNZPCqz8oDi0wX3tc
	 GCVzzPWes2UjqW1nldEnAIltNGXBhQRv0brTQ+CvVSiQ+d3kXozvFixQFybqyNnC2XWJf
	 2b+Bas185IhyPmY3JtK+jTDJ1AuoxbIhrYtl7Mv5t3Axi3HHcHDDHXQzXVj8KYKtUB1RD
	 WVe859BNyr7YJrUo8AcQ1ajmpr2I99PLhdm0eGxGypCSxGw890e+U5Sd4fO1xqUWH8CGV
	 60W4+MwHxYnVa26VNCQmOhoNc3Iqqq4B8+moGlo4oMUu1Wq2Erj+rIBxj43HkfdsmuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798675139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZMXHX4UaAoUdGTBVvBgLxyW/7xtpZjPnivZBqvmScmo=;
	b=A3s6beEgtEUDtmMulxYv/A0vEyzKFbt+CwSs2Q0UOfTacnZBjdUrga3JIz6WBvAFI7Hq
	 z2vLEBP389GZbRfu/cCZB8c2RhYOfw/HoD9u8xminfxD24SJEY9N/i2R1hQbIDREe4+XK
	 acMt0l7iaMwKlydURE7d7vih4uKrLMNM4cW4+0i6wPksate1kyidMUAQYCMSynFDhx7rB
	 0Oa8nRz6gkzZDDT5F7c79KYgaCe81B9spL3aOv12I3CGKmC06tDst8jHWGAabDki0dvEt
	 +NDXyuNlBOJYXWR3bx3TbT6/fTrx2tLiZ0sICDxQ1N9+DiaFeVMlDmWFzYJy9tnTbKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vShme8dr;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C49F0606A683
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 23:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C49F0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vShme8dr
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-49d05d51553so54160625e9.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 15:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798675137; x=1799279937; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZMXHX4UaAoUdGTBVvBgLxyW/7xtpZjPnivZBqvmScmo=;
        b=vShme8drSZwCyB3ms5OxrtA34elfjmacgR6zjzvSo0vAZFjUfrdnw17pPo40Q6rxdC
         HZ7nT0tgNbZJYwYFVVKlCHSFnX1IJO6kisNX3CDWFqkCX4BcHZfrT0o5SBCnPLMcFk9V
         eD/IXx3K2HeMtIYvLMBLK97qkgQe7pbeusaeOQMeZh6Ls7gLlVa5aL8wI5rGhBN751ty
         qxfDeFiAE+7KQ/dlNicK9Ls9YbYGJAG1kAIy8otKCOBfJamzO7LbmLdkmAX6o5uIyuoZ
         qt2tyzHc7yqxH9pD+E4QXOoePicdb3KI+GWOdDGAJKScCOwiTQl9WJ70H9alxd5AgsE3
         KJgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798675137; x=1799279937;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZMXHX4UaAoUdGTBVvBgLxyW/7xtpZjPnivZBqvmScmo=;
        b=C0PoqhAnLQPBSM+6BTo2Je9uzZN1zYT7ii1qsgDnGg5MZckGk6m8BwWix/uO15/fFg
         5HFOrxYC9mfwja8S8S/kgdERrVw8z8Cx7TnfsDuPXI+cE2DkcFdNurhv60g7bgJCXCey
         7VIwcyr4nJCQQE7oApQbfVJGFAJQChaBxIgMtrBwY1r8aMlao29LzkrpeW2HmKd/5Po7
         XFvxIqPqdZk9Wvd/BIiuNCnHcEJJ6D3KnZzstxQWi5EnD7DSe7+eTznjQf40BlZ9F0IC
         mENczvEQsJS6D5YK7gfzGyJGt7Rd+wzFy8TsMGsctyWLlqU7Xe1ruh6XBaBALbUH3B4K
         1HHA==
X-Gm-Message-State: AB4q+uFFM6SpAy5dOjrUxEZBGlqqxCSffdLBVbcx+5ReFoPMi7w7YYx0
	Ebn1n7vQnrq1htg8R8epDKL3rpJLAyDU4U6j4UCSUXBW+6d1X06RocEMg3Jv5BhP9ak=
X-Gm-Gg: AZFdTZfut+CyJ5izZkTP4KR3Oezzd2QvGw42RuWN3y3BKGAljezw2yS+fDxJXGVRzVh
	grS2FK0X818sT8v4zvpvPActfINeUrAqrI0JIm34H6BLpEffwtRJckwlsbwGHfbexUZzXrt23zU
	QZoS2/JoIBpw+GsQ72fhUql2uFblb+cdsYJg8iWjzfIxzDPntAI9V4JiDK/s0vnQUh5YBF6BtFU
	S5ugsTUNKP77tDNqfS4d8wRPkxri13i570tFqSNg6FhJyzCsMT62Z0GyRy9bbmEIwSE/+AMMjt/
	mn1hh6tAUrHzHwPXJGI3ML/F1SdqjZIIrXUiVlzNY2VDgqNYpu/XHrtgjo/7T96J4y+cBS4+w1H
	dj0TsO15I8uaiamSVb0BxkCkK3APAk84jaVODjNFUhyhwBFFX2UhzduYAriJl6TJKwXsDcCumZB
	HbRmJb4OzIiyp4unwnhxso/85A57+rD3Kzc732x0gsrGDc5oXWMNXjUus3/eBN4niwXaP8qIQz4
	zj/SiAafMDTbKCLJyOUdpbRMNIDyvXZBgZbsus1JDKVEb30Ff4ccZ65exmgVNsuZSEX30oIgjUM
	JK5eXFQYUTgUWAQIxFZpPUNQXcd6KqQ2um4M2DhUbkAdh4uPJ5uj+Vrk+TxSkhAXh4fXj7an/Rc
	rH+J4PbSiKX1hveYKcSBEUrgUORhvU/B5MMirVrkB6z9tftz8T563hQ+w+IOyOWIiasaT5tQgkp
	KQ
X-Received: by 2002:a05:600c:8716:b0:4bd:bf26:70e1 with SMTP id 5b1f17b1804b1-4bdcf8ddc4fmr431868945e9.28.1798675136968;
        Wed, 30 Dec 2026 15:58:56 -0800 (PST)
Received: from laptop-noidea.tailb97658.ts.net ([5.253.4.34])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm872603555e9.3.2026.12.30.15.58.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 15:58:55 -0800 (PST)
From: Juan Gallego Soler <jgallegohijo@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Juan Gallego Soler <jgallegohijo@gmail.com>
Subject: [PATCH BlueZ v2 2/6] shared/gatt-client: Fix canceling long writes
Date: Thu, 31 Dec 2026 00:56:44 +0100
Message-ID: <20261230235648.13741-3-jgallegohijo@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230235648.13741-1-jgallegohijo@gmail.com>
References: <20261221120338.89899-1-jgallegohijo@gmail.com>
 <20261230235648.13741-1-jgallegohijo@gmail.com>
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

Canceling a long write that has sent a Prepare Write queues an Execute
Write to discard the prepared values, but the pending Prepare Write or
Execute Write response still continues the procedure and calls the
callback of the canceled request. A caller that reuses its state for a
new request, as hog does with Set Report, then completes the new
request with the result of the canceled one. Once the Execute Write
completes, the queued long writes are not started either.

Stop a canceled long write at the next response, start the next queued
long write once the Execute Write that cancels it completes, and drop
the reference of a canceled queued long write.

Fixes: e4b56a382f6f ("shared/gatt-client: Make long-write cancelable")
Assisted-by: Claude:claude-opus-5-5
---
 src/shared/gatt-client.c | 29 +++++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/src/shared/gatt-client.c b/src/shared/gatt-client.c
index ec9287888..557a99ba0 100644
--- a/src/shared/gatt-client.c
+++ b/src/shared/gatt-client.c
@@ -2796,13 +2796,14 @@ static bool match_req_id(const void *a, const void *b)
 	return req->id == id;
 }
 
+static void start_next_long_write(struct bt_gatt_client *client);
+
 static void cancel_long_write_cb(uint8_t opcode, const void *pdu, uint16_t len,
 								void *user_data)
 {
 	struct bt_gatt_client *client = user_data;
 
-	if (queue_isempty(client->long_write_queue))
-		client->in_long_write = false;
+	start_next_long_write(client);
 }
 
 static bool cancel_long_write_req(struct bt_gatt_client *client,
@@ -2815,8 +2816,14 @@ static bool cancel_long_write_req(struct bt_gatt_client *client,
 	 * has been sent so far.Let's just remove if from the queue.
 	 * Otherwise execute write needs to be send.
 	 */
-	if (!req->att_id)
-		return queue_remove(client->long_write_queue, req);
+	if (!req->att_id) {
+		if (!queue_remove(client->long_write_queue, req))
+			return false;
+
+		/* Drop the reference held by the queue */
+		request_unref(req);
+		return true;
+	}
 
 	return !!bt_att_send(client->att, BT_ATT_OP_EXEC_WRITE_REQ, &pdu,
 							sizeof(pdu),
@@ -3508,6 +3515,13 @@ static void execute_write_cb(uint8_t opcode, const void *pdu, uint16_t length,
 	bool success = op->success;
 	uint8_t att_ecode = op->att_ecode;
 
+	/*
+	 * The write has been canceled: the Execute Write sent to cancel it
+	 * starts the next long write.
+	 */
+	if (req->removed)
+		return;
+
 	if (opcode == BT_ATT_OP_ERROR_RSP) {
 		success = false;
 		att_ecode = process_error(pdu, length);
@@ -3573,6 +3587,13 @@ static void prepare_write_cb(uint8_t opcode, const void *pdu, uint16_t length,
 	uint8_t att_ecode = 0;
 	uint16_t next_index;
 
+	/*
+	 * The write has been canceled: stop here, the Execute Write sent to
+	 * cancel it discards the prepared values.
+	 */
+	if (req->removed)
+		return;
+
 	if (opcode == BT_ATT_OP_ERROR_RSP) {
 		success = false;
 		att_ecode = process_error(pdu, length);
-- 
2.43.0

