Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505595;
	b=kuKhfBSKDaU4NMTnMx/JFfOZwIWqYm64m0NdzMdA/KcF5Z507yfU+WHrsRaBgU/l4cL+
	 odJnNC/hdmVZbmO4KP4zhhIrtIEGpdL5aKsDNIYNcwZ6aFAXTW/n0Sma0fkjfitjFmG53
	 IDhx1mW2rdlLME2nXmt/UcFvbf0YhQj68coyP6Y1ll5X5VKcmf8ZjLR0JPKPbpxtNQJLd
	 9VUVJOaTEJ9TdxMwqiRFuK3wfWto0aDcnPtS95oA0ZZzDkXZo4WoUnjCepnePYIetCWVG
	 sU+S0CVi7MPIGBZUFjIAXr7MgPZ6AfMzLSmjfx39wrFiHzs9WfU6GsDhzorzv8NWbWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G5zaRbHdKAFO4Toz6KrfGRFLnQ7CGo42bmfVDWKa1h4=;
	b=nLIXkNZ/IWXGpq4QFgs4Pf/C3WQdlcl5cbis+yGFAT3MqigaauZjDl83Ui8rxUmizmE2
	 A5+AcrKxEPdZHnQADSh0t1efmT0xlZ/E/f+glAOQYoOxoZVlprhAK2y5rn4rtPzId0SNO
	 bjz0XKqJpd9fH/kV3QtiQJSn883uXtMrau73pWFfPz1GP26n13aoFtwDNBeaM6GAdXa4l
	 qGaK0hj8TMW+bNEoelRyT/Hachse4aarSCBVxM8d6T+FlD84JY/8ChSmLpn8ExfXsl/Ko
	 +Q1h66jSY47WbjUjHfZcRyytrLrHw7Ah+LWHeIKZxCpeJu1zkyIl1KfvV0ixFmRG+/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=y8cNrv8u;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2851C606A336
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 11:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2851C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=y8cNrv8u
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so5999045e9.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 03:06:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1797505593; x=1798110393; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G5zaRbHdKAFO4Toz6KrfGRFLnQ7CGo42bmfVDWKa1h4=;
        b=y8cNrv8uxNZeym6QBmY+49JPl5nADtvRY0pRl8ryfbjghdkGZLXKWXULBb8oSHgEaJ
         VDg5vrEsUV6M/+Ek0BfvR/hqmZGaOtUFJ4XA7/5N6nV3+8roCIKSvZ+MwCZu9ff5t+NZ
         r7P2Bys19FxlgUExqiHyZB3rCrcLAWyS4yQ10=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505593; x=1798110393;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G5zaRbHdKAFO4Toz6KrfGRFLnQ7CGo42bmfVDWKa1h4=;
        b=SDKAvyxdDVsavihHV9rbPPnA79hV20Iur29S7INEAsxOOBeXQlDa6vxqkejDk6sgaa
         CpsfMixV3Y/0jh+3v6XvMpI6Ty8BNYMyhKohn/2g79blVqN2p3Ta/9KBzuGNWhUQYzEn
         rXNSReCIxlZfUQI07WJqAwHoBRVvktPTmPKD1nehEyXPYV+v3rPsorP/xgAslpS2wnyi
         JVo9LOkMOfCoPOXpNE47Ckx/I+NNoZplDvlNWRJNJKCKVwJHIkXB2Yr4RuO+Vk+2R407
         FaDQ4+1n/tlTBmIknwgv/uGbBS8ybToc0jrce3kF1vuGjCF4rBu4szVfnB5asvxJ8OMy
         1HBQ==
X-Gm-Message-State: AB4q+uF01vYzW2lWmsLbcvNJagmZwtOVv4Yrovw9FgvzPE674lIcZ4h4
	pVHlFnHhpp8Us381Fbkq4CMDiGWvk5LqsRDswepRR0Vz5+rsJwG8Olp/lBwK4+AYDoDd44eHa+H
	3m9IeMDM=
X-Gm-Gg: AZFdTZcdbnsg6gG4t96zBnwBsxTpbgiB0DnwnNG+TlDGYurD1L8JBKnxSnlZxTbahEf
	4uNfn7WjLqK56isurHcFJKnqZ+sfItJi9kT8ISWse7mn0aTqQV0h/Bb8dyFN2sN4Qb7E2Bf/5l8
	cZ3lFa6yJj6Rpz4mseMizg6TfR1MdLCjxzOzUoaCUWK24Hk/cM4vr/Q45nkbOWn9geMjB9R7AbW
	JOy1fEM8bdMPuRPo8z/pw3y3L6qQYI55e6wcfX6r+pvvHOC7Wf0PgO2e1ktUcUsvIewBKaL4AvB
	/YLJaL9aw5M4KpQHwj0d04zVWVIUl+evi9dGXC4ogKU9oHEfRYMrgn+T0d5pz8f0aYmb0FV0lzE
	qY9MDcXl50UD4vNcNRUa716nZEqHWqBBpcDYpvg+WsUPSlLJiba8fWOn4MJhiJHnWGwxpDmifWS
	D6Y+jUic1P3iurj6bMq4THdo2WJbvwNaRvfLhEWKdAcmQ6US5s8LfQacwVZtTj6YBjS0H9x/bQg
	xXGk2m17JQA7QCEurOLRkGvTo34QEJ5Kt0HUL25uf4foqmkA/5XLG4JH0XfnVpVaMVppYOsL5W0
	z4qsOkJSDCOpLIf9o9zOShYouXDztbqfi0/WXwoPoCDdJSLSCxqk2+m9qv/aa/dIs0IMxJmcwyT
	aXvxt8csW7Zc=
X-Received: by 2002:a05:600d:3:b0:4bc:290e:3f46 with SMTP id 5b1f17b1804b1-4bd9e0eeb99mr19600335e9.33.1797505593519;
        Thu, 17 Dec 2026 03:06:33 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:8158:78e4:5a52:9a2c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb7a0f44a1sm6484394f8f.16.2026.12.17.03.06.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:06:33 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ 3/3] unit/test-gatt: Add test for disconnecting with a pending read
Date: Thu, 17 Dec 2026 12:06:28 +0100
Message-ID: <20261217110628.1056411-3-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217110628.1056411-1-simon.mikuda@streamunlimited.com>
References: <20261217110628.1056411-1-simon.mikuda@streamunlimited.com>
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

Cancel a read after its bearer is disconnected. Without the previous fix
the error response is sent on the freed channel.

The test ends with a hang up, so don't take the next PDU for it in
test_handler.

Assisted-by: Claude:claude-opus-5-5
---
 unit/test-gatt.c | 48 ++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 46 insertions(+), 2 deletions(-)

diff --git a/unit/test-gatt.c b/unit/test-gatt.c
index abb0de9cc..de6dfe1ad 100644
--- a/unit/test-gatt.c
+++ b/unit/test-gatt.c
@@ -485,14 +485,14 @@ static gboolean test_handler(GIOChannel *channel, GIOCondition cond,
 	ssize_t len;
 	int fd;
 
-	pdu = &context->data->pdu_list[context->pdu_offset++];
-
 	if (cond & (G_IO_NVAL | G_IO_ERR | G_IO_HUP)) {
 		context->source = 0;
 		g_print("%s: cond %x\n", __func__, cond);
 		return FALSE;
 	}
 
+	pdu = &context->data->pdu_list[context->pdu_offset++];
+
 	fd = g_io_channel_unix_get_fd(channel);
 
 	len = read(fd, buf, sizeof(buf));
@@ -2082,6 +2082,42 @@ static void test_server(gconstpointer data)
 	create_server_context(data);
 }
 
+static void pending_read_cb(struct gatt_db_attribute *attrib, unsigned int id,
+				uint16_t offset, uint8_t opcode,
+				struct bt_att *att, void *user_data)
+{
+	/* Never completes */
+}
+
+static void pending_disconnect_cb(int err, void *user_data)
+{
+	struct context *context = user_data;
+
+	/* Cancels the pending read */
+	gatt_db_clear(context->server_db);
+
+	context_quit(context);
+}
+
+static void test_server_disconnect_pending(gconstpointer data)
+{
+	struct context *context = create_server_context(data);
+	struct gatt_db_attribute *service;
+	bt_uuid_t uuid;
+
+	bt_uuid16_create(&uuid, 0x1800);
+	service = gatt_db_add_service(context->server_db, &uuid, true, 3);
+
+	bt_uuid16_create(&uuid, GATT_CHARAC_DEVICE_NAME);
+	gatt_db_service_add_characteristic(service, &uuid, BT_ATT_PERM_READ,
+						BT_GATT_CHRC_PROP_READ,
+						pending_read_cb, NULL, NULL);
+	gatt_db_service_set_active(service, true);
+
+	bt_att_register_disconnect(context->att, pending_disconnect_cb,
+							context, NULL);
+}
+
 static uint8_t server_authorize_cb(struct bt_att *att, uint8_t opcode,
 					uint16_t handle, void *user_data)
 {
@@ -5612,5 +5648,13 @@ int main(int argc, char *argv[])
 			raw_pdu(0x12, 0x03, 0x00, 0x01),
 			raw_pdu(0x01, 0x12, 0x03, 0x00, 0x0f));
 
+	/* A second request while one is pending disconnects the bearer */
+	define_test_server("/robustness/disconnect-pending-read",
+			test_server_disconnect_pending, gatt_db_new(), NULL,
+			raw_pdu(0x03, 0x00, 0x02),
+			raw_pdu(0x0a, 0x03, 0x00),
+			raw_pdu(),
+			raw_pdu(0x0a, 0x03, 0x00));
+
 	return tester_run();
 }
-- 
2.43.0

