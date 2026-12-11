Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995069;
	b=lbNBoWm/4vBG8Z1sbBaP5uwKyDu1pbbwZwEFbXyjTZEcU0BuhgwAzMM0Ft5pTg47eTZu
	 gLtNaVSoEesdzqjp6vMYcD+hOkreI53P+TYyFflqEvUTgcdaEv6AIe2dk3p05IY2qtDrF
	 GttZ5pKxaYANXGketxo/r8jR33mAsyVJ/M+EtzxFJ3bbBGDpoWkXmPEK1o7gGs6NlMWn6
	 wajnzNt5OGJaWKtuLjj3aUC67BAJbyk90xBTdCXkr2THJFIMN1bNBIsHluIRKd0FJ8pnN
	 wh2/0xaSLDo/j+oKVMkgrdHYWVKoYf82yE6XYN4HrZYD377xc2/Nc8VrBwO+VnyIzdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:Date:Message-ID;
	bh=m+PIF8vVhbXw3kd0rUqAnlKw15ScqSp8VP6IKOYVc6c=;
	b=dQ2KDqFdEU6HOy5G8HxQoIMgUirB35hWwOIoSd+sXtASXlUtyU4aaO3otysJlQmzddWJ
	 vqYBG9yZT9ZwUl+TD52qpcc0iUEo0PFjGarVUPeDQheckoiBd+rWv5AtnP1GFH/s1g9Ns
	 BuezSjPNNbguLbsUY9dVKCYpJtIei0YX3spJysl4tlTEqX9gWLjJq4vkgWoxusFJF2VCr
	 kJ1lSQODiZ1lK2tj+6r1EmSs/RqpDCGIp5Pwlk1Pt9hBIqeNSarh0doVTiPx+qhXRHOT6
	 TcZft3YET1mui5nwEl+Umjd9ZZJNlF7bckHeCyWmfwWoLhkoW1hV3tVNBzGQFtX+oyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mYm/Nere";
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5B5606A33F
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 13:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F5B5606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mYm/Nere
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso487133a91.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 05:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796995068; x=1797599868; darn=vger.kernel.org;
        h=message-id:date:mime-version:content-transfer-encoding:content-type
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m+PIF8vVhbXw3kd0rUqAnlKw15ScqSp8VP6IKOYVc6c=;
        b=mYm/NerenBMlW9EolRrKbzV/z+z6G+2ecYAK/r7E5awpQ6SZ7xDPGaMYqb3L2JIc1A
         0uoQUHzPh1W8CK9c4vcaEQ5/rSCij6UTilQiOyCpIgAjULaiv7WBB1SrzFTL/Me6nAOA
         qBQh0dkaQUu/3eU5fdBToo2j+ibX1EVgCMx71MMEb4ZNbgVHktFCgidejuW4UfpjulO7
         j6+lukawfswI5J1iebEJ9OxrVBuh3o3dlIHWeiNb2L7CI6JlR0WY1tKj9ZyHuguw2HSV
         WIAYyoVOU0CILckQGXTZ0FQokCehOL159CsYV8UCOFK5UcuVJlwgiAbeQNPJB00m80GF
         +D2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995068; x=1797599868;
        h=message-id:date:mime-version:content-transfer-encoding:content-type
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m+PIF8vVhbXw3kd0rUqAnlKw15ScqSp8VP6IKOYVc6c=;
        b=ySaob0k8N8SVEJwFHocx5NOUrlWQMOGtylUrf90d+S6I+uIdJQ5TJkjKOWhnxyZAA7
         G0sJlUFBPZ4Y4ik2t1CB4NKO/rShFIVeUulSl46m1Y5pxy/GPK00dAemYXJs3dJm1ueu
         faMvI/C18zTeW6Qkq7KpU20oc4VQyXtd+o7EZycgSCQNBid5GwII+62JDK6bd2Bu+dlT
         kIo9EAPtnQmY09Ngor84TysOBLH0PGJD31PvYJ2CFw/f9VqETajqH5Sf37A0coCzjoto
         XypwvspziGDyENKMYDkVAWwUnz3OoQ62fYskEKy1S1bJFkNWANxjGahaHYL9y00ziLVD
         jBTA==
X-Gm-Message-State: AB4q+uFE+1K8V5Co4l/uFahpnXpe6EB/dUqePULUvgaliCIE52z246Sh
	TlP0mheRteziAxFQG8mnSCpiPc0sj/xJWeIopOBSetFt812R/E4cjVs98nHxE9PFKoo=
X-Gm-Gg: AZFdTZe0ojAv6aUdb3PuOy7HgIWtvrAKcDTfvsHY/lZguD59iN5l9VpnRyMGbvWGbTH
	kg1L3itDxV4iqSYrxP0G6aFTH83zEoiAGAoOm3RtoXeWlaUHLTPVI/R0un+DX3ZlU7+tnEyKI8T
	6OCPEld0QwqdMjK79C/+z7ETqj0onYPui1TZuATRRvipmCg2I8XFCc8xxtSbaHGE+CMNhzViGtu
	WDeags3mgN1u5S/BCOb+kFT+HQnZU2Tl3juzX/oj5BEqOVIr3FpB/XU8OxwhvzdqjqpdkorngDs
	flDH0mJ2JJbPN8lFfdmAnBUSFRgmzaqkPRHvv0IuX0iS4/+oWrjdGDWyEByNl+c6ZMx30250L9r
	Jw/Jw7jGRY7O/UFuumhLD2RXUO5iYYC3zekmeUwfAN6iRRLEg8XVEtvlppr97A10cgyIVTFEZn6
	Z0Q0/M3ws/nJFvJLdimyeCEyAjsyNxyhzZa7fsR9qBNzLft+73w7/93YboX1qo35uJKN/QQhd55
	3/uGrjCzUI6tuzX8ZAk2Y8jgUJxNeUowvyDZtfGkB6/L/Kwhp11rzpfp3si/JtaKVstRzS6AwfI
	GGNSyH/JtE7k1lec3HB7vg9tVJkq782SKz38aZPyD12vv7A=
X-Received: by 2002:a17:90b:4d01:b0:3aa:f875:3385 with SMTP id 98e67ed59e1d1-3b8ba7fcbb1mr2302390a91.26.1796995067851;
        Fri, 11 Dec 2026 05:17:47 -0800 (PST)
Received: from [169.254.42.106] ([113.200.174.37])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2c2926asm1767708b3a.57.2026.12.11.05.17.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:17:47 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 syzbot+0adf2aef8ca78b84c4df@syzkaller.appspotmail.com,
 syzkaller-bugs@googlegroups.com
Subject: [PATCH v3] Bluetooth: RFCOMM: release session socket outside lock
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
Date: Fri, 11 Dec 2026 21:17:43 +0800
Message-ID: <179699506306.37408.698730296113658077@gmail.com>

rfcomm_session_del() can release an L2CAP socket while holding
rfcomm_mutex. Releasing the socket can drop the last HCI device
reference and enter hci_release_dev(), which waits for HCI work to
drain. Meanwhile, rfcomm_security_cfm() can wait for rfcomm_mutex,
completing a lock/workqueue dependency cycle.

rfcomm_accept_connection() has another release under the same mutex.
If rfcomm_session_add() fails, it releases the accepted L2CAP socket
while rfcomm_mutex is held. The failure can result from allocation
failure or try_module_get() failing while the module is going away.

Move both sock_release() calls outside rfcomm_mutex. In
rfcomm_session_del(), the session is removed from session_list and its
timer is canceled before unlocking; the lock is reacquired before
freeing the session or dropping its module reference.

The session-list walk remains safe while the lock is dropped:
krfcommd is the only context that deletes sessions, and concurrent
session creation inserts at the list head without invalidating the
saved next entry.

Annotate rfcomm_accept_connection's lock precondition for context
analysis.

Testing:
- Incremental GCC RFCOMM module build completed and produced rfcomm.ko;
  the output tree reported clock-skew warnings.
- scripts/checkpatch.pl --strict
- The accepted-socket failure path was not reproduced at runtime.
- Clang 23.1.7 with CONFIG_WARN_CONTEXT_ANALYSIS=y compiled the RFCOMM
  sources without context-analysis diagnostics.

Fixes: 759c185d0bbd ("Bluetooth: RFCOMM: serialize security confirmation handling")
Reported-by: syzbot+0adf2aef8ca78b84c4df@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0adf2aef8ca78b84c4df
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/linux-bluetooth/179680073266.8224.7607749741757073106@gmail.com/
Signed-off-by: Zheng Shuhao <viennaoffh@gmail.com>
---
v2:
- Add the Fixes tag for the lock-order dependency.
- Annotate the lock precondition and assert it for Clang context analysis.

v3:
- Release the accepted child socket outside rfcomm_mutex when
  rfcomm_session_add() fails.
- Annotate rfcomm_accept_connection()'s lock precondition.

 net/bluetooth/rfcomm/core.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/rfcomm/core.c b/net/bluetooth/rfcomm/core.c
index e6af6f5f5..bfe8b9cf4 100644
--- a/net/bluetooth/rfcomm/core.c
+++ b/net/bluetooth/rfcomm/core.c
@@ -66,7 +66,8 @@ static struct socket *rfcomm_session_connect(bdaddr_t *src, bdaddr_t *dst,
 					     u8 sec_level, int *err);
 static struct rfcomm_session *rfcomm_session_add(struct socket *sock, int state);
 static struct rfcomm_session *rfcomm_session_get(bdaddr_t *src, bdaddr_t *dst);
-static struct rfcomm_session *rfcomm_session_del(struct rfcomm_session *s);
+static struct rfcomm_session *rfcomm_session_del(struct rfcomm_session *s)
+	__must_hold(&rfcomm_mutex);
 
 /* ---- RFCOMM frame parsing macros ---- */
 #define __get_dlci(b)     ((b & 0xfc) >> 2)
@@ -779,7 +780,9 @@ static struct rfcomm_session *rfcomm_session_del(struct rfcomm_session *s)
 	list_del(&s->list);
 
 	rfcomm_session_clear_timer(s);
+	rfcomm_unlock();
 	sock_release(s->sock);
+	rfcomm_lock();
 	kfree(s);
 
 	if (state != BT_LISTEN)
@@ -818,6 +821,7 @@ static struct rfcomm_session *rfcomm_session_close(struct rfcomm_session *s,
 	}
 
 	rfcomm_session_clear_timer(s);
+	lockdep_assert_held(&rfcomm_mutex);
 	return rfcomm_session_del(s);
 }
 
@@ -2110,6 +2114,7 @@ static struct rfcomm_session *rfcomm_process_rx(struct rfcomm_session *s)
 }
 
 static void rfcomm_accept_connection(struct rfcomm_session *s)
+	__must_hold(&rfcomm_mutex)
 {
 	struct socket *sock = s->sock, *nsock;
 	int err;
@@ -2138,8 +2143,11 @@ static void rfcomm_accept_connection(struct rfcomm_session *s)
 				l2cap_pi(nsock->sk)->chan->imtu) - 5;
 
 		rfcomm_schedule();
-	} else
+	} else {
+		rfcomm_unlock();
 		sock_release(nsock);
+		rfcomm_lock();
+	}
 }
 
 static struct rfcomm_session *rfcomm_check_connection(struct rfcomm_session *s)
-- 
2.43.0

