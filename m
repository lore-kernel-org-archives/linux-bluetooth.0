Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505563;
	b=KrDst0y3pwd+rUN+P1kJor4OP/0QTmzxawXcXeX/eKdMaGFZFzIayEc01sBSc5AmkGbc
	 sQwW77Bvu/RjRFw2Qo02XhyNfocXskci7L9G1FAABLXbCSp3Zz7i5GbtFr3Xtj1xa5/Mb
	 sgt0vYRlML4Usg3CDgOnugkEpG/BNOmTLyN94OzqqHE/M+PHVeGg0D+SH/Hj0F+GRcHJl
	 /D8e8wuPrUiPHTTI3RZHQbhAScTHtp57KyennIleasQz7SG03EwXc4yuxhrEComHSA1CU
	 CX3lOI2nOxFPyWvra8ZERttoDbllBD/0+bXTA0itICsDpdOl1WR0AHOBryLpzoBrmuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ALam8qHOUaQiP6Hu+xBYYdnNiSm1/GMLXwjhFGZqEHQ=;
	b=mKqg/gFmRjFm2ArGs2z2+5CNYdlUt3FvgqdNqbbTfy2e0C3frz4efBWYG4HmKlDDognG
	 PkWiRnUiKWTnzHzhiwRsSJUJLsakLsKIY5I7LkF1atK3+E7OxKNPxXFN+bsODXCRCAsue
	 q8gUpHjz+6ircZaYHchQ4hx6e5kURQ5JU6jEgAMVibc77HH/RLOQaalC8+yioD6ieucvT
	 RmDj3gDwIaMK5fqq5VWTaUiOJz8K5ygpSy/nD8Tl3e7HjITm1KunvjBIO5yhYAClvUMKl
	 eYoOHTJqpZY0K9G1sY5FE9pkQUuMzfk7ulFVcwV08fX9Zaz/ORGCjNLtKYSCFE3sneA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=guPsmFS4;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B284B606A331
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 11:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B284B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=guPsmFS4
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so368528f8f.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 03:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1797505561; x=1798110361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ALam8qHOUaQiP6Hu+xBYYdnNiSm1/GMLXwjhFGZqEHQ=;
        b=guPsmFS4RvreP2ooPgGLgrmwH+aUG7Ppprq6hYA35mMZFGhDzQ2a8ulpQavj+G44si
         cW1G2FQXYP36X/W4n0oF1ZR9yxtKGD2DEYpuwO/Qp20BFw4JFiDaERuxkqzVTVyKtIUK
         sB/mlfc0vqy+YFjpTXsQ3Y2+iU+5xKfVZIdyk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505561; x=1798110361;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ALam8qHOUaQiP6Hu+xBYYdnNiSm1/GMLXwjhFGZqEHQ=;
        b=1HPnwXjXSQ/Ia1ao9bNBR5DhpRhS2O3DssUTd+CETblh8Cppl8oDiGBAPWJ7EyT06h
         U5OShHnzyecWWv/mryLxc+fkPK/Op2/aNUXU9F5aAkTC4jH1M/d4sYbPEeZsi4na6I7i
         a91vWgAXfiTS0I/oPtJmIUNckbtrKORJcaCc9FtdHY5uEbtil4/bb3O7IiztpXO4VlTR
         9V4M9eTO16nwH7a2zol+oHcJaeq1ED8eioqvlI4lVYk1BXveKg5G1rTZ5XhWfP6uHkM+
         YML6h60j8dm6cczKx0Cw4BBiECG/8MN/KxRbZ8tnCQSznIPDz/LsLv+YRsHes89DzK1J
         vXUA==
X-Gm-Message-State: AB4q+uEP3ur9v86jxAkE/+ckSmbXw6JMDkzVsNFtP4l/PokVPUnmEt81
	ySOAf5+1Ec0sqEmZbrWq7FG3E88Rl3ZIrzYYtHA/6z8wjeVJihdbIMrWPbMz8XyaVIST9MYoHNf
	Woc9+Fgo=
X-Gm-Gg: AZFdTZeJ/v0WQcXI0C47LjiNtuOY/84LnXT7JdJU5mw9VAanT0iPWamHkA/+nj3imBM
	uTB8xEOXnVcGQHlveyCnM2hu/o3BTjmo1AMFPFQfBghCFH4MCTuVOMhKtMUSAmG+zrQRdlXvNj6
	7sJfFE/CFVkZJyLynfd7FFP3W/Rtc/TOPdlvjhOFhI39N6MK0KE44BPis2cDW28pNgb5qrtQel0
	VtJxqOtAJnqwb3h9cSo9lsH5Jd/WplNy1hJddic4Jk31u6D1gwE7Lfp+a2gHpaHuA/FjHcz1/eH
	yH8VRCI6qc/QNLj6BH3ZDVaUTPDF56ZoTjO23utwGg/Km3L2YvMA6whLi+hcLkNkMawUqeHZ1RR
	RWEie0qUw1hC1XbxdTq8r/HqSqS4sCBi2QfwXvfWlrvre/NkH0omiSTwyPeRDkQIZbBJhFQoQYQ
	WxKO3CKGgBLHHmCoW6KlDgyIQDJu5oQU0jp3T/cS4tjOZRhGqeTKKesjarumacyNeiAE/uQBfsI
	1wUnR7hgBkCpDSyAUhQmWZWStWd9inWObzT9uMKvJMpAkHZydY7YXpJVW3DQ4BEdf7MxbvwQm/M
	F6RtvXTwmmm3z+hvJa9tPW4gzPTdDR66P0WYK/7T3E9+VcGM0yJGAv4/Qkx7epi1sntc8dtyvLh
	qOy8dySIWtV0h
X-Received: by 2002:a05:6000:290d:b0:4a2:edb3:5d45 with SMTP id ffacd0b85a97d-4ec1f2a1182mr2372727f8f.41.1797505560709;
        Thu, 17 Dec 2026 03:06:00 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:8158:78e4:5a52:9a2c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c819sm14453388f8f.29.2026.12.17.03.06.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:06:00 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ 1/4] gatt-database: Fix use-after-free after AcquireNotify
Date: Thu, 17 Dec 2026 12:05:56 +0100
Message-ID: <20261217110559.1053724-1-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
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

A pending AcquireNotify call has pending_writes as its owner_queue, but
it is never in that queue. When the application goes away before it
replies, chrc_free() doesn't cancel the operation, and its owner_queue
is used after it is freed.
bluetoothd built with --enable-asan reports:

  ERROR: AddressSanitizer: heap-use-after-free
    #0 queue_remove src/shared/queue.c:243
    #1 pending_op_free src/gatt-database.c:992
    #2 method_call_reply gdbus/client.c:1078
  freed by thread T0 here:
    #0 free
    #1 chrc_free src/gatt-database.c:492

To reproduce, on the server, in bluetoothctl:

  gatt.register-service 0x1234
  yes
  gatt.register-characteristic 0x2a3d read,notify
  0x01
  gatt.register-application
  advertise on

On the server, in a shell, freeze bluetoothctl to leave the call
pending, as it replies right away:

  pkill -STOP bluetoothctl

On the client, in bluetoothctl:

  connect <server>
  gatt.select-attribute 2a3d
  gatt.notify on

On the server, in a shell, make bluetoothctl go away without a reply.
It is stopped, so only SIGKILL ends it:

  pkill -KILL bluetoothctl

It can't go in pending_writes, acquire_write() takes an operation there
for an AcquireWrite in progress. Add a queue for the calls that don't
hold back AcquireWrite.

Fixes: f64f05a5156e ("gatt: Fix Acquire* reply handling")
Assisted-by: Claude:claude-opus-5-5
---
 src/gatt-database.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/src/gatt-database.c b/src/gatt-database.c
index cbee49d59..e83729564 100644
--- a/src/gatt-database.c
+++ b/src/gatt-database.c
@@ -130,6 +130,7 @@ struct external_chrc {
 	struct gatt_db_attribute *ccc;
 	struct queue *pending_reads;
 	struct queue *pending_writes;
+	struct queue *pending_calls;
 	unsigned int ntfy_cnt;
 	bool prep_authorized;
 	bool req_prep_authorization;
@@ -490,6 +491,7 @@ static void chrc_free(void *data)
 
 	queue_destroy(chrc->pending_reads, cancel_pending_read);
 	queue_destroy(chrc->pending_writes, cancel_pending_write);
+	queue_destroy(chrc->pending_calls, cancel_pending_write);
 
 	g_free(chrc->path);
 
@@ -1943,6 +1945,7 @@ static struct external_chrc *chrc_create(struct gatt_app *app,
 	chrc = new0(struct external_chrc, 1);
 	chrc->pending_reads = queue_new();
 	chrc->pending_writes = queue_new();
+	chrc->pending_calls = queue_new();
 
 	chrc->path = g_strdup(path);
 	if (!chrc->path)
@@ -3050,7 +3053,8 @@ static uint8_t ccc_write_cb(struct pending_op *op, void *user_data)
 	if (g_dbus_proxy_get_property(chrc->proxy, "NotifyAcquired", &iter)) {
 		op->data.iov_base = (void *) chrc;
 		op->data.iov_len = sizeof(chrc);
-		op->owner_queue = chrc->pending_writes;
+		op->owner_queue = chrc->pending_calls;
+		queue_push_tail(chrc->pending_calls, op);
 		if (g_dbus_proxy_method_call(chrc->proxy, "AcquireNotify",
 						acquire_notify_setup,
 						acquire_notify_reply,

base-commit: 7ee714ce58a25b5c350294d80d34b7428ac50706
-- 
2.43.0

