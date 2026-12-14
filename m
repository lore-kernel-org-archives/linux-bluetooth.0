Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248066;
	b=wP4/1mjs4oDZSaY2JgDGkhkwYxJGkq6cJnncT7GtZsZ2NtM+4NfUgj2m0qW4mldwMKl9
	 dikFRg+AD7cALc4GIfO/eRLLsv+YnektoHXs1tbQ/+Tm5YartV6im2eatEaF9a9nCqbdl
	 q1XvOovRZ5zlonRb7+No2CWnhlT6EBs7+LpvRVamq/mWe1DLzKZg6MHZBjBHRSe1gDfao
	 Agyu3QWfcI02C9akLo0BSMG9N9xMI2TKxHbkpIkaKsOsoES2eC4pNw6+rzk/R6oDOKD01
	 JdmGSylObDPNUoQvRWyNd1BVamlE5ihKVlhJVzJhP+ZojyuoPHXq0+fOsIR9a30qT0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:To:
	 Cc:Message-ID;
	bh=2xD7XENIJRtFOqLeBgTEjyHt6tRU5iOTyfz/y3/vMmw=;
	b=WiV/lLZgmRtQ72u1sXCMYV5v2bDMg1q7JV6W8PII3n09Jrs+d/tvaZUKFgcQmz8AUB/k
	 JKpw5U4KoGOP5QFUaPh8q6pQEMy7u+RKx4KDjD11Nl5An5jJVsf7PfJXe0qkMmzmsEyRt
	 rC0gUi0LpHcWzdFaGxBkI56XLg0uXzWYc3MRpFRBbuodrOSFJJNrLA8gL0IG/QKXTnhmh
	 OpCs+xB/M7I2Ngl3bZ0m4BdhpZxpB5I0kx5uoJg/pRQ9vG5fy6hDa+FKSu1OkVOI54TK3
	 98W9A7Buk6MsI66hkrF1Es6C2hocLB4nUrYAZRWi68tkVY2ZBkoN6bHYBet2VbHXgow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iadl2IlE;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE13606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CE13606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iadl2IlE
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e8f515955eso1696000b3a.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 03:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797248065; x=1797852865; darn=vger.kernel.org;
        h=message-id:cc:to:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2xD7XENIJRtFOqLeBgTEjyHt6tRU5iOTyfz/y3/vMmw=;
        b=Iadl2IlE9Zjhu71GpUmvg5960amaEDCoGlw/X7yg//O8X4hCHF83Lvi040A0hIZnvz
         GrWsMwRg4XeSX+jVQqTWLKY1EFjtT6VCVWxK1/2SQDmVj94wxeLFRAr8JOL8iaFsG4Ry
         miftSEyOswhmdnryHKnWlPx+xc0Qp5vBqiWBZu1uktasIXaEWTj0x4YXZMxpf1q+pK2U
         dTkKpw7Bqa8yyvj5oWDsF26oC51YvIyQYuO3vBGW20IgNdwnRWRJsQ1Ro1UbwdJLnYxS
         69+njAmk4fH7trBXdExviwtHzNBK0sAH0clEL8MeRkQgvHwsh5ulB2hGrYmF0zFpaNb+
         zaKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248065; x=1797852865;
        h=message-id:cc:to:subject:date:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2xD7XENIJRtFOqLeBgTEjyHt6tRU5iOTyfz/y3/vMmw=;
        b=EIK9M+d/6RBXkbgm89acDZEdAbUfcOdRczd1EvxPAGFm/st3I/3nKaztubLRcJbMYx
         JqlLJB1JPgI6Fwnl1mhr0Zi7pGJO6bVqB4VWqfha47D/7JkEyQofnIpOzODme14ru2Ni
         XVPpRgxhBmyHANdZsjOv8V7vBPFcrDXYulVmqrmOb62udYJbDzq6u0Clyee3AkdhNAcl
         i+J93M0PGfqk8e2Fo+zhmyRB/7luSCIbx1hrR8ZLZqetLOUJa5/ibu0eOvDofIxrJ80N
         h3Asnk967fLvZHVVRrKTUkL5Cugk53Vf+lZIo06+4jwLo9ER6TRAyO1Xo6yDrxn1cXfi
         qGOw==
X-Gm-Message-State: AB4q+uH/C6O64sQaf5BIjGmLLMX8/3wVIil8QVyd5ESePks/FpsEK9aX
	kATR0+R2KlAp1+9Wf4+YJ6D3FW2ZndtIU3LrSsg2AO3fXHgegYPo7f1r836mCtCJ0aU=
X-Gm-Gg: AZFdTZcoZfleBOnJL8SAOsXzitPePxhE51Jlp1qjJrZLhE8OElCXWj9UdbWgqyN+iUm
	arOlhAzPxIw3b01MN1nNAyhtPpKIpdOxKbrWuwCl4yk8SKfBoRIZmJ2zBhCOWK8Fv5G8KE8+8bR
	qefEYiHQlgF9rjDC7b6u5UMllaLaAv9wjZ17keDtVi9ffzxMvFPMUR8cjEf+39uMqHLO66+MNAQ
	Mo06TUMam3iifErsQSoXDmEUkhp+2RMIx2CBf+um04u28lsYgT/lQaK4Sq0OBHeQTJ/gYxjnsRZ
	YP95YtUdPAqhzxC6phfP30jqM4KwN4wDjxg9+vpunnhF2XrfbH7vvSojCME7AmQ/5UfkyRDrnAT
	6p5GEScrlq/r+lvlWtSnaVxKxDGEZfp8zQSsglGHTuCdfBEpnDtkSV9yCpfQpwgcS19bG+Vi9ZN
	Q2WrQEs2uPiYu5sOqoriY8RO9YfGt21tS0Kw8Haj++zP7YJu5DL4SHqxB1BYQmP1psztRYh3Glf
	KjmNXB4H85syqw/ZTs7MavpCEjUqwR8PDDOI+lQJRQH4/PH2KVshqf/fCE4tKV78B3WWhjpBXun
	4X7yF83HIRMHFIQNBeSwIKMvuN8Be1tWpYH+9BlqFaXuho5yZkWesuhLNLQqv4eQaY2H
X-Received: by 2002:a05:6a00:9090:b0:8a0:7140:7fbb with SMTP id d2e1a72fcca58-8e985c6a468mr4806795b3a.51.1797248065205;
        Mon, 14 Dec 2026 03:34:25 -0800 (PST)
Received: from [169.254.42.106] ([113.200.174.91])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e413sm3458162b3a.22.2026.12.14.03.34.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:34:24 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
Date: Mon, 14 Dec 2026 19:34:17 +0800
Subject: [PATCH v4] Bluetooth: RFCOMM: avoid HCI lock inversion
To: linux-bluetooth@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
    Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
    syzbot+0adf2aef8ca78b84c4df@syzkaller.appspotmail.com,
    syzkaller-bugs@googlegroups.com
Message-ID: <179724805750.10628.2178519142543685700@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list

The RFCOMM TTY state-change callback runs with rfcomm_mutex and the DLC
lock held. When a DLC becomes connected, it reparents the TTY device by
taking hdev->lock.

The HCI event path takes hdev->lock before calling
rfcomm_security_cfm(), which waits for rfcomm_mutex. These paths can
deadlock. Simply dropping rfcomm_mutex around reparenting is not safe:
the callback would still hold the DLC lock. A concurrent close can take
rfcomm_mutex and wait for the DLC lock, completing a three-lock cycle
with the HCI event path.

Queue reparenting on a work item so the callback returns without taking
hdev->lock. Hold a tty_port reference while the work is queued and flush
it during shutdown before moving the device to a NULL parent. Keep the
connection wakeup in the state-change callback so blocked openers do not
wait for sysfs reparenting to complete.

Changing the HCI callback locking contract would affect other protocol
callbacks as well. Defer only the TTY reparent operation to keep this
fix local to RFCOMM.

Also release L2CAP session sockets outside rfcomm_mutex, including the
accepted-child failure path. Releasing a socket can drop the last HCI
device reference and wait for HCI work to drain while an HCI security
callback waits for rfcomm_mutex.

Testing:
- scripts/checkpatch.pl --strict
- git apply --check

Fixes: 759c185d0bbd ("Bluetooth: RFCOMM: serialize security confirmation handling")
Reported-by: syzbot+0adf2aef8ca78b84c4df@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0adf2aef8ca78b84c4df
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/linux-bluetooth/179680073266.8224.7607749741757073106@gmail.com/
Signed-off-by: Zheng Shuhao <viennaoffh@gmail.com>
---
v4:
- Defer TTY reparenting to work to avoid the three-lock cycle.
- Keep the connection wakeup in the state-change callback so blocked
  openers do not wait for sysfs reparenting to complete.
- Preserve v3's socket-release fixes and cover the accepted-child path.

 net/bluetooth/rfcomm/core.c | 12 ++++++++++--
 net/bluetooth/rfcomm/tty.c  | 23 +++++++++++++++++++----
 2 files changed, 29 insertions(+), 6 deletions(-)

diff --git a/net/bluetooth/rfcomm/core.c b/net/bluetooth/rfcomm/core.c
index e6af6f5..bfe8b9c 100644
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
diff --git a/net/bluetooth/rfcomm/tty.c b/net/bluetooth/rfcomm/tty.c
index 745cf1e..f07198a 100644
--- a/net/bluetooth/rfcomm/tty.c
+++ b/net/bluetooth/rfcomm/tty.c
@@ -59,6 +59,7 @@ struct rfcomm_dev {
 	struct rfcomm_dlc	*dlc;
 
 	struct device		*tty_dev;
+	struct work_struct	reparent_work;
 
 	atomic_t		wmem_alloc;
 
@@ -129,11 +130,12 @@ static void rfcomm_dev_shutdown(struct tty_port *port)
 	struct rfcomm_dev *dev = container_of(port, struct rfcomm_dev, port);
 	struct device *tty_dev = READ_ONCE(dev->tty_dev);
 
-	if (tty_dev && tty_dev->parent)
-		device_move(tty_dev, NULL, DPM_ORDER_DEV_LAST);
-
 	/* close the dlc */
 	rfcomm_dlc_close(dev->dlc, 0);
+	flush_work(&dev->reparent_work);
+
+	if (tty_dev && tty_dev->parent)
+		device_move(tty_dev, NULL, DPM_ORDER_DEV_LAST);
 }
 
 static const struct tty_port_operations rfcomm_port_ops = {
@@ -200,6 +202,15 @@ static void rfcomm_reparent_device(struct rfcomm_dev *dev)
 	hci_dev_put(hdev);
 }
 
+static void rfcomm_reparent_work(struct work_struct *work)
+{
+	struct rfcomm_dev *dev = container_of(work, struct rfcomm_dev,
+						     reparent_work);
+
+	rfcomm_reparent_device(dev);
+	tty_port_put(&dev->port);
+}
+
 static ssize_t address_show(struct device *tty_dev,
 			    struct device_attribute *attr, char *buf)
 {
@@ -274,6 +285,7 @@ static struct rfcomm_dev *__rfcomm_dev_add(struct rfcomm_dev_req *req,
 
 	tty_port_init(&dev->port);
 	dev->port.ops = &rfcomm_port_ops;
+	INIT_WORK(&dev->reparent_work, rfcomm_reparent_work);
 
 	skb_queue_head_init(&dev->pending);
 
@@ -632,7 +644,10 @@ static void rfcomm_dev_state_change(struct rfcomm_dlc *dlc, int err)
 
 	dev->err = err;
 	if (dlc->state == BT_CONNECTED) {
-		rfcomm_reparent_device(dev);
+		/* Reparenting takes hdev->lock and must not hold rfcomm_mutex. */
+		if (tty_port_get(&dev->port) &&
+		    !schedule_work(&dev->reparent_work))
+			tty_port_put(&dev->port);
 
 		wake_up_interruptible(&dev->port.open_wait);
 	} else if (dlc->state == BT_CLOSED)
-- 
2.54.0.windows.1

