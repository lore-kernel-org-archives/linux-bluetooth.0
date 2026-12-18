Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591654;
	b=VkeQM8MxTfXUS1abzp3IUzWda/680f/75gpOGZyVMICsYZsQLBU8gN1swpdYY8ste15x
	 HXViw7WsPhq4q6gWa1dCrGf5OdrDIF52g/8pYbKTztxpf2u7WahS01m27ujKB0mj/X9hF
	 QVWToubO8yQ2iYB4oL9Ss6hBMDGjQmUT4rjHzl/YSdeCamTQvPJFzw6ObzkKhJ/0zcgta
	 RW/7t8sorafJ+9zg3hlW+k0VUYL+AMxVOcw1zpLqhuiFDECZMjoyDOZF1YFIWHFSKxZSQ
	 1AujGYjSZ1N2WhsHrvojbcY86qM222mislOi/xjlZ9/4/wfaBJfHoAHOqiFfJyg5PBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=a+Cg4d+c44IsXXzeoTYRX+oAMyM4//BYoRL0X5hws/c=;
	b=TTn0Aw38lmCbGu3goZ/3M6rUUcepea72qR7/pG1m7dMorLhYZltJ0+MLoaCia8yBh4/I
	 FKtXpr+edFoal4lI4lpWB0bVilR1TW+8GEYmWUikmVQhrpX4PB8iFGMqi/51vaYrc1GaW
	 BsZwbgceoPyq1lBBcqNRSTvFgbMe7k/kAp5OiSIKvXLaCjD1/Z2x/i/BiN6Uax11ZKBC0
	 9ovtqqiFtE99Ri0ic++hskO+8oE61RgZRhnwp2kw60gLPgURqfjeb34cdfovv6NbeBPF6
	 EnOh/SEqbeFM4qfefTwsdGAgwofJ6TJLbrcIr6yBzE3YyaZguq1AFML3ctbV44bGzMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=Ffoh2OgQ;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51BD4606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51BD4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=Ffoh2OgQ
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so2712897a12.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 03:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1797591653; x=1798196453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a+Cg4d+c44IsXXzeoTYRX+oAMyM4//BYoRL0X5hws/c=;
        b=Ffoh2OgQPiRCDynUqHZHeHFFjoLvlMSWDRWiX1dV76hyOnOVXJOFyYx4eWWxHHcSeh
         nEOsAucYfrrUTVo/M6wgBjTX0RVtB7vVoG1bw4BhjBSzTUevVVTlef3lNk7oG0CRXXoR
         A7RaZ9dRRfGakX5wPhTRgV44vj+r+oz50+wo4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591653; x=1798196453;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a+Cg4d+c44IsXXzeoTYRX+oAMyM4//BYoRL0X5hws/c=;
        b=WXr+if/uUEDZdwx+8YPsJTFanugFKXytpgqa70WX3n4NQIvvVOY3y9d0vHYijMh9iT
         UNKieSsXpjuXzjCvpRFDeOwEmMRjEGjBEPvn7/l4/m/3+gdnTt0YkqXckaO7ybBmlccV
         2dR+SZQuChj9wUyLVotGBToUYcFz1ECf7ZzUSU286b5y0m3zY0iN4AEAG3+eEL0QiRsx
         PGpy6Rpc0K2z+iBU7kbBQ3Cm6NCexFixbU0m9o/w3Da9amTGJMaFocPnt8NrCGPqdEwu
         fk2y2hrMMdYOegSita74WAtqXAHjaZCxB07zq5C9nYZ4zsBRFDDa6DgIUYc4kttoxOUD
         APaA==
X-Gm-Message-State: AB4q+uFvWiBb4Wu0SiJs0vMNVujJgT27AmlUNpsPj93/TSgvsQJBIx6T
	oBeDoyfUx0nm6QbwTEH9SCfO0WuSncKyeB8djz+0lvV3T1My18Hgoi4FHJAudJQ1547qOApfIrR
	E49W2/CM=
X-Gm-Gg: AZFdTZd3tolOE555J23XLlW6aHxarW8+tcfIn3d0BzH4ynTfSBjsRJjcobPH6gQMcw0
	NWN5LczIxQxnfmOAF5Vqx0JsOtDaKKGWjAPkrBIIX87lZvgrl0/LgPFll0kc71zR4bSHuRpchsQ
	x4H6PyvQKrwe6+1GL+LSMNUr5LSl8mrhtO2EeLeHpEURTy/MrwKqI6KPmrxTt4yc/uH6V/9odOM
	WQAl8Skx+XJzRWpTH5StTxC+2nuVIkzaGGXFHWt+f4UDqNZne7UU8kfnWAy9lkd0aIg7oiqa9n2
	8E9pE04XnFpEZhb0NAb3/Kv7jjv7HnF7qwxbFkAskBy9bWATkjHkMqXJuTvDUBEFfiZsWMj+M4O
	i4Yu8SDXTddi88urIeNlq/9oN4PtrkGgyX3DcY63EBsUlrzUFudDoElLUlhx7CZDXYhBxVA30Dd
	9jDPHyzMNqhXj38ENRy3NRrtTNbE+j5bRddOBeWULa3vg+X+qgHNs/u9qE4mek3dFncITp+Ommz
	0coV26lAr7kwJS2WiVPuEM26vhHo2ZWcCEFa+QsyOlA3dtWGwGDnWjwobwPCMU7lOEF6EQYkzqw
	/eFXeVucSg5Bis+sp+hIGr1GuDj5iQkBGsghumqwdHRCKZ68uQijJerXpE57/NJv6HKF1/CVKLz
	7PmpDIN9uaMs=
X-Received: by 2002:a05:600c:6219:b0:4bd:971e:bdff with SMTP id 5b1f17b1804b1-4bda5f5e1a3mr23480385e9.20.1797591634626;
        Fri, 18 Dec 2026 03:00:34 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:bd00:e501:55a0:c064])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36fcfd3sm41561045e9.1.2026.12.18.03.00.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:00:34 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v2 1/4] gatt-database: Fix use-after-free after AcquireNotify
Date: Fri, 18 Dec 2026 12:00:22 +0100
Message-ID: <20261218110025.1393196-1-simon.mikuda@streamunlimited.com>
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

base-commit: ed0f6f1b91746de0755123c7906073b9b8a0761f
-- 
2.43.0

