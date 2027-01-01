Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762931;
	b=u0h2shwuPxudBbP3wugstwC9MKQu+NOcdUvm3mIes9YHD3/5YoAHoD64cbp9dqnanfZ5
	 TZO60NYr+33HXTL14Z7hSr/cOy6KkVOdrQn2DwvUdQMyNjQuqcsXVwWc5aVqGel8665Nr
	 cM0rTyt8ICFH0UwD+vPZtSMLzSdbq2koYzOXN/jStmEHXGmzCWyrnt1cms9L/XFKiuWB1
	 Fo9ioLbS7YLqE9jYBqPd/gP+l+xPHEq7XS6cJ+KHzt4q4g4LN4LvmNtYbpTu/NPjO395l
	 B2JNF0Vk3XCwqu8gKAGr0X2Wt+WQbRp2G709JaOaNkCC02FXjD9uGvnMTCzZhZDnBQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=ifkAVFnKH9InhejiEFbcEonZVmc5dS6cM/8GisRP1zQ=;
	b=E7vuFnUsIhWOwdxr1ynh5TdrxO1KcjUFJYnMvjygUVil5sylXbdM9HZU8JbZuYRfHn6h
	 CS8k/5c4gdsF8NjqFRzZqjFvsU8mHN/AS8bzXcqsjP1SO24owPX/UtCS8CbHpKqeSDZoG
	 4GOfXuxqztHW4Nbd3DPKqb9SdjcqU7VjW+LMytR03bHsbY3lp5GD3euf4TNMfsDqZ6X7A
	 9KcyC0xTrI9flScLEBHp+csye51TEzXZjaXF2cL2TQS1ywpAuPXmMpvxDzLWadRkPb9Lo
	 Q4Lhki/sAy+8RHcRbVuwe9imGPuJBmnyRopFme0dQIJxB6Iyi8IGxmAuEm2O3Bsh2Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D4Kmiupd;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C892606A683
	for <linux-bluetooth@vger.kernel.org>; Fri,  1 Jan 2027 00:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C892606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D4Kmiupd
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso31449725e9.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 16:22:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762929; x=1799367729; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ifkAVFnKH9InhejiEFbcEonZVmc5dS6cM/8GisRP1zQ=;
        b=D4Kmiupd1LQwTFw+jKIB0papjyxGhGysVKbLhXHfFkPUGKB+DDS+RIdDyKL4hap/Xx
         UN4MMpSULN3oD5F638teL/oJ1cdHsKOsGW/IIZBEbJ6A70IRJW3QCVmvmTQv4nZsUXrR
         fubAma98fd2qgk7WNjvD6/2lh0s72W+qZP9U6cmvHmVk0lqi5Y1JLMJyZHs30sXv0Mhk
         7hkxcQw13QeghvEOzETrsZ6C60jxwoVgVGG7CaUfWbRcxXt8KyHKzy323LFmbnz8Rip3
         d9D5DpN5cxL6ECTcrDA9PSi31GW5Do3GmKdYQFcbZbbiO+/+ukRXWyYFSIEhB6s9ZLzv
         v1CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762929; x=1799367729;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ifkAVFnKH9InhejiEFbcEonZVmc5dS6cM/8GisRP1zQ=;
        b=HsVM7+EXryQFTfApUMWut6QwJGF7RVynL48/RVw5QSPaJ0bGeSXCl9Ctv28t2mqGMP
         vFIHa3fH4DBXFN7ONbxZo074iGBNxaKVgh1hakXlDFX3zNYyreGssdLXfebgAvtFSTqz
         oxH+/uClB/KtQVjZ6UPRtJGft2DM0PK0RZrcLDfbcqVGdRihsoXwBbjN+IglxzCHWIfG
         +3Y3fZogyfIHQTVftAwauhfDNSj48ClC4mnzNv5MtIwrVhCfjNu46gUPqDErpZeZFtxs
         jkdzDr8pW6Kegr1mkpH9peDFtoeho+f4XXws20EPvHjVKb40/g+q7DJwLmBrlGLo/PoC
         74Vw==
X-Gm-Message-State: AB4q+uG93XozKsULvw1hvh3LQAhrHw3MQ8v+UsnwIT/ZDsC9QCLjcmHz
	/XKVzk9rv1EjZd2c00oWHHFB1t7kii4nJXmbeMTm0jnRfMXdDlb69AEg
X-Gm-Gg: AZFdTZfNCJvyVbeVy/1xcR1HL3KkZ0gOyw5P7uWFbK5bARf4FQWSsLRQDZpV1nTQw5b
	Ji4eD+16UzQPqyl5kpuqL2cU4E+VDaGjDedq7p9NeZQVEVonXKpMhUwA1z66dlKoF/APQmH/u/U
	+MhFsxMa52yv9prnkL+CSAktLNtwGpbsDuEYggGi3siGxz5mHNPKVL9vBiiS4PkRLtPYDiYTRIu
	rELG8bnGIWNSNetZMarOJx2CSRbFW3yko+x4FeIR6IqlMZ8agHX2OA99dQYxWeN1bYedjiPEKju
	hlw5gwZAWYSBhWI4DuNQsYFCaXEYdNMNv6kyeowuZ1RQDYDtXFz06wsLecCeuqOJL0EvITEjYBC
	35YsrhDfo0FHStYP1yKr6j1srRtMTYxPEg2JjcDit3PO22VdsddUEcDt+NJZ1dPDzeN6tATA+TK
	y60dJX2r1Lh5XTlpxMIvqdfcjuquBBLLs9PUYkspkNmjwaB0RNxeKvvWL8wS0JVVi/03CXJrXqn
	fLTS5n/XPg8I8YLsoan/BWkZb0YUTjnvmw6DmiDa9Ywle5PwE9kseLSG8S9MQU0n34LJS9nkL56
	HATnscm90mF7T/L8bWHe1hf8hA7cXNVgG4ZYP0n531VT6PED9PygHIJgog==
X-Received: by 2002:a05:600c:6708:b0:4bd:940b:dfa0 with SMTP id 5b1f17b1804b1-4bdcf8e3473mr466533825e9.25.1798762929004;
        Thu, 31 Dec 2026 16:22:09 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm74800524f8f.21.2026.12.31.16.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:22:08 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:22:03 +0300
Subject: [PATCH] Bluetooth: L2CAP: Don't delete ECRED channels whose
 response is pending
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-bt-ecred-disconn-v1-1-5f19bff8f00c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWTsJUxqIXIW4kPYXxkUhHTQmh
 Ltbcfkt3tvJkBVGfbVTxltNl1Qgl4rCfE8TWGMxudq14hrhcWOEjMhRLSwpMa6+k7bx8CJUsjX
 joZ9zOdz+ttf4RNh+HzqOL4KHS410AAAA
X-Change-ID: 20261231-bt-ecred-disconn-e9471634e411
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762928; l=3135;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=Ex214oEbFWKEGjRXRyoBuDVqbrBS20fao4MQJlmEbO4=;
 b=yZV1QDDlaEyFhF2Pf5xIwWDUH+ZjkWPo895gjt3GzFSwNSx7bcl6n5k/KITECe2CzUb/98MxM
 jJgPSDCf0efBvBGz5u+sqedH0TKzez+cH1LLqGPMhZbDqP1GdBXOopX
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

The response to an L2CAP_CREDIT_BASED_CONNECTION_REQ is only sent once
all of its deferred channels have been accepted or refused, and
__l2cap_chan_close() takes care not to delete a channel of the request
before that. l2cap_disconnect_req() does not: it looks the channel up by
the destination CID alone and deletes it, even though the peer can't
know that CID yet. The CIDs are allocated in order, so the peer can
guess it.

If another channel of the request has already been accepted, nothing
sends the response afterwards. That channel then stays connected with
FLAG_DEFER_SETUP set and the ident of the request, with its timer
already stopped since commit 943c69260f00 ("Bluetooth: L2CAP: Fix
deferred LE channels being disconnected once accepted"), until its
owner closes it. Because the duplicate ident check in
l2cap_ecred_conn_req() only counts channels still in BT_CONNECT2, the
peer can then send a new request with the same ident and five more
channels. l2cap_ecred_rsp_defer() walks all six, includes the stale
channel in the response and reaches the WARN_ON_ONCE() that is meant to
be unreachable.

Reject the disconnection with an invalid CID command reject, as for a
channel that doesn't exist, while its response is still pending.

Fixes: 15f02b910562 ("Bluetooth: L2CAP: Add initial code for Enhanced Credit Based Mode")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
The peer needs an ECRED listener with BT_DEFER_SETUP and two or more
channels in one request, one of them already accepted by userspace.
The result is a stuck channel and a WARN; I found no memory corruption.

The duplicate ident check in l2cap_ecred_conn_req() could also count
accepted channels whose response is still pending, but with this change
such a channel can no longer be left behind, so I kept it minimal.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
x86_64. Not tested with real hardware.
---
 net/bluetooth/l2cap_core.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index c2e3327e6c..a247f1ffc0 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -5035,6 +5035,17 @@ static inline int l2cap_disconnect_req(struct l2cap_conn *conn,
 
 	lockdep_assert_held(&chan->conn->lock);
 
+	/* The peer can't know the CID of a channel whose Enhanced Credit
+	 * Based connection response hasn't been sent yet, and deleting it
+	 * here would leave the response for the rest of its request unsent.
+	 */
+	if (l2cap_chan_ecred_rsp_pending(chan)) {
+		l2cap_chan_unlock(chan);
+		l2cap_chan_put(chan);
+		cmd_reject_invalid_cid(conn, cmd->ident, dcid, scid);
+		return 0;
+	}
+
 	rsp.dcid = cpu_to_le16(chan->scid);
 	rsp.scid = cpu_to_le16(chan->dcid);
 	l2cap_send_cmd(conn, cmd->ident, L2CAP_DISCONN_RSP, sizeof(rsp), &rsp);

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-bt-ecred-disconn-e9471634e411

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

