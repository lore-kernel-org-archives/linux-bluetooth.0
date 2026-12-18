Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591644;
	b=OgPgLzOw5oy0qRnnSJoKEjJ1x7slZMjzLWEkgNwXClEAecPT8iBS0Llbmf8M+QGRBBlM
	 sgXH/e3EpbXWoAyNZIdQ++t+5U9Rzh89TDafR/byMQrOZjlYN8NH37ERLsJARfUKg+WpN
	 /sDI7qu7UvywnhPUoVPGKTiyH0hwTPArYxE1wQG8AmKOh04ZopQOAkMonBqq2hu1q7+0R
	 Z2zg6caQD/Tu1B8yF7wRiJuSDEQa964GkMVupDcGlri3Fja7rAsxLpoJPDVv/4747ex6C
	 Kd8QJoi4JW1WJrFMtCpn9jnmwtloPOxQEehDmyqEO6lr0H43v0OBsfIrPU2C0hGzDVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VeqbHRuldIfOzKNIuK58BFrsPqk2tEaKx396QheGKiA=;
	b=E8qxmHwqNVipXjR05dJkSwPIzp87ZxRU7YOij3aT18GrZTTgK6HD9IqbRRCgJopQwf3s
	 lcueSi2Z5Hn9MunziqteP9OBHuhDYNhEzHy7X0pi2rYuMIHgbh19Ko3XQkHr50aS96aaT
	 IokX0ZavejQlWLw20gI3V6Fx5/HxrgIv/nEPPBOGr/9uiVracVp1jL9l89N1v5BibSKz0
	 HxkBHJNvQ5kToYLkKIcpOuvhKljhvXvwFNjhETSOyLJUQXGw7hwfeSFt58AkuxrOkOJ9W
	 n9DpYEU1t8AcdhMNjJJbpeGLGHKzHvdG9VXtPyehYlwVQa8fs2hYJ8cNTATZgTDQphA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=ehxoI2zL;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A685606A332
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A685606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=ehxoI2zL
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so280392f8f.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 03:00:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1797591643; x=1798196443; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VeqbHRuldIfOzKNIuK58BFrsPqk2tEaKx396QheGKiA=;
        b=ehxoI2zL0uVitbvFFiufMQq+2QzaZY0rQLxXkfr0FpsiV33B2ZeoopZkGkGoPoWusk
         eCNtwoKdZr6KvLt8Ile2UgM9iRzsXS1z65uQKn4vVLt4PDKmA5LwMBtfqXMs2IHESGo0
         MP+0MMtyPWWY0XuPr1cE130u7ywuwyMqqgY0Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591643; x=1798196443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VeqbHRuldIfOzKNIuK58BFrsPqk2tEaKx396QheGKiA=;
        b=ls69K7ebzLzy2VASAfHiQpt8ja0KU+nr7878dO5vceCCrck0k/MMWmpBvL4feueb8l
         Lm62zRQwznuUEQmQHthxgWurWxmVVAv6XJpi2TAq7qtpPbGudd/tlQm6Jr8o50GtHIgU
         3x6kwUH3qjJpFNMZLM2tMSPowMq7RSZ7ZoF10v2I1fVn/+G+uwivd/C9n0ILK585TiYx
         sQGCY6TJL/+xhSyLfbE6/D1A/l69STXA3bcz6qbhyREWvMJ1/KCV5MI9I/IAtiQGLvCm
         kxwDI5HWRru/sVvntQoybd6BKkHVkbqtj7kBUNE7ILupJzd6Q7EhtFsltmePu3YcvK7L
         7TDA==
X-Gm-Message-State: AB4q+uGEYog8reT3g0GCpsSZY9f0qcIbF2z2z1VAeAl9ClUd8k40a5SY
	Kj06IaAAkK5NFxfFgLNKtVjGya4zz9N/+t26stE5RtsETrRiYQUEGwipbYFVQmD8qrF5l2Dth85
	/HsCIpXo=
X-Gm-Gg: AZFdTZf4g4WexCLwhoQrxVGzjCW5mz35XXico4uWq10KIVWCwUoQYpuFg4mTESbfQ0i
	ZNlIlayCpVZQ/koBeVKK22KibjtHGHxHIX6G/w63j7boeptFDHRwCKNIQBAAJSoB8EKaZ6lGGne
	xWvvixGrSOOtniiBy0w+Pg5FuUGwRibS8HdALlh2j0A22dMK8riTumQ4zCToBLeoXs2Ev9itT4I
	k1KMO9fYI50Ny5fS+zrTw17zRnPBaWfQcf36niG+bT8yA+73zNMMzAIPQ1bhlK8DE9L4VmKFqiI
	2WHL1KkL3PglSsWW0ifKHYYJaEp62OCqmzBxpRn/VlNA+JbxOYHTwpvyLZfL4HnoU53JTQRLYdA
	ZVfAH4nYGdHhWFTYBJ/HHeKOCRbNj3lgNcjFRMADzpL6JrU1vPU4eLRajdBFzRR8+6FBgVh6UMc
	e68pI/URkgiEX2/N7rWMAyVQxNQMtxcff9O1Qt46+mB2tlFWrfIr2mxwYPyAJG1ZIU17+rQwPkf
	PmSY3wmY7+1/VJ1unTLJr8WsqY6m9d/WecwJ1sy49fbIP4QQ95ZMHRV2WieHGahKwjFt+W5u+Of
	bKa9PC1XWm7rrDRr0pQTfonIabz8uP7meas4bfWvzzERFK4xfioJWOiNZ1Lzh8oCE+siF7+7CL/
	HVcC8UNFFIwg=
X-Received: by 2002:a05:600d:3:b0:4bd:8d8c:26c4 with SMTP id 5b1f17b1804b1-4bd9e0efda8mr66117075e9.6.1797591642612;
        Fri, 18 Dec 2026 03:00:42 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:bd00:e501:55a0:c064])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36fcfd3sm41561045e9.1.2026.12.18.03.00.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:00:42 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v2 2/4] gatt-database: Fix use-after-free after a failed AcquireWrite
Date: Fri, 18 Dec 2026 12:00:23 +0100
Message-ID: <20261218110025.1393196-2-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218110025.1393196-1-simon.mikuda@streamunlimited.com>
References: <20261218110025.1393196-1-simon.mikuda@streamunlimited.com>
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

When AcquireWrite fails the pending writes are sent with WriteValue and
removed from pending_writes. When the application goes away before it
replies they are not cancelled, and the reply uses the freed attribute.
bluetoothd built with --enable-asan reports:

  ERROR: AddressSanitizer: heap-use-after-free
    #0 gatt_db_attribute_write_result src/shared/gatt-db.c:2464
    #1 write_reply_cb src/gatt-database.c:2533
    #2 method_call_reply gdbus/client.c:1075
  freed by thread T0 here:
    #0 free
    #1 attribute_destroy src/shared/gatt-db.c:196
    #2 gatt_db_service_destroy src/shared/gatt-db.c:530

To reproduce, in test/example-gatt-server add 'WriteAcquired': False to
the properties of Characteristic, and import time and time.sleep(60) to
WriteValue() of TestCharacteristic.

On the server, in a shell:

  test/example-gatt-server

On the server, in bluetoothctl:

  advertise on

On the client, in bluetoothctl:

  connect <server>
  gatt.select-attribute 12345678-1234-5678-1234-56789abcdef1
  gatt.write 0x01

On the server, in another shell, end example-gatt-server while it sleeps
in WriteValue():

  pkill -KILL -f example-gatt-server

Move the writes to pending_calls instead.

Fixes: 6278a71040ef ("gatt-database: No multiple calls to AcquireWrite")
Assisted-by: Claude:claude-opus-5-5
---
 src/gatt-database.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/src/gatt-database.c b/src/gatt-database.c
index e83729564..94c511aa6 100644
--- a/src/gatt-database.c
+++ b/src/gatt-database.c
@@ -2597,10 +2597,14 @@ static struct pending_op *send_write(struct bt_att *att,
 
 static void flush_pending_write(void *data, void *user_data)
 {
-	GDBusProxy *proxy = user_data;
+	struct external_chrc *chrc = user_data;
 	struct pending_op *op = data;
 
-	if (g_dbus_proxy_method_call(proxy, "WriteValue", write_setup_cb,
+	/* In pending_writes it would hold back the next AcquireWrite */
+	op->owner_queue = chrc->pending_calls;
+	queue_push_tail(chrc->pending_calls, op);
+
+	if (g_dbus_proxy_method_call(chrc->proxy, "WriteValue", write_setup_cb,
 					write_reply_cb,
 					op, pending_op_free) == TRUE)
 		return;
@@ -2608,11 +2612,10 @@ static void flush_pending_write(void *data, void *user_data)
 	pending_op_free(op);
 }
 
-static void flush_pending_writes(GDBusProxy *proxy,
-					struct queue *owner_queue)
+static void flush_pending_writes(struct external_chrc *chrc)
 {
-	queue_foreach(owner_queue, flush_pending_write, proxy);
-	queue_remove_all(owner_queue, NULL, NULL, NULL);
+	queue_foreach(chrc->pending_writes, flush_pending_write, chrc);
+	queue_remove_all(chrc->pending_writes, NULL, NULL, NULL);
 }
 
 static bool match_client_io(const void *data, const void *user_data)
@@ -2853,7 +2856,7 @@ static void acquire_write_reply(DBusMessage *message, void *user_data)
 	return;
 
 retry:
-	flush_pending_writes(chrc->proxy, chrc->pending_writes);
+	flush_pending_writes(chrc);
 }
 
 static void acquire_write_setup(DBusMessageIter *iter, void *user_data)
-- 
2.43.0

