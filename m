Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728451;
	b=JLaCsSwQd+7VpBo3an261CP/6tgbkpv/44zVgXZN8Nx9ulNpod0QGQAVojJyO7Mg90wn
	 gKe/c1LQ4E+OA66Aj5vUunxOEJd9vpUSsb8RtPAzbBkAyYAvfOLcuXg5BfPNMC01bUq07
	 lQwuaocO5Sl0PB21foJNa5WhKCExrw+izNPIMGBHsujFnBDlEzUrOu3zwOURADhV1iP1m
	 heEZ99DMzMZ78NWwbo4qVrxIRRt9D9TvM1ECnPS+afjxaW3Bk+ruPhBregVbU10+ZVTMK
	 kUSXmNdBajBpfg33zp1W9WzDm/cdcfTM2Pl9NDwUMtl70VoZk9suqCUfifaCyRbZNRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-ID;
	bh=D1/ITEcjAph2YfBK/0ljh157iIn2KPcFZf+5sRPHXP4=;
	b=wMPx2Fyqpn0JEIL38ehbe4F53aCIGOYX9+5TKW6w2eUTVlZZ8ShF4M2K8DiwrOm97/k9
	 3cpAxts9Eo33ti+cmHS9KsNf6sRKa7x73ak+3yF62IE42ClUvQq0lMLj4vzso2Pk2Ww68
	 o5hKkF/ib+LK+frwIx2s8K6q/LR8A+ryEapJAx+bwCbap6kM88Pk9Jpf8APKH+f5c4VOC
	 PKvRkg5ZjtfjdfiJPGLo6woaKAUtk538k68fXFeL9nqKYTu77FQcU3dMjh03PHdNRQzuF
	 K+Q9JYJuZSqAIdcmQVXgUrW0yg9ce3pGEUGMLHdbwOeahMHoiwaWG/bn5zPGicLyUqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sc6RkBCn;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A933A606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 11:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A933A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sc6RkBCn
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b402824d07so2877471a91.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 03:14:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728450; x=1797333250; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D1/ITEcjAph2YfBK/0ljh157iIn2KPcFZf+5sRPHXP4=;
        b=sc6RkBCnd6IUFrWdIRGZ+hzFf1XnQVJ2m8tenm6XRoBacV+0PVsQgHsLNLbuJA97IK
         snVrBe18FXab5UHj10mLfqJ/GTWBcvAHsWy6Iz5R8AXVxGPY89KF5B2Xk8aXiRWNL77J
         eWhL3x71YYDdf2UR+5oHOVoa6gAOcW4JDXik4dg0kCIVNeFO5eH6Mh+GQck+gAEdyUfd
         hcBBrPRx1FveOUNjJSs4r6dEIIvA7JppDLSDwIhzYINzmtUvz9C81Stbq5sYxa9Cu6co
         jBVmIyHtWQUV/UOR0W8c5ZeaeX1FpeAa5W8qg6LsJwY/Jw+guKURNZ00xkxMGV/gDG6H
         b9Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728450; x=1797333250;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D1/ITEcjAph2YfBK/0ljh157iIn2KPcFZf+5sRPHXP4=;
        b=kqxH1+7eIuVYBZlBpwgMnn4deGJxq6t/qo/ISE+1WKP5oPvPHph86H0QTFeRT0xlc4
         hUtaPnbBL9NWgdtuqXOslW6VJ1H1aLRu9CM6LWHlC7JfUWfZmP0Mz2iqtuhJgFO0yR+t
         C//A8WEryaM3Jb+fgybYvXz4bmbVAgeRVGoQkHYUNvC7JXTRqhUjqVRi8MkJyVwXLMWd
         qY8MGWLaNw+Y6RncEpV+TFlTjQ97TP57bIyiISRPOVTlntoDDUPG+PuNOSFdKOQho6ZS
         bFxka+48ooTF9iN+0mHXrMU3vW9jeTms8j+QOsJkm0q7ifldi7cNUMgd7CR/SSPoHel2
         QuYA==
X-Gm-Message-State: AB4q+uG4hJr2+yJ/NKzatblg3o1aKHr8lu9+qefty5jRXXxwtb+2RKoR
	ibTdFmxsKpKV4hGY4Pu01ehXLC2zTA5q0U0F3zRwmgGDVVZyowqpGyvCYlHr26zscrI=
X-Gm-Gg: AZFdTZdkhW7FNj9clqifbe21+KZ+IOnxWGx5XFh7sQIEk6shuXIB7w57o6KfGCvqf/7
	omhDwqzT2KQtdpmnSDXpX1y4qWJh+8306xvQmayYIR9tLE3swug9oRUvu+TWcCTXtRlLgYa3Ukb
	EIHBuawiSkZ8RUwl+ZGmfIjrU5A/6ctpu8URTQHO2oGf6HhRSkL5N0H4ou4diWu1Lob10K+0nVc
	Koi1wkzU3F78MHCr6OAijA3z4rW4jGNMnxHsa8fI6KHSdAEAFlYfDVy8XHNOt8cspTDBxFS1B/A
	OZtAFiLYlO8oegJktJXjqZWzwDZDF2odkGi6Dorw8BW+5j6aLt/gxMMJ8fpSIAdYl+HD/Op1E3N
	S1eUFsj6bkUdk+C+ExfgYYiUIclQLyhamRSQ78tnY+gSrnVTMmWG48a0ZGFMx9xVVazKnTEIVB2
	J5FkkNRQKAnODYZ3Jt5itdIRx+BFewrjR8nTcKHDjguCoNhcX1c7Qw8Tr0VDz3VlsRXu6p+4nlf
	Z09pLeqL1ArXy7x+fZHNS0/nxonTZTtOka/o162fLCcVBgIUde5Jfoxvp/A1SKSWZH+lSgnFddf
	vKbA5Jjb9dikziPucQ5MUwu+ICv16Vv/vd+MYEdIuPQ33A2PY/JysXKQBj7z15XM7bXK
X-Received: by 2002:a17:90a:fc46:b0:3b5:4ce7:33de with SMTP id 98e67ed59e1d1-3b5e06a6562mr11407917a91.64.1796728449994;
        Tue, 08 Dec 2026 03:14:09 -0800 (PST)
Received: from [169.254.42.106] ([113.200.174.37])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd54d15sm3844838a91.16.2026.12.08.03.14.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:14:09 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 syzbot+0adf2aef8ca78b84c4df@syzkaller.appspotmail.com,
 syzkaller-bugs@googlegroups.com
Subject: [PATCH] Bluetooth: RFCOMM: release session socket outside lock
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Tue, 08 Dec 2026 19:14:01 +0800
Message-ID: <179672844189.23200.4751312134696814796@gmail.com>

Hi,

rfcomm_session_del() runs with rfcomm_mutex held. Releasing the session's
L2CAP socket can drop the last HCI device reference and enter
hci_release_dev(), which waits for HCI work to drain. An HCI callback can
be waiting for rfcomm_mutex, creating a lock/workqueue dependency cycle.

Remove the session from session_list and synchronously cancel its timer
while holding rfcomm_mutex, then drop the mutex around sock_release().
Reacquire the mutex before freeing the session and dropping its module
reference. Published-session deletion is serialized by krfcommd, so no
other path can free the unlinked session during this interval.

Testing:

I could not find an upstream RFCOMM-specific selftest or KUnit suite in
the tree. Testing was therefore limited to the focused user-space H4/HCI
UART reproducer and a supplemental local Sashiko 0.9.4 review.

On the local x86_64 QEMU setup, the target lockdep warning was reproduced
in 4/8 unpatched baseline runs. With the final patch and auth_ms=180, no
target lockdep warning was seen in 20 runs, including 18 additional runs.

The supplemental local Sashiko 0.9.4 review reported no code-level
finding; one best-effort post-verification substage did not complete.

Because the reproducer source is lengthy, I will send it in a separate
follow-up message to the maintainers and linux-bluetooth list.

Signed-off-by: Zheng Shuhao <viennaoffh@gmail.com>
Reported-by: syzbot+0adf2aef8ca78b84c4df@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0adf2aef8ca78b84c4df

---
 net/bluetooth/rfcomm/core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/bluetooth/rfcomm/core.c b/net/bluetooth/rfcomm/core.c
index e6af6f5f5..9a297dbcb 100644
--- a/net/bluetooth/rfcomm/core.c
+++ b/net/bluetooth/rfcomm/core.c
@@ -779,7 +779,9 @@ static struct rfcomm_session *rfcomm_session_del(struct rfcomm_session *s)
 	list_del(&s->list);
 
 	rfcomm_session_clear_timer(s);
+	rfcomm_unlock();
 	sock_release(s->sock);
+	rfcomm_lock();
 	kfree(s);
 
 	if (state != BT_LISTEN)
 		module_put(THIS_MODULE);

