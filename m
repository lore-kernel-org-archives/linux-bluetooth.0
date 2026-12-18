Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591645;
	b=KdltJILc+8k9Hi4AkaPTgNZ1EGI5+UbNu19PDm7gVRzp7AKxVaQZcR4qyaYmUBVgy2XF
	 o82I6QPID+YOdvAvzwGxAj+zzpDT9QCjZCyQcN2fCblLbbndDKJoMH1U3EuUadz4Bmsig
	 yUZjzf2khylwJEXxvUwo+yAvNH/4P5TXPcC1EkI6KVYIz14XlZuX3TexzCCAgZshAOqvM
	 9yu85YY/OK1rXfpdlQZobe7YJadauTlIqAAtXAzRtBJzcjaprLvIU07b/CDEw4JwrNq5+
	 QCgfLYwIidtvUXBqyIkf9B+5sHKfw/CLi615KelPtxcf5SKvT7B11QZ5gS5UQth8Tow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N9VmDX2Nrt+5aUsckCn6WDg3pjlAf6x+wQZ1OQDntek=;
	b=lzoC/m+tqucLvdaQXIKrRY79jD863HIpm1QoOAZT7A2ZnFHS5uYL0ye/OxMPTTC7crNf
	 QRsGTqtqubbSjiyHoC9n/r6Tv/vlRmMxgcZ80L8r6rvas3J2T/HCTpgYlLc7w9lLMKAKp
	 T5BZmtHHdPKIGRZtf36+5WBfrpCHo28/KTuw9be/xp2rH3NtQ+q9zLcLL3FUfYvQZkxSY
	 H2zprvdS/bEY1xkYYxgqGTiH5iUZbBEhM82ZD2cLKqP747rj04MBu8I8Y5dRB+5I663J7
	 AL0dG8jx6tK2z7lgM19XxKQ6e3PcUtkET54MIp29V1evB6vZj4Xt8hzbjjr1H2manrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=O15SvcXC;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF75606A32E
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEF75606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=O15SvcXC
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so17206995e9.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 03:00:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1797591643; x=1798196443; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N9VmDX2Nrt+5aUsckCn6WDg3pjlAf6x+wQZ1OQDntek=;
        b=O15SvcXC99FWEPtwtjuIQySw9s1IN+v1/YMHMO1KxQ6qaXmdc8NsL8QTwYcfd4Mv+v
         CByHJt22qfEyC/osf397e1i4zy3pvo1ADkAlYfldB9iChs0N+9iute6/ptIgn+4+LG2c
         ZvVPVHHNHDPmOGqdIz1RLoTkscohJhb7IXDz4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591643; x=1798196443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N9VmDX2Nrt+5aUsckCn6WDg3pjlAf6x+wQZ1OQDntek=;
        b=G9+GlcRXcJBYaZtdd8SsI/XoOtld8Ed94qlmzm5wN+DMIqy1TovuGg3M4+HqQ4uVZW
         oO7w7VM2yqPM2RLdzRs3XKbqncRN9MA/K25j/cUqccBzpyEkzJ3O+gaw/O0Euv0GHWfk
         aZmHgtpD9RR1DqwzRN8IV2ITm7cC5tsi4Rszqcw0mfWQtW0pQYa6vzmzu8Vez2Sg8yFs
         ukzBffcse3oCEPyMna2q+IARvmatH+rSIWR2oljvZ5wmJVa/XPvGoaJA18CG8VZYsNKV
         8HhKUlN9+bIWz5N8MqpqkTX//iRHdcPFhiWrOPhpHtpppSVl2Gh8B5OvdSrVScjbUCID
         EMSQ==
X-Gm-Message-State: AB4q+uGU5TlwVfw8BUTyrW06TKbdn37tlm9YAn468qyBEEg6AYdj9fKj
	Wntbl1tR2S+U63Z6UKRSSJvvUPobVN/Obg/KUHJh3iC8YSZntO7lhGVsZ7e0bjcA3mAcMc2UvPD
	WQbhedmo=
X-Gm-Gg: AZFdTZfM5z16rrwhiI/kdAsOVnFPu7C9bzrigqFp47SbulVnf/fEy2y9jbF+wqIP3Kr
	XrGlnhKXBN4kqhMoOVCm7Ip3L5KopXtKMRxnY8tUDR3cp1nFRUr2m0GugcC7WMBggthzRhpFJPg
	mYeVzf8AdQU/1NHM7ZUrwTnN76rULdPAcTi3865F8ALDq1zLCOTgLAaMQ0nykif+P5UAs/mBgHN
	IQyGUm7UUZz8M56nEd8fqgmgkYU+mJuONryOqh/2jlzEV681Ul2MDpF/UNeG0u2EapeTQZhJWKW
	7zkxtQsXT0mOvEbZYzIh8xobOAR6tufk9/U8cJy+3ekrocxEYaOJYxW2aLCNTjJMHYITaoCQ5MV
	2ONvbfioc1JiCWLyC8bhu366SECw+N0apqiPcbx+cYpXWoUo6fXvY2Jbl0UQ90ZQJZpzO3jsRh/
	W0KBQN1fBOXLuCizzcZ1QuoSiuiupT5b+mFuQVqXgkq3PlS3iusSzaJV1KY58sWP6plaGELVMW1
	Y9E1lR1X/ZSbUmq6W4UjWLxASdKLajLwFsww5i80iBV5O8PrTDLhslS/p2HiWuV7OmEVMqPvE6V
	OAhQWmjvYBe36pB6JvOjBmSjgNY8CtXEIPRJ+wJbMn1qmhIR9kV4pVdbk4VP49s07lZ9sSouOJS
	cYBeKIr9s8PM=
X-Received: by 2002:a05:600c:3515:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bd9e0cb27bmr98271195e9.20.1797591643197;
        Fri, 18 Dec 2026 03:00:43 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:bd00:e501:55a0:c064])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36fcfd3sm41561045e9.1.2026.12.18.03.00.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:00:42 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v2 3/4] gatt-database: Fix dangling pending operation after disconnect
Date: Fri, 18 Dec 2026 12:00:24 +0100
Message-ID: <20261218110025.1393196-3-simon.mikuda@streamunlimited.com>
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

When the device disconnects, a pending operation forgets its
owner_queue but stays in it. Once the application replies the operation
is freed, and the queue is left with a dangling pointer.
bluetoothd built with --enable-asan reports:

  ERROR: AddressSanitizer: heap-use-after-free
    #0 cancel_pending_read src/gatt-database.c:459
    #1 queue_remove_all src/shared/queue.c:341
    #2 queue_destroy src/shared/queue.c:60
    #3 chrc_free src/gatt-database.c:491
  freed by thread T0 here:
    #0 free
    #1 method_call_reply gdbus/client.c:1078

To reproduce, on the server, in bluetoothctl:

  gatt.register-service 0x1234
  yes
  gatt.register-characteristic 0x2a3d read,authorize
  0x01
  gatt.register-application
  advertise on

On the client, in bluetoothctl:

  connect <server>
  gatt.select-attribute 2a3d
  gatt.read
  disconnect

On the server, in bluetoothctl, within 5 seconds of the read, answer the
authorization prompt and unregister:

  yes
  gatt.unregister-application

Remove the operation from the queue on disconnect. A write queued behind
AcquireWrite has no call of its own whose reply would free it, so free
it then.

Fixes: 838c0dc7641e ("gatt: Fix not cleaning up when disconnected")
Assisted-by: Claude:claude-opus-5-5
---
 src/gatt-database.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/src/gatt-database.c b/src/gatt-database.c
index 94c511aa6..37a963c2e 100644
--- a/src/gatt-database.c
+++ b/src/gatt-database.c
@@ -160,6 +160,7 @@ struct pending_op {
 	struct iovec data;
 	bool is_characteristic;
 	bool prep_authorize;
+	bool queued;	/* Waits for AcquireWrite without a call of its own */
 };
 
 struct notify {
@@ -1002,6 +1003,13 @@ static void pending_disconnect_cb(int err, void *user_data)
 {
 	struct pending_op *op = user_data;
 
+	/* No reply will free a write queued behind AcquireWrite */
+	if (op->queued) {
+		pending_op_free(op);
+		return;
+	}
+
+	queue_remove(op->owner_queue, op);
 	op->owner_queue = NULL;
 }
 
@@ -2602,6 +2610,7 @@ static void flush_pending_write(void *data, void *user_data)
 
 	/* In pending_writes it would hold back the next AcquireWrite */
 	op->owner_queue = chrc->pending_calls;
+	op->queued = false;
 	queue_push_tail(chrc->pending_calls, op);
 
 	if (g_dbus_proxy_method_call(chrc->proxy, "WriteValue", write_setup_cb,
@@ -2888,8 +2897,10 @@ static struct pending_op *acquire_write(struct external_chrc *chrc,
 	op = pending_write_new(att, chrc->pending_writes, attrib, id, value,
 				len, 0, false, false);
 
-	if (acquiring)
+	if (acquiring) {
+		op->queued = true;
 		return op;
+	}
 
 	if (g_dbus_proxy_method_call(chrc->proxy, "AcquireWrite",
 					acquire_write_setup,
-- 
2.43.0

