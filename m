Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591615;
	b=X03eHeyo+28qS0hjcW0k9WHh6SaWLN+0BSmDpAfHQfl657A5Buf1jGwr7lzS1Y9pCGJL
	 YsqqCWinTD4o5OaBaCt3wXM3vu6Pt+EtJ1xvUAPHO+Vsc6KXoa4hJREdgJloZUq6ZniCu
	 Om+Fg6eL3M2JUdCHH+3Em94zrFb8LVLZX9JhWXe7ndAAA5zIzPhMm64MRjoHGRH53On9+
	 AkE7QrPU40qB9pDvU7UN7WEkveNANqhtsksrITHJA2b7shKxsbJcKLw5ajk6njiaX5QrX
	 +3xmRrQrHNN8eOwLI2E6CvvpsID7wN9Zd8uQambjPaTFMDOaxWdrZ+2tGAA9A2qfUFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OON8F/JoayvrHA5JH3ZsiCeWaMA9/hOk4seUX3TOUSA=;
	b=vcC5axq9r4DnCfC5fTLvRu2kR1OD9ZqbL1LtDabPXIlITQHRdp8ReQih1fm+7PHgvN3f
	 jrr3Tfh4aa1hLk5pE4aiJeeqoEjrWKr/vpLrQPJ+0hvvqOXPMMxwvosfPojHNUl/Cro58
	 zp3H1FCMBRgGMw4i1IGiKSIRhbmetilcCs9teTCfiJp/UMgEyATWDDPwo70RLuYuvhR2i
	 NtepZj9MWMJuD7Xhgryqi/T+2tcz41CcymVfxC0udWJvdvy2pkWzpbSwc7UJTy2udoGGl
	 yzlBxI9c+sa8ES8QDNftbq1gIx5+P+IRJbwD95JjYLBrPj1Wu/VMLLYUM7fmyvkw1BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=Qafx42hT;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBECA606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBECA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=Qafx42hT
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so10699025e9.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 03:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1797591611; x=1798196411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OON8F/JoayvrHA5JH3ZsiCeWaMA9/hOk4seUX3TOUSA=;
        b=Qafx42hT2UD7Z+DQMPqK6P4V1iCwThHR6Eh4MIHbPkLhna42REWiGJpjKfKZUXiLN2
         WL0izdCKlbUCHZbP9vNqF98MCReEjiERsjoP62Oyl1lG0D4WWeV3h3VH7fdsDgITl014
         qInl/tWb+apOKm69xOMH7xGmMwkB+lJ74XGfA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591611; x=1798196411;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OON8F/JoayvrHA5JH3ZsiCeWaMA9/hOk4seUX3TOUSA=;
        b=KOghWJYWMo75ozF83dXgVEhHGyQAseXb1KoTnokvh98xBdqXm8shTE8+M1w+7OqpLW
         Rn33wJG/9zIxwzNl/m8IKrb+Z9RRXsjpuOISCq8YOkYJ0rYh7REZEW80O5DhEd/0JEOz
         8ptGms0/kUC23KBIBOBi+8I/MZQV9nIzqkiRtz2W9jTkOgdqt1kgcGYhM8+qkeDrwPJY
         +VgF+rL5UUaZ5GcWxJOF0UK5dpixKf+p6wk8lNpjt5ow1KGz1X6LxCTqtNC8A1ahDZn2
         T/lo8VQKEHhvVLGsxik/Wl2NYzm3fiIVG2SpIntyBjJIdGnFohOVm5XdNbpM1OmGeEFN
         NzlA==
X-Gm-Message-State: AB4q+uFdVHfE0KqYsO9oskF03I4DHv7mY7nEMoy8I9aT2qOq9aUVbtCf
	tEqK3Ga/6VmT/x2tPrD/r2cm8F3CSe4J+0ZxieiSI7EZ38PJJ1eOAT2c2tFPIsdxKAM+cY5OXaZ
	ImBiCwQM=
X-Gm-Gg: AZFdTZcGEw5XSpavtD6UKE+fzwq+DUQ3TECVjrOYIraD6pfVhIVQUEGzTYkRGuD1K8s
	XfPhIzopihA+ZlsZv6NA/I9OMMecS5fA4RRpLtdSnSpKav7QBBgomikPNoznT9Ct3jSK/B0EM36
	uwq/JDZpSJDM5Py6LDbG2h0ptHzY6+CJUF9yXU2r1OCmEmoq3nMcKI98YMZ6ZCkXZYGkyOitgm9
	4/oYNQFv4sHdKvbBtBXzCw8utUtHgIdo5tGMb/OgWhIgamAbI7D4qEFiJ4CTGdOYii/qq+jRmh0
	eMdFqj+PG7vNAFiBnzSuBY6q8nLmgJNv8/AzH+0DQbclqFuedsQLzDS0VxK2plVyE13S2Qfdlv+
	lZkOrmteyPRg7lemRMAawQcP25Jl7dZgLv5HAkSGSnRvwZ74QsAq7yUFAz7ryIL4co0LbkA0XjP
	bp1YrF+3UXljiMnXERGr56+f9GnWRNfMcY4ZAgmpx6BaQ1tBd6knqv6ipTI6BALbSkccd2Igq2B
	YNM6ZDKgTNDfuV+AtVvJOT2ltyPpHPTSeGuMceptLW0LuRJYURb0cmCk8CdcmOWXaSV+/Pxof3J
	ZutVCQi174qnP5VIOQHQMnXtd5PsS9SNAK+aUDUX8B9y3V2+2VixrvhmrigoAnOO1cRraMpV
X-Received: by 2002:a05:600c:6383:b0:4bd:8bad:b53a with SMTP id 5b1f17b1804b1-4bd9df4bb19mr86065855e9.2.1797591611469;
        Fri, 18 Dec 2026 03:00:11 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:bd00:e501:55a0:c064])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm281581245e9.13.2026.12.18.03.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:00:11 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v2 1/3] shared/att: Add bt_att_chan_ref/unref
Date: Fri, 18 Dec 2026 11:59:50 +0100
Message-ID: <20261218105952.1392663-1-simon.mikuda@streamunlimited.com>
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

A channel is freed as soon as it is disconnected, so its users can't
keep it until they respond to a request. Make it reference counted.
Once disconnected the channel has no bt_att, and sending on it or
cancelling on it fails as it does already for a channel without one.

Assisted-by: Claude:claude-opus-5-5
---
 src/shared/att.c | 34 +++++++++++++++++++++++++++++++---
 src/shared/att.h |  3 +++
 2 files changed, 34 insertions(+), 3 deletions(-)

diff --git a/src/shared/att.c b/src/shared/att.c
index 10ac4a3c4..0dad42cac 100644
--- a/src/shared/att.c
+++ b/src/shared/att.c
@@ -37,7 +37,8 @@
 struct att_send_op;
 
 struct bt_att_chan {
-	struct bt_att *att;
+	int ref_count;
+	struct bt_att *att;		/* NULL once disconnected */
 	int fd;
 	struct io *io;
 	uint8_t type;
@@ -653,6 +654,28 @@ static void disconn_handler(void *data, void *user_data)
 		disconn->callback(err, disconn->user_data);
 }
 
+struct bt_att_chan *bt_att_chan_ref(struct bt_att_chan *chan)
+{
+	if (!chan)
+		return NULL;
+
+	__sync_fetch_and_add(&chan->ref_count, 1);
+
+	return chan;
+}
+
+void bt_att_chan_unref(struct bt_att_chan *chan)
+{
+	if (!chan)
+		return;
+
+	if (__sync_sub_and_fetch(&chan->ref_count, 1))
+		return;
+
+	free(chan->buf);
+	free(chan);
+}
+
 static void bt_att_chan_free(void *data)
 {
 	struct bt_att_chan *chan = data;
@@ -670,8 +693,8 @@ static void bt_att_chan_free(void *data)
 
 	io_destroy(chan->io);
 
-	free(chan->buf);
-	free(chan);
+	chan->att = NULL;
+	bt_att_chan_unref(chan);
 }
 
 static bool disconnect_cb(struct io *io, void *user_data)
@@ -1271,6 +1294,7 @@ static struct bt_att_chan *bt_att_chan_new(int fd, uint8_t type)
 		return NULL;
 
 	chan = new0(struct bt_att_chan, 1);
+	chan->ref_count = 1;
 	chan->fd = fd;
 
 	chan->io = io_new(fd);
@@ -1837,6 +1861,10 @@ bool bt_att_chan_cancel(struct bt_att_chan *chan, unsigned int id)
 {
 	struct att_send_op *op;
 
+	/* A disconnected channel has no operations left: its queue is gone */
+	if (!chan || !chan->att)
+		return false;
+
 	if (chan->pending_req && chan->pending_req->id == id) {
 		/* Don't cancel the pending request; remove it's handlers */
 		cancel_att_send_op(chan->pending_req);
diff --git a/src/shared/att.h b/src/shared/att.h
index 4bee694e4..7287960e2 100644
--- a/src/shared/att.h
+++ b/src/shared/att.h
@@ -35,6 +35,9 @@ int bt_att_attach_fd(struct bt_att *att, int fd);
 
 int bt_att_get_channels(struct bt_att *att);
 
+struct bt_att_chan *bt_att_chan_ref(struct bt_att_chan *chan);
+void bt_att_chan_unref(struct bt_att_chan *chan);
+
 typedef void (*bt_att_response_func_t)(uint8_t opcode, const void *pdu,
 					uint16_t length, void *user_data);
 typedef void (*bt_att_notify_func_t)(struct bt_att_chan *chan, uint16_t mtu,

base-commit: ed0f6f1b91746de0755123c7906073b9b8a0761f
-- 
2.43.0

