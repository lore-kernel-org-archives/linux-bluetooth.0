Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710079;
	b=KyWyLUI65F9oV5Kvo01YpKEAAnZAPz07O3UFlTpCzagmASvCsCOqsfIQ+XXF7tggY1BG
	 BYxmZowRh2Fwq66Nsz1LiYYP84p8f7URNlYUQUiMxp+0E/VlvFU71Ss60ftXP9Inuo2qN
	 tmBL+sFPfc9ns2FaLKgPsUHP+zAnB5G87XJymlbhvtlGvnbI2NwlXC2emcwFBkpbwpHs1
	 Ze1iyivRt/gxIwmHQ4ytV65Pc7ZqXBpZtvXBx5B/rxVofcL9AZMZnLjM5L8FW7umU7Ovp
	 3Rr96mQyphZo0dW7G9ZtppbSGwwDFnh+JPBalaxaOtNuZPYF8Sa5k+t41GC1/m1nfUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=KBStx2ym+Sv0M+Qohyik9UCe60Y5z08ABHoGB4fUZ58=;
	b=SV7ac0T6qEwLVqxDkm1Yq1mCJQFsduBzLmpohds63wFJzI5DW7Gp8qwq3xYO6xUIJrBp
	 x6hdWLeekFcWgtc1t9jascA556473/A8xsDYIOcas4b1ISXuXQWHOuChLjYc9TSMHuOQV
	 B8BblMh2AiaPW64suRI9knYW+gGZS/6k4s1ESFxEnmVQEs7S6cgbVR7f/bjF7bLGAYpa/
	 WdQ6EBrwYQ5TRmD042iEGZRmBx701g48tQ8NNsj022goB5T73LPqOkGKy5VjK9Pb6gEN1
	 NptLDuy12nlutR6n6lrglN1p790JcJAX1TaRwjJfYPvSqT7Hqo9W0vm7yuw1HlDO15A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Jpx0ej7+;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8179F606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 09:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8179F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Jpx0ej7+
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso48749695e9.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 01:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798710078; x=1799314878; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KBStx2ym+Sv0M+Qohyik9UCe60Y5z08ABHoGB4fUZ58=;
        b=Jpx0ej7+tdj8mLWWCG+nUnpTI0mE1PTlzYKJZG204WePxK5+vbXiT05ZP3greSsD2y
         JXrDx8OuftAkq+FcCdA4qlqTDu7ohWKQLhzfgKHXmHn7qbDd9QH9X5S6hpvGWR18D4nO
         cGsrwaKsd++4mtfY/6ZtLr+4G2fW190TcX2mltG/qm0r1nHsBE6PfjFZCzTO8Epi2u88
         TF2NspWlqrxqq6c8YxNMSja98NZwW6lN28CIBDdJVvfdWYQMgkLpVVGyKmpLQ3TFY1op
         OUTA5wRUqvDYEy16xHgBLX1sTSvfi/VoZ0zMKJDrlhzNaNqO1j676Mr/u6l6AIRiP6pa
         L9nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710078; x=1799314878;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KBStx2ym+Sv0M+Qohyik9UCe60Y5z08ABHoGB4fUZ58=;
        b=20gD9h2CUHzQp+M3ZpQMnm1V7r2doG5a+L/giVi1NIF7CEC2JBwDPMBXv7gfeMAUk0
         CEJCTcDVJnZ17w5yh29AuiEdu8wCUnPUyr8jWjDq7IYAO6uB5Cd2MXJOMx9nHN5Xz0EY
         VpskdOizaQdTLBuX1mWezstRbCluSfqXjdEnUHSfq4GNytHp3Xbnn3lfhy5aneus72Uq
         o6h2qx993jKMc1ZYT6WIw+1PVDHJ4kz/zzEE471H0H8wqy2cqs2fpzuVr8RT0mv+EuE6
         K0bq/O7Db949tmp1ARHM+K7sIJjIyieti3+1dAckS3yWCKhhD7MDf9KHjCatFLws3dCf
         bZ1w==
X-Forwarded-Encrypted: i=1; AL+hErGQTMSIKzawKOXNz863AOLSobviILcyGfXoiFZUamQ+XYf/4DtHAmXoyxpBlxOziHzyBJorQiOULXYySwG0oDs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFd771l555mMaOS4n5eZvYARoXPfiptZgxn8DyjNU8RpQfoURS7
	RbP9Y+hJLzSkf3ngkGb7uWEAFISuvR96avacYwJHAOiL4LhBymJBPhJ5ShdxKwkQMfY=
X-Gm-Gg: AZFdTZdz8mnDTExs6HCDTCo3DVXU2anEub0VdCdSgSFl7Dtk/G0/OYxtoN/ygp0MoLS
	kjJj8JQcI15T7kCqtO9EI1QugJbzh6by5RQuKuzmexi+XVmN6eWjU6+nMn1oJxI9em8lxBB9enH
	FXz+UGLliC5UWT9KFtabYqljHLrnij/XvkR/vQ32xWA8L2FkmhSVY/OxEAUeiVBLvii9dgu1H4B
	NdkG1uehccdx0Rgid3kaLX6xySJqkZdjzoV/y3JtoWAszUyOUu0Adv9GKSjn2zTwpTWshfXLC1w
	myF2YvzKOjmTfNrCCvLo9PBSGt9tEI3UGJ8vlxByumx8GxKqB3x42Z1lr9z7OMCrmS+HtfKtsVx
	wbidqB5tUU3o1hEGyKKmVo0vorIDZSgoA0XKP1TQA2X57MaNHrAAsFAyfcfbitZnqFmOC6SKINB
	WziZfG2vA5PQe0EjtW4xIw5Fh3J75I/Mw5YznaEH1QS2LHcse1ZwvL2RjGCe0mcNL9Z0ZJUQha/
	YJYOXcEUu0CwDdykHxS3rN/dVqhxgNikEiC1y47Fb3yBHBfWlAhecmrh8h7TiVQn5vA0KXBTlBU
	VWcyI4VqTbAM25N0JAfFlq/vxR4uSpPyTnhUjLpz
X-Received: by 2002:a05:600c:c16e:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bdcf8e49f4mr445441935e9.31.1798710077800;
        Thu, 31 Dec 2026 01:41:17 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm74363270f8f.23.2026.12.31.01.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:41:17 -0800 (PST)
Date: Thu, 31 Dec 2026 12:41:14 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Cc: Marcel Holtmann <marcel@holtmann.org>, linux-bluetooth@vger.kernel.org
Subject: [PATCH] Bluetooth: L2CAP: Fix socket refcount leak in
 l2cap_sock_shutdown()
Message-ID: <azYjOs5WggLXukit@stanley.mountain>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The sock_hold() is done before the l2cap_chan_hold_unless_zero() call.
If there is no chan then the goto skips the sock_put().  Add a new
label so the error path drops the reference.

Fixes: ab4eedb790ca ("Bluetooth: L2CAP: Fix corrupted list in hci_chan_del")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Smatch stuff.  Untested.

 net/bluetooth/l2cap_sock.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/bluetooth/l2cap_sock.c b/net/bluetooth/l2cap_sock.c
index aaa48fe689f..a262aaca010 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1547,7 +1547,7 @@ static int l2cap_sock_shutdown(struct socket *sock, int how)
 	/* prevent chan structure from being freed whilst unlocked */
 	chan = l2cap_chan_hold_unless_zero(l2cap_pi(sk)->chan);
 	if (!chan)
-		goto shutdown_already;
+		goto shutdown_put_sock;
 
 	BT_DBG("chan %p state %s", chan, state_to_string(chan->state));
 
@@ -1587,6 +1587,7 @@ static int l2cap_sock_shutdown(struct socket *sock, int how)
 
 shutdown_matched:
 	l2cap_chan_put(chan);
+shutdown_put_sock:
 	sock_put(sk);
 
 shutdown_already:
-- 
2.55.0

