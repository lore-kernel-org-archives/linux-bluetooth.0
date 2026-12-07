Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796626397;
	b=meTwzXAa0acp2og7bh8YXYWw3RGuGRdXfpirMKim76uMW+QdpBu/IZbu8gSD37VjWBWa
	 Pn/FYe3XwcNAuXMt0itTm3jjae4EeYqJjPYsH3lhIzdF0mHG8+iuyc5KSRoj6Dhfbw+zt
	 //nzpSIbtFTjI6Gdy/puyak5Rq6Vvi/yzK22W94UdAzNnuE3sQTzB0LoBF0tZJQmaVuEu
	 +Pf47l/i/Dyr/QwW21Lg90opK9tW2TjRvT2fNCM/Ys9PCN+Q65UkFQdHw1tu5H1BGzZ5v
	 1XWlKDfJTpbpmB9Va1sJ3IGPDd/n5FGQR1sxGKIYDewmmXQovguMvberAVN+l7RmHzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626397;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=SFNH62zPcnLpsBqyahtIAOdUbQTq+vI48KGm/uqmgr4=;
	b=EHxQkV/klXVsLg0RIR/WExDVphDditrHfbACXBdEronHbcFmtNdoLc/xpDzMyTz62aEV
	 LL0M4kHW+UOgEwXKB/cuKwUHtsoNFtE7e3e9YryJYOwWgCHce21jwe3MB+fteg4qcNW4P
	 0L2MG++U7UBONOUsr41FnDHu34FwtPxdxcWq48vQdJrf9ns1CHjhmqQfmLMm+vUmnYTvg
	 ZMBllRjWzLGjotsTzSLb8nsDKatpZygNNK17aeGkFTBqnP+48MC94rARGiYOYN5Agqygp
	 HYna1UEmnBc1LM+eCdG6hmK+wOa6rlgv4hlUpf094Ycfg5hV9wNTod6ms9Mji+TVF5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jObInK3h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0330E606A322;
	Mon,  7 Dec 2026 06:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jObInK3h
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796626396;
	b=qqCgLOhUBN8NN46PeRH116eKHDvGdmTmj/MCz80IA/EQMfzk23FhZ380P550VMYtEsuP
	 hxx2CJd45qxjKV//mfgPYbIJnnTdUMl+fpDf/ehvxYvduIbTHyhEi7Ufq2+d5V5ktAJy0
	 +KPiLWjirc0d23C+fGQ71YzAZyinIlcTyeL3zPGB657rTmIfUYRvqELpL9/EVsoy301do
	 TJzWoZHNffZfNI0AfdTtxXYez6+vha+89czIkCKLt2QlR/a6TjORlErHPFQgzfv4w1z8w
	 M8XpjThUFTJZWlwcjjDdFyjrL86kyZgWCzLiW/LB9wQ13hY0/1m74oIQUBzC8cH6Rsw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796626396;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=SFNH62zPcnLpsBqyahtIAOdUbQTq+vI48KGm/uqmgr4=;
	b=a3ezmXoDs22Lge5e7WtKi5zXnJfzeF8rOD8/smIjfiVO/XQJi2i5ZePLg5/2T1TQpytz
	 IRHABWLm5WS6S9yDJCjBW3phmy9ErGtyVmIFlrDaGFzpm3BMGBNHSGOu4cEwVO3yrK+G2
	 DRTPuHIjKWQC178sy50gT8+Cx0/X5M9aHw5auoN6RbXEF7gHrBkfLlkEj1QWUe0E97oHT
	 rntsmA8UoOO1gnITkt9O8R6QSKXqoQifjFVTABzesJ0Uk/0Jg+UN/UiWsALmQtVwoIto0
	 iD0HQjXb3SkNpUvkozcnG8lvjujyKQiTyN+1ffaT3oO3EJ85dJ52r7i0YRppkH4Ieeg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 43D2A1F00A15;
	Mon,  7 Dec 2026 06:53:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796626396;
	bh=SFNH62zPcnLpsBqyahtIAOdUbQTq+vI48KGm/uqmgr4=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=jObInK3hfxVdkZMwb7LPR9QxO80dMiW6gsSH9daYUPLnD1L9SqsFRrx7XUm1XICu4
	 aj+p8s/iMPNnPi0KoNzQvtn8ylr4SZHFJO5ragdEj36JtFHBCIZeY68lBLWdRSa7R/
	 1eovOwgOD+0UiCx8N0cNFvaUEtcU2cqzCOkDW0uSBMlEpCc5u3AW/QHAhtEXiaIKkf
	 iJvYU7rLX3gEnLzpCZMbepF1ae6NoRuYJ2aHa58RC9IJ2cGVmvYkh0P6T+G3whv0un
	 LuzIQC/AfIQD9iCz/HCh4BV1WTiFaEJPyHjLBle3/7d/mWfeoq7+dwLyy4d1ptOJOw
	 kdOSDSvOsys8w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C7FA150B0B;
	Mon,  7 Dec 2026 06:53:15 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Archie Pusaka <apusaka@chromium.org>, linux-bluetooth@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2] Bluetooth: hci_conn: fix use-after-free in
 le_conn_timeout()
Date: Mon, 07 Dec 2026 14:53:13 +0800
Message-ID: <20261207065313.506-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796626393; l=7507;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=4CEFke5oIBIgmDv76EspiFUBM1MyjZ+z8gN8mOnK/Hg=;
 b=FvN9HPgwB3Mxa5Juv6aOQv7UKavFWlzwqJ6G/8PwnypwbeqUiactt+H8KXBg2s5BIxnFd9Htp
 iKT1+bZ2TDxBeH8qStrZeTf9TS7d1+Evy/FO9Ef4LvFUDCVw1JtOxCh
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

When initiating an LE connection via directed advertising,
hci_cc_le_set_adv_enable() and hci_cc_le_set_ext_adv_enable() queue
conn->le_conn_timeout onto hdev->workqueue without holding a reference
on conn.  Meanwhile, hci_conn_del() only cancels conn->le_conn_timeout
asynchronously via cancel_delayed_work() before freeing conn through
hci_conn_cleanup() -> hci_conn_del_sysfs() -> put_device(&conn->dev).

If hci_conn_del() runs from another context (such as hci_abort_conn_sync()
on hdev->req_workqueue) while le_conn_timeout() is already executing on
hdev->workqueue, cancel_delayed_work() does not wait for the running
worker, conn is freed by bt_link_release(), and le_conn_timeout() then
dereferences the freed conn in hci_conn_failed() or hci_abort_conn():

  BUG: KASAN: slab-use-after-free in hci_conn_failed+0x26e/0x290
  Read of size 8 at addr ffff8880077291b0 by task kworker/u17:1/70
  Workqueue: hci0 le_conn_timeout
  Call Trace:
   hci_conn_failed+0x26e/0x290
   le_conn_timeout+0x17c/0x1d0
   process_one_work+0x8cf/0x19c0

  Freed by task 69:
   kfree+0x308/0x530
   bt_link_release+0x3c/0x50
   device_release+0xcd/0x240
   kobject_put+0x14d/0x280
   hci_cmd_sync_work+0x191/0x2e0

Switching hci_conn_del() to cancel/disable_delayed_work_sync() is not
safe because hci_conn_del() is called with hdev->lock held (including
from le_conn_timeout() itself on the HCI_ROLE_SLAVE path), which would
cause an AB-BA lock inversion with hdev->lock or a self-deadlock.

Fix this by keeping conn alive with hci_conn_get()/hci_conn_put() across
the lifetime of conn->le_conn_timeout, disabling the work via
disable_delayed_work() in hci_conn_del() and hci_dev_close_sync() (putting
the reference if a pending work item was cancelled), and re-validating
conn with hci_conn_valid() and conn->state == BT_CONNECT under hdev->lock
inside le_conn_timeout() before calling le_disable_advertising(),
hci_conn_failed(), or hci_abort_conn().

Also move flush_delayed_work(&conn->le_conn_timeout) in
create_le_conn_complete() before acquiring hdev->lock (where conn is
already pinned by the hci_cmd_sync reference) to avoid a lock ordering
inversion with le_conn_timeout() acquiring hdev->lock.

This issue was found during a static audit of asynchronous work teardown
paths and reproduced on v7.4-rc4 using a virtual HCI (/dev/vhci)
reproducer in QEMU KVM with KASAN, Lockdep, and DEBUG_OBJECTS enabled.
With the patch applied, 3 x 150 concurrent timeout/close iterations plus
additional LE connection-complete cancel, create-error flush, and device
power-cycle tests completed cleanly with no KASAN, ODEBUG, or Lockdep
warnings.

Fixes: 9489eca4ab2f ("Bluetooth: Add timeout for LE connection attempts")
Fixes: 3c857757ef6e ("Bluetooth: Add directed advertising support through connect()")
Fixes: 5cd39700de9b ("Bluetooth: Make sure LE create conn cancel is sent when timeout")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v2:
- Shorten author and Signed-off-by lines to fix GitLint/checkpatch
  line-length warnings.
- Regenerate accurate diffstat.

 include/net/bluetooth/hci_core.h |   20 ++++++++++++++++++++
 net/bluetooth/hci_conn.c         |   15 ++++++++++++---
 net/bluetooth/hci_event.c        |   10 +++-------
 net/bluetooth/hci_sync.c         |   11 ++++++++---
 4 files changed, 43 insertions(+), 13 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -1739,6 +1739,26 @@
 	put_device(&conn->dev);
 }
 
+static inline void hci_conn_queue_le_timeout(struct hci_conn *conn)
+{
+	hci_conn_get(conn);
+	if (!queue_delayed_work(conn->hdev->workqueue, &conn->le_conn_timeout,
+				conn->conn_timeout))
+		hci_conn_put(conn);
+}
+
+static inline void hci_conn_cancel_le_timeout(struct hci_conn *conn)
+{
+	if (cancel_delayed_work(&conn->le_conn_timeout))
+		hci_conn_put(conn);
+}
+
+static inline void hci_conn_disable_le_timeout(struct hci_conn *conn)
+{
+	if (disable_delayed_work(&conn->le_conn_timeout))
+		hci_conn_put(conn);
+}
+
 static inline struct hci_conn *hci_conn_hold(struct hci_conn *conn)
 {
 	BT_DBG("hcon %p orig refcnt %d", conn, atomic_read(&conn->refcnt));
diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -736,6 +736,12 @@
 
 	BT_DBG("");
 
+	hci_dev_lock(hdev);
+	if (!hci_conn_valid(hdev, conn) || conn->state != BT_CONNECT) {
+		hci_dev_unlock(hdev);
+		goto done;
+	}
+
 	/* We could end up here due to having done directed advertising,
 	 * so clean up the state if necessary. This should however only
 	 * happen with broken hardware or if low duty cycle was used
@@ -744,13 +750,16 @@
 	if (conn->role == HCI_ROLE_SLAVE) {
 		/* Disable LE Advertising */
 		le_disable_advertising(hdev);
-		hci_dev_lock(hdev);
 		hci_conn_failed(conn, HCI_ERROR_ADVERTISING_TIMEOUT);
 		hci_dev_unlock(hdev);
-		return;
+		goto done;
 	}
+	hci_dev_unlock(hdev);
 
 	hci_abort_conn(conn, HCI_ERROR_REMOTE_USER_TERM);
+
+done:
+	hci_conn_put(conn);
 }
 
 struct iso_list_data {
@@ -1345,7 +1354,7 @@
 			hdev->acl_cnt += conn->sent;
 		break;
 	case LE_LINK:
-		cancel_delayed_work(&conn->le_conn_timeout);
+		hci_conn_disable_le_timeout(conn);
 
 		if (hdev->le_pkts) {
 			if (!hci_conn_num(hdev, LE_LINK) ||
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -1619,9 +1619,7 @@
 
 		conn = hci_lookup_le_connect(hdev);
 		if (conn)
-			queue_delayed_work(hdev->workqueue,
-					   &conn->le_conn_timeout,
-					   conn->conn_timeout);
+			hci_conn_queue_le_timeout(conn);
 	} else {
 		hci_dev_clear_flag(hdev, HCI_LE_ADV);
 	}
@@ -1695,9 +1693,7 @@
 
 		conn = hci_lookup_le_connect(hdev);
 		if (conn)
-			queue_delayed_work(hdev->workqueue,
-					   &conn->le_conn_timeout,
-					   conn->conn_timeout);
+			hci_conn_queue_le_timeout(conn);
 	} else {
 		if (cp->num_of_sets) {
 			hci_le_ext_adv_set_enabled(hdev, set->handle, false);
@@ -5969,7 +5965,7 @@
 			}
 		}
 	} else {
-		cancel_delayed_work(&conn->le_conn_timeout);
+		hci_conn_cancel_le_timeout(conn);
 	}
 
 	/* The HCI_LE_Connection_Complete event is only sent once per connection.
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -5852,7 +5852,7 @@
 		disable_delayed_work(&conn->disc_work);
 		disable_delayed_work(&conn->auto_accept_work);
 		disable_delayed_work(&conn->idle_work);
-		disable_delayed_work(&conn->le_conn_timeout);
+		hci_conn_disable_le_timeout(conn);
 	}
 	hci_dev_unlock(hdev);
 
@@ -7573,6 +7573,13 @@
 	if (err == -ECANCELED)
 		goto done;
 
+	/* Flush to make sure we send create conn cancel command if needed.
+	 * Flush before taking hdev->lock since le_conn_timeout() acquires
+	 * hdev->lock.
+	 */
+	if (err)
+		flush_delayed_work(&conn->le_conn_timeout);
+
 	hci_dev_lock(hdev);
 
 	if (!hci_conn_valid(hdev, conn))
@@ -7592,8 +7599,6 @@
 	if (conn->state != BT_CONNECT)
 		goto unlock;
 
-	/* Flush to make sure we send create conn cancel command if needed */
-	flush_delayed_work(&conn->le_conn_timeout);
 	hci_conn_failed(conn, bt_status(err));
 
 unlock:


