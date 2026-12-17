Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505563;
	b=iyjlXcNavx2QLwlfkj710HG5AhUE50ww7ot8NL4YCorIe+cMiFRREykNgZ9fEI+dJHEd
	 o0E1YMbXg+62ihhs+oalp3I5/6fh7UqGp94Y1ouJB2s83Ky7tYrmnrEaZbc35jP5kyolL
	 UJrCAAQXa1UmeZWyZcVWZSoRanxCNqlLRMMEWa1HQKb0vObQPVoDZidA7uZ/irsRmSrC4
	 1VGV1vA/BnGyVt2nDXn7/cLwcrlRewrQc7ipL2OfnwAVMUBEPkqgg0I4EiXCjw7nLaf3P
	 MUqeElpt5JxbfMdjBRbmbor0kUys7FiUTu3DagHRzGCW4TrTbJ2ZwsTLW2aN1oyN1ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VeqbHRuldIfOzKNIuK58BFrsPqk2tEaKx396QheGKiA=;
	b=uQ4Qr3z1uHf/KTRHyWYKPgA6RTvEU7IHk4pDiuoyAEAN+FoOhKpOfLTcXonsMOswMkFa
	 yU4AlRMXOBb7Yst+G/3HVkOpqS3DoyRaKAEr61SIebh63iXsF3Z4BUuOKJOWNUw6cN79T
	 I6xrRmzl/N4uUlfbGjoRNUQUiea442SNdH8c1cQQtmL9/a18Hml3OpwpN0rNJcPJ/E9K+
	 m4NAeAL+Tn5J5t56g9pZY232mcjFPWw6P2VOajUteRufoh3E+tQcnhcNPc8vFX5ZuVed3
	 +tjgceAl6/RgRQrba1m7/DTmOwFt4ca9BzWBXKKh538yAROvMky7LfRs17OpNyEgKrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=hKpzM6GZ;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B58606A338
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 11:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2B58606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=hKpzM6GZ
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so5047515e9.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 03:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1797505561; x=1798110361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VeqbHRuldIfOzKNIuK58BFrsPqk2tEaKx396QheGKiA=;
        b=hKpzM6GZklSrSUXBL46aSuWQHvC7+nWAKybmDNQ+vezFkXERx/h01oj97ckQTJaB+K
         HvpY9pzPaT2IY90k7YF01jESUby1USvDdmTtvCqEn3CYKOLbLaKLgan1GGHqhT6LFre5
         jodvVdjiR4bcfNwPFRp/hiSTpV2uZZOsRTBCw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505561; x=1798110361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VeqbHRuldIfOzKNIuK58BFrsPqk2tEaKx396QheGKiA=;
        b=z8OyaGVXGLDkCXr+FRfaEsPIhdv5Pm27HZXVDpWJNAqppWTKj2fFHwt6ZXCEThGAl3
         phJtCixXg5qW6BWmIyXbFvKXWwd/vsbRHuHYdJrUy3qunwoaZAaLdtNC59AhqmjlsckP
         vYZidmwaKCMjUj/QCx5zP6JJktOXBlnv5yHrVR9wFvnToHlTG+Ka3xbUU8dtj7OVFOXM
         ThhkJU9hUF0BdtHadXO2580zsIZtF5AE8gCVuZTynibYL9Wkqe4vN4Gn9qMlbi/PvPyV
         kS8MQ/eTIalhaMQzzx4253/xbzDyVYZwRggedQKwcvOy4DG1VZBwYOFJTtYfllJNwtyf
         9Sug==
X-Gm-Message-State: AB4q+uHl0I+vbOeimonpYTYHztZVE2iTGB756CqSQsyTYtAVGohtNeg7
	FvXBCg8gezjvTRTwRQufao5IT5dglCIG98SK0CxPPnxWsLUYteCAvfL+2hh+2eMPoUkOO+LpGNT
	9abYh24I=
X-Gm-Gg: AZFdTZcg/5fgpLH6E3FA9jQQzHac8jpvulSFvPTf6Kj1VL8p/5rVSHLFN54Mw6bKECg
	V7uT9LZ9S2soAiqOyc/1wSWUGzqIDKnnH2c60jvRdMmD03TPsSL9AqCZzNArHhgIwQ9w8jZIZ0+
	lN5jtw6dW1AudTM0WnT403IL7KXXydGjP7XVNdh92HjXONLxPz7ypTt3XM1d0XqKfmU+IbsotaJ
	q+uoP/p+WxipmdITx/f48KEROA4AtAlhRwwno/FpxRop7kAHNank673b7d5SlmjR1nE+pLESuKV
	jX2LfuXvKwCFdqN5wSGJnzEGIZ1rGILJ7xHflj49O27u4fauWForP2olVj7HEJ91MrErU2FhzL2
	pNG5vf7/zTFfUKGSrt2km+4bU/kgmTQM3xzKmcUYikM73FBd87yezv5Jpr8pEHSSLzDbKv8Dg0X
	FNRLWWfcNgW28mB0b5KDcrDtjH3h5o4SsgnePI7W0tvp3mTOHNC2qi8UhTmg9nn4QnowNI7RzXR
	FapWCJLFzxKhDzQUxQllo3JuS+LpDdNtvlsUZwODoHV2xmJe8btH5dD8VIkTPOC/xayS49mAkQO
	NMhlRHECzcNAEEWPSRQYeffKDAIYyx4lebK7034trGpFFc+kiaw8TagTKPEw765UNVqdJF18QAU
	f4EQm/y8/KsU=
X-Received: by 2002:a05:600d:1c:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bd9e0bf255mr20035085e9.17.1797505561135;
        Thu, 17 Dec 2026 03:06:01 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:8158:78e4:5a52:9a2c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c819sm14453388f8f.29.2026.12.17.03.06.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:06:00 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ 2/4] gatt-database: Fix use-after-free after a failed AcquireWrite
Date: Thu, 17 Dec 2026 12:05:57 +0100
Message-ID: <20261217110559.1053724-2-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217110559.1053724-1-simon.mikuda@streamunlimited.com>
References: <20261217110559.1053724-1-simon.mikuda@streamunlimited.com>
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

