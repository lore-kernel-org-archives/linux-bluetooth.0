Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047511;
	b=NnIfzXT5LrRufJc3ISQsXmCeMfnNHJGPMDfaMz24qeZVYcrK7CfIREM6kQkmrTjKlTw3
	 +651ohEbG/bGr7Y0YfrWkrIP2q74Wvgcsh4HoQSsvkAOOvH11IT9WuaHMmDljhool5jN6
	 fYh2k6f9tCYk94Q5QGDvG2NNC7PK+lSmxH2KMddbsatTmRgODvbIDwv8w4FRbzwvqij9z
	 /GVPsSfSy/SWAF8yYn98f8yv28FEtTmkTx4JQPDj7QmSc1wSYTOoAumhpvyGVPSwypU+h
	 x34BiLL67r4s66zjVkO7qeVoRD4tK3AYYEB5GqurNHS0/W0MzsbFW/G63GhSqnPJNpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:Date:Message-ID;
	bh=z3hs5XVQgNbq0tFxn8YAQ/RtiKEzjgG2uorZK6lcK0E=;
	b=LpClOJZPnMIrH5jAY+iwDxm9FUF/S9bsCoH8urJKabx0jM6JlogAQi78L6S+xyfr/00e
	 NeuWhuz4plFrm54JOqVd0DqyO878gnzPnYy/tw3js46CBA1/LUSd/oVsxr5mTCr7Zqe+n
	 nfcyFQHtCNimP1vABELUcS1uAXwhDerPC8E5TZw29j5Engm6QScKL905ZP9Hb7DHMvCIn
	 to0cV8ANHIZZy80PZ5bjUbq3hrmBGhfJOlGmorhGf7JOFL2Q5zaQ7GtTMN4KXK+9vgqU6
	 6i37Ms+Gy49Zr6GKt4+QefLDCUL+UoCbtehnBYQ+2vthNUmXhiweo6frmiaRBgdM5qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FlVAacRl;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B48D4606A31D
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 03:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B48D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FlVAacRl
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso653243a12.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 19:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047509; x=1797652309; darn=vger.kernel.org;
        h=message-id:date:mime-version:content-transfer-encoding:content-type
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z3hs5XVQgNbq0tFxn8YAQ/RtiKEzjgG2uorZK6lcK0E=;
        b=FlVAacRlb4dVPusgbRfgW+wtSbEe38GmPo/pt9M8hZtIKTKf1yF3ED4b1hFiPPC34D
         OZioskhWjbfjUHVFlB4GTwH5D24aPOAUE6mKqDvXFWwYSu2oWjI2+E4GztLcN1cDFmcN
         Y07lQVFYQHZfHRjXZNlsbj4yvT+hgSE80yx6VTMR8OizZw0lBHFETNEBLi//Vf0G/ZQp
         LryWlj2KjSudlrFuUX+iVxSXUuWdpAxk1hJzqPuZJk6DZ1moigud78JUK5bIReTC4NrH
         kvWS+ny2rmBuygS3XxuK1BKav4t31XVMoeHnOjzOKCcP74/0Dl443ba9WfQ6ixsGbVVg
         urbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047509; x=1797652309;
        h=message-id:date:mime-version:content-transfer-encoding:content-type
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z3hs5XVQgNbq0tFxn8YAQ/RtiKEzjgG2uorZK6lcK0E=;
        b=QG/Rd94OTmRpgTDeZtMrKvcNG5RlpbpmKT412FXP8Lc5TxcjL3XIJRRoWxcuy+ogdK
         zIlMI2mavDD6DbXphNXg8Xn/Ypc2EzWEXE+ED7zhZBcJssc+zauupOXYnSEVXZGiaJnp
         7HSEJu2B8spu2nhTCQFdWmugH1Z6wC8oe1cNTpXpisMNWkoajEz1/tYZAcDShr4xBd9/
         7jDpLAXyaDPKBp8eFEt6ns4UGiEWbOFuf2+91VcN0CTNfFgklaBqW3PbQX7T8kN2ay5K
         gQU59jMt5PKwml5Sxu7swxgn2x4LGU6FbYvb9+7Ti7IXhw7lrbabUCxEBxA0GNDyPlA9
         3pYA==
X-Gm-Message-State: APuU4Z+A6+RwhvVWpvzeG/yonWbO4VwKe7SH5EtCt+bBWdFYV81MUpTe
	w/ea+MI2nCRXnUy//8NS7DlFNLqpG03O4Cs6PGLFcHIs84DKFA6vNtJk5uTzXbou
X-Gm-Gg: AZFdTZfVaIogSUGVptKLXjeDtQ3ZHToP7J+D6PO68TiEYwlmsaHem9EymPjgvnUVbql
	Si8A0dsSAbH5m+qHlLtSCAs9sHRsDP6TPce9CiKai00ea7WLn8at80JfVc6EHReCaTISvKeC7Ct
	EH5GX66U5GiCpE+wKJhmie5g9bVPFYZsfcfN1alC/kZmpLnoEhA3/z/ssPuDorWydiP3vQpDqlu
	FlU+VRzfLxbdHUMNqce5UiPOLCYDx0RBObsI0VG7yQf90JlgVvI++6hV+Ahsdh6hR94wCWBcL/M
	AjKIW1SL3Ax+cbVnXZ916dZZI8EWmeaUZQWGg7mKEHv5FX4lB6ndcbh8RE87ErTmu+6spwhiJJ1
	h+e0MvseQY6e5TGucIkID2keZSMCXnW8Dqk2fxun8hXTPqHuCJ2Dy/51FdFBLIDmrLNsbZKPXY4
	ePR0NsKoSFKfXhAoB65tzI1IShZomJ2E6VPVaL1dvJk3/Qo1rk5fkPp0tSBFtTlOgBdiFcsG9zm
	WbV4wKOn7wNCHpe6/5D1ME2JBmDYilmt6u874nXVbfX5yYIuteuYYBE2hfanOzNRKmtl2Cq4I87
	GMFhHKvGpqim13PE+6f2oS3Xiq5LmJ9a599LcqlrHaFkHroXMvOl3p6sipwoMGk1wQ86CQ==
X-Received: by 2002:a05:6a21:ed0d:b0:3fb:2086:9051 with SMTP id adf61e73a8af0-422bdd1c79fmr481912637.41.1797047509398;
        Fri, 11 Dec 2026 19:51:49 -0800 (PST)
Received: from [169.254.42.106] ([113.200.174.37])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cc1989sm2776445a12.29.2026.12.11.19.51.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:51:49 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Subject: [PATCH] Bluetooth: RFCOMM: close listeners before module unload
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
Date: Sat, 12 Dec 2026 11:51:39 +0800
Message-ID: <179704749969.42176.17930503236124269804@gmail.com>

The RFCOMM worker's exit path removes listener sessions with
rfcomm_session_del(). This bypasses rfcomm_session_close(), leaving
DLCs attached to a listener and their disconnect timers armed. After
the RFCOMM module is unloaded, a timer can call rfcomm_dlc_timeout()
from unloaded module text.

Close listener sessions through rfcomm_session_close() during exit so
their DLCs are closed and their timers are drained. Keep the listener
in BT_LISTEN state while closing it, since listener sessions do not
hold the module reference dropped for other sessions. Use
timer_delete_sync() before dropping the DLC timer reference so a
running callback has finished.

Testing:
- Incremental GCC build produced rfcomm.ko; the output tree emitted
  clock-skew warnings.
- P2 unload reproducer with the patched in-tree module: 12/12 runs
  completed the full unload-and-wait sequence with no guest-visible
  fault. Each run unloaded RFCOMM after 1000 ms and waited 25 seconds
  for any pending DLC timer callback.
- tools/test-runner -l -k <bzImage> -- tools/rfcomm-tester: 13 passed,
  0 failed, 0 not run with CONFIG_BT_RFCOMM=y; this does not exercise
  module unload.
- git diff --check
- scripts/checkpatch.pl --strict

Signed-off-by: Zheng Shuhao <viennaoffh@gmail.com>
---
 net/bluetooth/rfcomm/core.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/net/bluetooth/rfcomm/core.c b/net/bluetooth/rfcomm/core.c
index e6af6f5f5..e690bc0c1 100644
--- a/net/bluetooth/rfcomm/core.c
+++ b/net/bluetooth/rfcomm/core.c
@@ -277,7 +277,7 @@ static void rfcomm_dlc_clear_timer(struct rfcomm_dlc *d)
 {
 	BT_DBG("dlc %p state %ld", d, d->state);
 
-	if (timer_delete(&d->timer))
+	if (timer_delete_sync(&d->timer))
 		rfcomm_dlc_put(d);
 }
 
@@ -807,7 +807,8 @@ static struct rfcomm_session *rfcomm_session_close(struct rfcomm_session *s,
 {
 	struct rfcomm_dlc *d, *n;
 
-	s->state = BT_CLOSED;
+	if (s->state != BT_LISTEN)
+		s->state = BT_CLOSED;
 
 	BT_DBG("session %p state %ld err %d", s, s->state, err);
 
@@ -2262,7 +2263,7 @@ static void rfcomm_kill_listener(void)
 
 	rfcomm_lock();
 	list_for_each_entry_safe(s, n, &session_list, list)
-		rfcomm_session_del(s);
+		rfcomm_session_close(s, ECONNRESET);
 	rfcomm_unlock();
 }
 
-- 
2.43.0

