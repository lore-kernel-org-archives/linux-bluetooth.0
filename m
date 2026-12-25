Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168935;
	b=5DjsdeUSXbcyrZ5a2K78sDHUK5QwydMLuGS42k21M5mgkoDpm8xtfveWM2NfGvgxQgKT
	 uhIlr8DRRYXN/0v9pNiNqnHXE1/+HrDAM+Tlfk7MB5ymt5lPjtj/48AjOi7zfPIg0SDTl
	 5vGc1+rOlHXAxk0g27NRvjZcmiVss77BNsJLjE8gYbo5V2anIKAMoy5UdDzcDfFJhA1xb
	 Zh7+NvPeW2lnRixcXZKIidRbq35gySrP91LngWVq0nYEyXXTT49/PxkPfBDCBwxodetmf
	 FzIy/vECUV4bdvGtydx+GouHDzcFHZExsHfwKJjwxelv8tDlWrQO742gGjxl0zTfSmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gz9RoI1gq2tzemj9PVziZ4AOW9+o1ej0TOuEmWzk3Kk=;
	b=i6xcXt3bFUFVsmLcyNqkEfkhn/p2JxRo6xNm3jmYgUmvodDifQsY00DKzH9Wn3+t4mt8
	 JFQay845veUh/ohu1798e3SCv5hIQh1mmhIYoIgvLnZQTMajHvfrONAxNxJ9d3FI7Pl7V
	 CRoLptbDTTrponZLJ4ZjX2jLbYk7Uj4UZTHMB0FhP9+t73ei5iyiejvOMwHNOHY2rwilU
	 sIVLVyoR4AZ128e+orWYm+j3peaFL6zOj4M1xwXqHQaHZ8AqR9Tp4DhqFV7lpgc7jYAHn
	 NGDRRiJJz94dVvLAcLpsnfEHGDPoe9hOeb1UM6BtfkTjcnzpDb7Iqr88Nbxqa4cACcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dlCHLrJL;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DDEF606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 03:22:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DDEF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dlCHLrJL
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1aefd1bf74aso2995897c88.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 19:22:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798168934; x=1798773734; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gz9RoI1gq2tzemj9PVziZ4AOW9+o1ej0TOuEmWzk3Kk=;
        b=dlCHLrJLOF3MV9CkRUYdG7vpS0eNMg1sCafSqTmZUl2gD66y9hO4mV+JF9yExHk83B
         ZBc5EUaJZRzso8dlHueJpQAPftk3Oun4v2x9Y9cYMqNv2dh4wylovrrooT+KQHNroqBb
         ib7VTCzhD4TYB1/u/hX14qzJ3eck5y/14F7nTLlmSxXiRYyNheH0UF0caCtwlVsdgY6e
         xya5nkWLvNDv4PsWpRG2vkj8mJVCIyfK3n9CcFbTLYew0sbhpcni7e61dvpJx5EvWqv1
         /bCMJf9cLx7CdmyiTjQeYoqvjIwUYHIh7PzXq6P5pV6FIDi2pe+TS2OWAzvrVT0OVMkJ
         wncA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798168934; x=1798773734;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gz9RoI1gq2tzemj9PVziZ4AOW9+o1ej0TOuEmWzk3Kk=;
        b=n5e8NU28Ww02Q4SSlMjwxQQrh9NONx9gGlk9cnIbfShOBFYMSPTae6GhINwNHol8X6
         hp7ft8you6OhvEsxNiOdmhOyatOSOlfZSBIG9N6LwMRd7iqfoKkG1XiTq6eL6rQIom3E
         YU9bpU4uzpqjMkjNCx0Tp4TSyH9wMb2FBds5q+iwST/L2JGXPLkZGDzBPe6eXASGHhR0
         RhpGdOB5cu6Rc8FZodxGNTChJ13sUDr/cyBP4rB8hj6wicQMSAV6qhradgAQjmM1sMb2
         SeG/MjIpsbTmrTIFCTHhJE+t8yuKUf48+tYY1fpeFnlDD+NqFbF9Zldc2FVrW2XUECUq
         1JAQ==
X-Forwarded-Encrypted: i=1; AL+hErFHnv0dC3XmKqb1gMnPSfg8RNhVKqYyJTjx5Wj1Uvt6KIEwqZ+JfH+UVPlKpBV/KeeTjQvmF2iSku1Cksc++HM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4V2xIUWm7RTYp4u+jzcoO8oZ3zxvFKva+T60T0BJ6DPE59e9n
	heOUHXFFwBKHk8wVwq2oQLr4PMkG1zyrlZkQ6RiaQbWxE1t08gi9MUTT
X-Gm-Gg: AZFdTZc3IIO22ka6vNQSXmTpl98Un6nT/JCsSb748suiTCHOLSDO+iIhSLTY6R+1hbx
	x5Iwv9wAnGn30ODHAfwQoHOmIKWFCy4cDyzBkwL/UnqU/KnONNi/G4LIOATRby+097RkVQ+hn6a
	6lAELy7ZPLGfk9cbQEp5JUrvWL0wlmzbFHkdKpINJ3J39dODIi/MdrA4W9m2rS5o8T31O/bTjFU
	+fad5hiXSNP26tlqU7L+IFy+8JaI9VYu35DLHUeJbT9gZIYJ3e1kwpb+pm7NsiVnWdw2ZXRgIC9
	shCeucgC0UxaZcPiGOyOVoqJ5Mf5Aohqzy3GmQHc0Lh/5XNYhO1dB1fknFlaqjiY0/92TXg3ARV
	OSOc/4gXCFeY7nLp8lRWPc9TYFRJ2a8RQeuugebWbI2Mqxgnh2G5lqbz4ABL3Tj3ktMeyZtTBlU
	81j5te46FCVEzO3LEbrA+m1h8VXB2Anm2w+bgigxRIE4NOGGNxJCKy2lHf34wFWYlfiKK3ta3bX
	/ksFeqPwYyfI3ikxJkzufSSPUuxfhibAvFCJZ7FAXxNoiMNhRca5kY8Fefq2DIi7zqSLnwUJSZt
	82dQXt48KH/GMpOgriwgcGwM+O+7hmOUSLVATBe2HEi0gcKcgbXK4CmGVyUhHgXns0HIWIKM9tU
	=
X-Received: by 2002:a05:7022:b149:20b0:1c2:a14d:7ea6 with SMTP id a92af1059eb24-1c8b5f01f37mr11567348c88.6.1798168934327;
        Thu, 24 Dec 2026 19:22:14 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.220.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm62795331c88.11.2026.12.24.19.22.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 19:22:14 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Pauli Virtanen <pav@iki.fi>,
	Cen Zhang <zzzccc427@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH bluetooth] Bluetooth: L2CAP: ignore close on deleted channels and guard hchan
Date: Fri, 25 Dec 2026 11:22:10 +0800
Message-ID: <20261225032210.1684255-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

Commit b66774b48dd9 ("Bluetooth: L2CAP: Fix UAF in channel timeout by
holding conn ref") changed l2cap_chan_del() to keep chan->conn intact
until channel destruction and mark channel removal with FLAG_DEL.  For
L2CAP users whose teardown callback does not transition chan->state to
BT_CLOSED -- notably Bluetooth 6LoWPAN, which uses
l2cap_chan_no_teardown -- a channel removed by l2cap_conn_del() retains
both a non-NULL chan->conn and chan->state == BT_CONNECTED.

When lowpan_enable_set() -> do_enable_set() -> disconnect_all_peers()
(or bt_6lowpan_disconnect()) holds a channel reference and races with
an HCI Disconnect Complete event, hci_disconn_complete_evt() calls
hci_disconn_cfm() -> l2cap_disconn_cfm() -> l2cap_conn_del() before
calling hci_conn_del().  l2cap_conn_del() acquires conn->lock, calls
l2cap_chan_del() (setting FLAG_DEL), deletes conn->hchan and sets it to
NULL, and drops conn->lock.  Before hci_conn_del() removes hcon from
hdev->conn_hash, l2cap_chan_close_unlocked() can acquire conn->lock and
chan->lock and enter __l2cap_chan_close().

Because __l2cap_chan_close() does not check FLAG_DEL, it observes the
stale BT_CONNECTED state, re-arms the channel timer, and calls
l2cap_send_disconn_req() -> l2cap_send_cmd() -> l2cap_send_acl().
l2cap_send_acl() only verifies hci_conn_valid(conn->hcon->hdev,
conn->hcon) -- which still returns true until hci_conn_hash_del() runs
-- and passes the NULL conn->hchan to hci_send_acl(), crashing on
chan->conn->hdev (offsetof(struct hci_chan, conn) == 0x18).

Reproduced on v7.4-rc5+ (d14d00a5fea1, KASAN, Not tainted, with
runtime-disabled local tracing hooks and no out-of-tree modules loaded)
by racing a write of 0 to /sys/kernel/debug/bluetooth/6lowpan_enable
against an HCI Disconnect Complete event on a connected 6LoWPAN (IPSP)
LE peer:

  [   20.935979] Oops: general protection fault, probably for non-canonical address 0xdffffc0000000003: 0000 [#1] SMP KASAN NOPTI
  [   20.938000] KASAN: null-ptr-deref in range [0x0000000000000018-0x000000000000001f]
  [   20.939330] CPU: 0 UID: 0 PID: 276 Comm: guestd Not tainted 7.4.0-rc5-gd14d00a5fea1-dirty #3 PREEMPT(lazy)
  [   20.943008] RIP: 0010:hci_send_acl+0x3e/0x980
  [   20.958492] Call Trace:
  [   20.958953]  <TASK>
  [   20.959365]  l2cap_send_disconn_req+0x319/0x510
  [   20.961124]  __l2cap_chan_close+0x4d6/0x8f0
  [   20.963582]  l2cap_chan_close_unlocked+0x37/0x120
  [   20.964435]  lowpan_enable_set+0x556/0x8f0
  [   20.969365]  simple_attr_write_xsigned+0x2a4/0x330
  [   20.973545]  debugfs_attr_write+0x7b/0x130
  [   20.975163]  vfs_write+0x2fd/0xf00
  [   20.980387]  ksys_write+0x19d/0x2c0
  [   20.984284]  do_syscall_64+0x1ac/0x570
  [   20.986649]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
  [   20.999016]  </TASK>
  [   20.999511] Modules linked in:

Return early from __l2cap_chan_close() when FLAG_DEL is set so already
deleted channels do not re-arm timers or emit disconnect requests.  Also
check conn->hchan in l2cap_send_acl(), as a defensive measure, since
hci_conn_valid() alone does not cover the window between
l2cap_conn_del() and hci_conn_hash_del().

Fixes: b66774b48dd9 ("Bluetooth: L2CAP: Fix UAF in channel timeout by holding conn ref")
Suggested-by: Pauli Virtanen <pav@iki.fi>
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
Note: an earlier unmerged patch ("Bluetooth: L2CAP: ignore close
requests for deleted channels", Cen Zhang, 2026-09-21) checked FLAG_DEL
in l2cap_chan_close_unlocked(), and Pauli Virtanen suggested moving the
check into __l2cap_chan_close().  This standalone fix follows that
suggestion, also guards conn->hchan in l2cap_send_acl(), and adds the
live hci_send_acl() NULL-pointer dereference trace.

Applies cleanly to both bluetooth/master (b8897792d795) and
bluetooth-next/master (0c7c851510a2).

Link: https://lore.kernel.org/r/pm-series-6lowpan-lifecycle-82fab5876048c8c9503c-1@gmail.com
Link: https://lore.kernel.org/r/a0d9ba78f7d3598494f2a6ed31afd789972a1d72.camel@iki.fi

 net/bluetooth/l2cap_core.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index 7b1747e72..c3c8ee348 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -880,6 +880,9 @@ static void __l2cap_chan_close(struct l2cap_chan *chan, int reason)
 
 	BT_DBG("chan %p state %s", chan, state_to_string(chan->state));
 
+	if (test_bit(FLAG_DEL, &chan->flags))
+		return;
+
 	/* A channel waiting for the response of its request can't be
 	 * disconnected nor deleted since the peer doesn't know about it yet:
 	 * refuse it if it was accepted, and leave it to be deleted by the
@@ -1099,8 +1102,8 @@ static int l2cap_get_ident(struct l2cap_conn *conn)
 static void l2cap_send_acl(struct l2cap_conn *conn, struct sk_buff *skb,
 			   u8 flags)
 {
-	/* Check if the hcon still valid before attempting to send */
-	if (hci_conn_valid(conn->hcon->hdev, conn->hcon))
+	/* Check if the hcon and hchan are still valid before sending */
+	if (conn->hchan && hci_conn_valid(conn->hcon->hdev, conn->hcon))
 		hci_send_acl(conn->hchan, skb, flags);
 	else
 		kfree_skb(skb);

base-commit: b8897792d795f804fd2ae4ebda050aa26ea99485
-- 
2.49.0

