Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736509;
	b=C9XdKbMRr1/tQ1EwdfsC9ZQmuGplpF4SrP6YNFQEAyRKX+eyz5e9wm9qGetiovwd6aCx
	 NZTUfNGOrV2aXpWKxJwAWBRO/acObciktYWiLAprr5H0EodDQ3A8gUNAVzvZ6OVGD6u+7
	 2NPxQNiF2qWVa0UETz5TJjiVIXjKVehiJYDBINQwCb5qyo69IxhP7jlnUD83zvyG/Oifb
	 7qUwHKApxYPAg16B0Ucs2FsmbpQy/r1u2fpuVCYBj2kUy//sp1pngLp6NHv987Htxcyrg
	 wvfKuZ8gg6lnOUgHBqU4CmhV/0zKnRR9yP7zPMKPYNiDekTIpgqHhUwHihpGHa7+1qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8xFZA4rbG+brXcFLXMyI49gYPQp7W7oRX8nWpt0g/Ws=;
	b=dNXHT1AnDNSDhtcbXZTSgEk6T16psOwJ3C8RA9EzRrsLI9DXpD1E38ApP6qZVB3CGGKA
	 E/M0zpkIAMy989vL51N2dtXQ6X6JgCCJX712WbWatd5vCYjPO1UGOBjvpnB3qgRSdW357
	 ToIOLxbkuI8gVcSg2KlTDWTQWIU/82mj3n78H3iSEKwS5pmKiR8ELrY+uw8uuI5Atxm+f
	 gXjthh16FV2zSQEwb+HJJ5SUDrtjPflOzuE3erq3t65tF3fiEXsFc/fkC4yOQyLQZotKG
	 IGccemZVnZ5P7uc2RV3jIDmG4dOj2JPE+FkUxWw4T+1borLZjfUECqHazlujJ0CSoPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=nLO8478a;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 940BD606A32D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:28:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 940BD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=nLO8478a
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso43985325e9.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:28:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796736508; x=1797341308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8xFZA4rbG+brXcFLXMyI49gYPQp7W7oRX8nWpt0g/Ws=;
        b=nLO8478a/VdCnBvmGcBA0mrR9m+eS9CsqAL51HElfL5G/nuh4e7+dZlWas0NEAspYk
         WkkjHdY9HsD1sEFdmISFWBfKzDnMjqK73a2n6L+wbVrHv6ANRCc1PU6Tqe6fhDgobSFT
         SMshmQwgx+yFCrK6kAH+yw6IpG2L+9QszsNVA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736508; x=1797341308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8xFZA4rbG+brXcFLXMyI49gYPQp7W7oRX8nWpt0g/Ws=;
        b=aEYdxNcyL/Ma6A5gAETO26ynfgaREFI73FD8UWO08Q0UHvCo6+dyZGt+DOgXF0NekH
         E/SpHNVryMXM7hdnel4qig3y6o9IQNZ4KrDT+8NcTpnshs1YBeNvenXzh04AR86n0Wk1
         X/3oZOObMnTLKxQwsR2cGwIcj/i/wPCNGIu/mi4bV9VqUWxn/dDm1ZI6QdTWxBlynTAN
         sV0gYLA/RWZuCVX1WxjOIKGNuQ9s94mAvZYP8BRFkT7Z6r+euPApxY5fjHpzV1fOWkd4
         Ietjfc3iD3l67r0Y8ZndliZWkolbUJl4bGdEKcWIh6G0C93TlYmDJDY932nggXFhDQpu
         K1Bw==
X-Gm-Message-State: APuU4Z9pJ+a6CA8/LSHlxgL0VPehayrYYuPo6sEX+f/xXPcDH5z5hy9I
	o/5n3mUgDDs+lx6D/xRojoYr51lqs+O44v5M06EfQOm3aHXsLx3ZjsxIpbKPt12XMyn+pQ1iEzU
	RtyWhRog=
X-Gm-Gg: AZFdTZc4/VIu1lECKilgO0vg0DSuw3Up2MbWYfy4ddign8nF3WqK0AmVzRV5kuAqRX6
	zsBOAIxJzJH1/I5gLLd7dGqOp/eTdcvOmYrK/UJtH97FbBtlKrk0wSPZlykErIZLfm1nOMowx0X
	BB8cJIT1/6CIWK1L0Mr0p2ErOZ/oFhGHMZ8KeAHXvm4Hi0s9O3XjWIqv2Zp8dCM22CrDCsMWiQR
	iMZR5XEdOwRUtpOhnVeyKBn0iPjmwLE2Fh756rhptU9L87LvVzI8RoUToYRbC6PtWXaGxxhj4wH
	LqJPompOONeC+lVYcgPOsw/pjuZIobn5z9E7B0MKyFW/DSaloFImsFaaIKiKOVYLI1K/gvtVL4B
	iQXkETwJ1QuvjjVqDVVhdupLQLyr97UAkQJbAq5hpLCD1iVd5gC2wUwth25IajAOH9mc89vUEFV
	5Ts+HQi4bcNGhLt4vkTiUkXWqSgcY6VKitk2gwS559QJxeILiWxQH4Piww2OlwGq6UwFo29Whed
	FVEdUOYIKuVmIx4csPOkobd8JdzBpSnfZ+SKquQw7f+k3DhziJybHL4995EuMdM8YGXVYNn95H/
	JqmnbfwXDgQ86oHr/UpedX1SMGfn0GRREcHNe31UauMMF+LOKlU4DMEYuglU11C80w==
X-Received: by 2002:a05:600c:46d1:b0:4a1:e6a9:4086 with SMTP id 5b1f17b1804b1-4bc089de4f9mr43378015e9.0.1796736508112;
        Tue, 08 Dec 2026 05:28:28 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:c938:714f:97dd:e93e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a2affsm49496745e9.0.2026.12.08.05.28.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:28:27 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v4 8/9] shared/att: Add bt_att_shutdown
Date: Tue,  8 Dec 2026 14:28:03 +0100
Message-ID: <20261208132804.1892773-9-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208132804.1892773-1-simon.mikuda@streamunlimited.com>
References: <20261208132804.1892773-1-simon.mikuda@streamunlimited.com>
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

A bt_att user can't close the bearer itself and have the disconnect
handlers run. shutdown() on the fd isn't enough: the read handler then
reads end of file, takes it for a short PDU and keeps its watch, so it
runs again and again and the disconnect watch, at idle priority, never
does.

bt_att_shutdown() closes every channel the way a timeout or a protocol
error does, and the disconnect handlers run from the I/O event.

Assisted-by: Claude:claude-opus-5-5
---
 src/shared/att.c | 20 ++++++++++++++++++++
 src/shared/att.h |  1 +
 2 files changed, 21 insertions(+)

diff --git a/src/shared/att.c b/src/shared/att.c
index 45ae9698e..369666a83 100644
--- a/src/shared/att.c
+++ b/src/shared/att.c
@@ -1451,6 +1451,26 @@ int bt_att_get_fd(struct bt_att *att)
 	return chan->fd;
 }
 
+/* Close every channel, as on a timeout: the disconnect handlers then run from
+ * the I/O disconnect event.
+ */
+bool bt_att_shutdown(struct bt_att *att)
+{
+	const struct queue_entry *entry;
+
+	if (!att || queue_isempty(att->chans))
+		return false;
+
+	for (entry = queue_get_entries(att->chans); entry;
+						entry = entry->next) {
+		struct bt_att_chan *chan = entry->data;
+
+		io_shutdown(chan->io);
+	}
+
+	return true;
+}
+
 int bt_att_get_channels(struct bt_att *att)
 {
 	if (!att)
diff --git a/src/shared/att.h b/src/shared/att.h
index 4bee694e4..f2dd00ef2 100644
--- a/src/shared/att.h
+++ b/src/shared/att.h
@@ -34,6 +34,7 @@ const char *bt_att_ecode2str(uint8_t ecode);
 int bt_att_attach_fd(struct bt_att *att, int fd);
 
 int bt_att_get_channels(struct bt_att *att);
+bool bt_att_shutdown(struct bt_att *att);
 
 typedef void (*bt_att_response_func_t)(uint8_t opcode, const void *pdu,
 					uint16_t length, void *user_data);
-- 
2.43.0

