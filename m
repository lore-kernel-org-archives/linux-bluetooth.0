Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164874;
	b=TFswnW4YGYJCZWbd6Peb5ew1+s980Q+SDybq4wbMyIu4asz4ODGYEpdykJNzTqNzhoR9
	 XTesPClIFRDoYw4ShORQxfUx/gl25F45UVO4hcPOcTyPD+cfX43WDLSA5xuB4p3qZqzG1
	 b/iKidI1uXOL+KqMjIrR0sEMSswu9mBTydAZx5Mk9xgVN49DHYmemo7V3Q2J25gstRfdQ
	 UHHjg37rcK4GoliCOq51neOyXldlx/QqAEkNviQHtebUMv9DSbB3BZJu30tHReuuUv0A3
	 +8eJvicqTFRvLdhbchakDS35QvNz0Ljf5jvXK6QxCQiZlNlF33XjGCc+3qI9ohhZvGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:Date:Message-ID;
	bh=PMyQOs5sUFQ5yDh5g2WL0YE6vpe79uJmylz1ltDptOk=;
	b=1wi0poJupCHpjrQo3wicTgFUiAQ3D/PnbGIHZNEZEgEXzjvRPJHHIpyz7YqsSyYEVZO5
	 rrG4+hqBXExYnUtl3q7DSY0DxidJaDdj3QHJG14aFBhNkAoNj9wMpXMhxpstkEglFozNk
	 kVSphD6Tf4KAYgomf3reAGq223HyfPfoCnpIknajBCgVR+L0KnLh76iy/XzocqnkoNuA9
	 b/FvYMoxw0lbv+x0/xwhltTBfYzYJ/nCvvqkcxhP/QiJmzv23sGIsoJ4E55E9mt0YlmNa
	 sNDLtPdJJaakrBUgD2qb6LebpEpQmNtjkh+4rSuMeB4MQ31FmE3PFKaZO88vyNn4uwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Q4L8y6Q/";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C602606A31D
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 12:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C602606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q4L8y6Q/
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so1465948a91.2
        for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 04:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797164874; x=1797769674; darn=vger.kernel.org;
        h=message-id:date:mime-version:content-transfer-encoding:content-type
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PMyQOs5sUFQ5yDh5g2WL0YE6vpe79uJmylz1ltDptOk=;
        b=Q4L8y6Q/rROAENOPyCfKDB8a7sYV+pwTFrjkyIFCJnxJq0IEwxppptw5SQXEmPPGKQ
         2jYAwDQ2YzgzOHzXym+tJhLRd7477urk4J0iDXZVcV88SWgfsruarfcCvvxGyQEjykF9
         w5k5AHe0IB9cxozVxFMFOqmeoCKSBT+9ESQx9DQFqQrbR+CxO8njcdD90EBcyI+S8bIP
         cXd4aB6sQyYjwD6eKfuRtIx3YGxHBFVbEzT0MJIDZF/0+OSvZBUYaty/mAacCTBOvUQv
         laIPwQOSNJ99fWLgCqc+87jhod9gHmDj84tZEak7/tZmjBkSWgRjWt7RWk+2qglLzxsi
         2dPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797164874; x=1797769674;
        h=message-id:date:mime-version:content-transfer-encoding:content-type
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PMyQOs5sUFQ5yDh5g2WL0YE6vpe79uJmylz1ltDptOk=;
        b=vZ2fofGEMSFNsaLF7HyMj/DzvEVye9pO7WZsK+OHx05jDo84oBb/0ta1fh1eCOvOV/
         TgtXh684AjMT3iBegB9yKUhN7m7VZCtvnVfIjBjoSyJeh1FUdO57+FazIQRH09jRzioT
         yEqiHFHk1vYcyAvg9HFh+x8e59cK6iz9HWNXUIgTwXwKbL/AgrReTOk4ErmEqVJE9X7G
         J4MzUuoJzv9F1gqYRZQ/K0tpf6liJj3azUo/MwfiJZeOdEEz+fv32Ykm7mMMjTRpl5rI
         6dZVMYwQanXYjqIUXPGp8LNRJEU8/sb0JOYtRIaouq3jWaEz4U0uoL/9PXugu+ww0xRd
         juzg==
X-Gm-Message-State: AB4q+uGbrE5QpKjnHO4G1cc5rNHyT8PAtp0Jfp5/9aDG1DyYKHnnqac+
	ycbQUtaFBJFrkKLbzMPYZPHaCjwR/mM4vJJRnUQgY407ft+vUSusuDXDTKiaTZVK
X-Gm-Gg: AZFdTZcU5KrnR25DutebLv7zGnSYCscT10HEwXhJVFQ4W0zlSUM1JQyxEO+hYswW4N8
	QR6PNUbcwnfdwtRRce2HSpB8mG/ERsT8wzexvEZQ1sdPTHrH99kTk9834fguknB68qeN/KWsRkz
	VA1xYQP+JPQrqmOUc4USCEAuvFxmXc5QL/qX1FRLq3FfepAoRL5OI5LYQJfmTC9ngqI1byAe8hA
	FnnBTGLebKUsS7kRLOc901LrqeGFiPkolZiYBDX/z2sqH+kmrxIZp9f6ajXHrdtrJ57VzB79ReI
	+BjzeHX+T951Rwx9A6GOG+BtXC11wCaANChKOxKlHEzpKFTajVEJ9HVpJGV5pF3MnrM6hZYa/e3
	9XCX55hGcOqqzx6iIL7hHgSGF3lXtZoccY7mM+TjTjiCRrDtY353KfxAGG+R8KqTGsgdlMQQZKY
	yA5AT3Bll08Nms5rhVGAVv8WIpmGUfk5BhdpnzBNrgzJ6yzpdBRW+gm7NWqfO4xMz68gEjgDxkQ
	VLxahaYFS6dskkeOqYKcQkt+qGUku0fzYIX+EX0sA2vo0KdWNjbzIxTZxc9rVPaMT/8BOviiPlK
	Gfb9bUD+iZLIDcFsKaZS9rpjiHRGpCsuFwDOMSjH83YGWx4DJxwFwdOaEFe+5G0smceK
X-Received: by 2002:a17:90a:ec8f:b0:3ad:ce34:f63c with SMTP id 98e67ed59e1d1-3b8ea002fb7mr2146029a91.30.1797164873858;
        Sun, 13 Dec 2026 04:27:53 -0800 (PST)
Received: from [169.254.42.106] ([113.200.174.37])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0024c1sm11754580a91.3.2026.12.13.04.27.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:27:53 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Subject: [PATCH v2] Bluetooth: RFCOMM: do not match listener sessions
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 20:27:45 +0800
Message-ID: <179716486536.51964.6363875139685110250@gmail.com>

rfcomm_session_get() matches sessions by address without checking the
session state. The wildcard listener uses BDADDR_ANY and has a zero
destination address, so a connect to the all-zero Bluetooth address can
attach an outgoing DLC to the listener.

The RFCOMM worker handles BT_LISTEN sessions only for accepting
connections and never processes their DLCs. A DLC closed on the listener
can therefore retain its disconnect timer until the listener is removed,
allowing the timer callback to run after the RFCOMM module has been
unloaded.

Skip BT_LISTEN sessions when looking up a reusable RFCOMM session.
Incoming connections still use the child session created from the
listener, while outgoing DLCs can no longer be attached to the listener.

Testing:
- scripts/checkpatch.pl --strict
- git mailinfo
- git apply --check

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")

Cc: stable@vger.kernel.org
Signed-off-by: Zheng Shuhao <viennaoffh@gmail.com>
---

Notes (rfcomm-p2-v2):
    v2:
    - Skip BT_LISTEN sessions in rfcomm_session_get() to fix the root cause.
    - Drop the v1 listener teardown and timer workarounds.

 net/bluetooth/rfcomm/core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/bluetooth/rfcomm/core.c b/net/bluetooth/rfcomm/core.c
index e6af6f5..350c944 100644
--- a/net/bluetooth/rfcomm/core.c
+++ b/net/bluetooth/rfcomm/core.c
@@ -793,6 +793,9 @@ static struct rfcomm_session *rfcomm_session_get(bdaddr_t *src, bdaddr_t *dst)
 	struct rfcomm_session *s, *n;
 	struct l2cap_chan *chan;
 	list_for_each_entry_safe(s, n, &session_list, list) {
+		if (s->state == BT_LISTEN)
+			continue;
+
 		chan = l2cap_pi(s->sock->sk)->chan;
 
 		if ((!bacmp(src, BDADDR_ANY) || !bacmp(&chan->src, src)) &&
-- 
2.54.0.windows.1

