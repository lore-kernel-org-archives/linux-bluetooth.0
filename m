Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633593;
	b=n82tboDieCwBOCqfsNMa3UZNavpnWShC7ugFv7xMT65QVB06voTr9mDSYZfebX57FfT9
	 Kbvs7oxznBw64TPRn0dB8PmODdk9en8mFkg8g+sRvY96yONTucHwMVOuSt7QDflytPVFd
	 U4roCD0jr4LMwircGb0/Y8WvGpoHSWYuUR27taVGOBGyaVTHI6n0DLtGNZRGlOqiuhtpv
	 al8yF7BiEWxWAWxr7zaE/GOjowOUKhFP1AWct0RroTK0SKaVf2EV4reauzwTeWJyASK16
	 K57obPbXSjjsZzSr1DACplTC9qxTekmusCowkphzB2dpRJc3rwChQq1uzTm47aSPLjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iMZBKvcl0FPBBXZ+uqwUCsL/GAetkv2QM5qb5XmDJdc=;
	b=UUeJqGmfUu5mo7ekdaW3AsvpeQY5E1C7I3LTunQJD3wl5ShJTwTpazSJdFyr6DdO1VKk
	 rbXqUhxQEydFCdyjGnfi5T8wb4QWvJKQ1/B/TFLxIo/D+pvzAhuufkVJ7FKfUOAh6hCo6
	 /3slFtOKXpr4WzpS7JXXi9xcXMYUc8cUhTsmOwY+V/d7LiM2mjDZQtD2W9GLLMc2ssX5j
	 a3vjiw69InKwtq1XXDky9bUTEKpLMYFUyQltwl7UrSlF8uf4xwlP+RRcuX/gn5GJo+5n8
	 3BFwce8kqku3XZNySsJxnAP+dyJV1cUTK6sSteXnFs4lyg9HRpNZtpXqbSvbI7gr2xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EU5DFiJL;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE468606A322
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 08:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE468606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EU5DFiJL
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a9be758734so2458679f8f.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 00:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633591; x=1797238391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iMZBKvcl0FPBBXZ+uqwUCsL/GAetkv2QM5qb5XmDJdc=;
        b=EU5DFiJLq8HDVKIP8lbIbVm9IdMajjLyFqL/QG3DMa7YIYBOJxHuQo2Nx9CThwd/cC
         xJT3Kkh6rXF6CkSeRsvhKGyg7s2cthJG3bdXMb35p+8+i4dq0Fm44ZBohCQF0rK3wI5X
         i8mO6tbUsAGE7uSLAc+2ld5aezWqJmmA9DkDELY06PXOQZDqh6sjBOZJI6E/lZRXCopp
         M/+hpAwIeJVNss9gCjIQZd5NUyw6Gwb6N6gVg09nMOdI7TH7Ds0knAccGwRvM5fR3Jg9
         c1+yqEEzXSVcxq03sZXC5wyemdZ90OIdN4mbruZf4q0OurBFdZsyKsHaP19yvxFtQCM2
         dCsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633591; x=1797238391;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iMZBKvcl0FPBBXZ+uqwUCsL/GAetkv2QM5qb5XmDJdc=;
        b=0Vn98xO9/UVYgAaPb1nzg8zpuBFuF1iCEb/kNdXt37rl73lSqLHnxeaXcKWiy+K7by
         aMA8n/XFPFaM043mpQR9cJn+nev4oEjGt6CvJi6E/mOJiZAIOAdjw7aGgLih+p+8fpZe
         Fm8R4uO3v8aoKv6CLb+yah1fBQGq8BHPdgzLWfDdoxXELTnUT+R3aq9V6E3OGkm6k6Oo
         laBG45JAKJuNhvEJANIiizDt4lJhBO9xMk3NY3xmdCKgXRgaKEPG6u3JmeC1eTVUfzCn
         5HMTePIG5cMMv3iE+zFLtCT/F6x/ZEELBu9xVtVHDQdReQoUWPLx3uG4IBPj3T3LekOK
         l2wg==
X-Gm-Message-State: AB4q+uF8vvH187wRcASW1Eyo05MokYsT9zthE14vTidwDoTB+Iu7i5ch
	lXUAiflhT14OeyxObx0Y4YPJDwJYa1Kc3FyPN/GM92ajq8X59d1k5EGV
X-Gm-Gg: AZFdTZfHuTU9pYzu1UxKzVl1Ql7gXMoQbs0vXwf5s7JPy7BzhaSBemGOGy+Q7Ktuull
	AHYsiNbOlGD8bOEoXzDrZbv3sbhc55nyf5B4xWeiULDpKv5Jo/ejnatGq0aprvcXwNnk7HiZFJ8
	ROvAKOQHcLX2o9As6mCsuR7hqxpiCBLCYyVLUvbXB/Iobw2xcwlQv7P4xPkRZOSwCfJWeT6Ex6M
	QSCrLocJvembq+PORQyESh5mMIxYbuMIf8ORAWDT8zq0eErq4P6BJAlTyJxXzZNQyip4QK8pARi
	yVqjCIxl07gZC7CR3Vt4TSpHgSvuQRvgmOOgEFVITGBhCPCpa84DEfviYEwnuTpPsDp2uX1KXsF
	BXMPzQwD8pUa+Jk0TuyLP7/nMNqGfU7FRiX5+ZYKy1NXh6QJm1hX4V/jl2tTKtec10HJpk4LWJJ
	cVlsUrszHHesne5vG3fnwcEQr+mnDRuZhZkRVtfTU95YdVxDV/+VXaxpBYuGSzok5n92PHOOsb7
	SkoD/wDztnVnriHAT0oMVQMSK/HRkLQV2SY4k6ZOMe/QsA6Sz1uTTbo5SiwvX77Wa1Dslom0Bc+
	5UMhmCjJTZHPsdBGcuiE5vU64/KiJr3caDY7xy209sukVco3+y0teBJUQBtHkdL6032T2C+Y2yn
	71jVYBJL8b/FVDpAtVxXWjZla1xsDQFg=
X-Received: by 2002:a05:6000:299c:10b0:4d1:73e9:44c2 with SMTP id ffacd0b85a97d-4d1eb8cc8aemr13707300f8f.54.1796633590873;
        Mon, 07 Dec 2026 00:53:10 -0800 (PST)
Received: from fedora.homenet.telecomitalia.it (host-79-29-251-162.business.telecomitalia.it. [79.29.251.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ac3sm21469935f8f.13.2026.12.07.00.53.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:53:10 -0800 (PST)
From: Lorenzo Ferrari <loreferro01@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Marcel Holtmann <marcel@holtmann.org>
Cc: linux-bluetooth@vger.kernel.org,
	Lorenzo Ferrari <loreferro01@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3] Bluetooth: RFCOMM: Serialize tty unparenting with hci_conn_del_sysfs()
Date: Mon,  7 Dec 2026 09:49:59 +0100
Message-ID: <20261207084959.12852-1-loreferro01@gmail.com>
X-Mailer: git-send-email 2.56.1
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

An RFCOMM tty device is reparented under the hci_conn device of its peer
by rfcomm_reparent_device(). When the ACL link goes away,
hci_conn_del_sysfs() moves the rfcomm tty children of the connection to
no parent before unregistering it, and nothing serializes that move with
the unregistration of the tty in rfcomm_dev_destruct():

 - device_del() reads dev->parent once on entry and later calls
   klist_del(&dev->p->knode_parent) for that parent. If the tty is moved
   in between, its node is unlinked twice and klist_put() dereferences
   a NULL klist:

  RFCOMMRELEASEDEV                   HCI Disconnection Complete
  device_del(tty)
    parent = dev->parent (hci0:1)
                                     hci_conn_del_sysfs()
                                       device_move(tty, NULL)
                                         klist_remove(knode_parent)
    klist_del(&dev->p->knode_parent)
      klist_put(): knode_klist() is NULL

  KASAN: null-ptr-deref in range [0x0000000000000058-0x000000000000005f]
  RIP: 0010:klist_put+0x47/0x160
  Call Trace:
   device_del+0x1ee/0xc90
   device_destroy+0x8a/0xd0
   tty_unregister_device+0x79/0x1c0
   rfcomm_dev_destruct+0x11a/0x290
   rfcomm_dev_ioctl+0x1b1/0x1a00

 - if hci_conn_del_sysfs() finds the tty just before it is deleted, its
   device_move() then runs on a device that device_del() has removed:

  KASAN: null-ptr-deref in range [0x0000000000000030-0x0000000000000037]
  RIP: 0010:kernfs_rename_ns+0x3e/0x980
  Call Trace:
   kobject_move+0x126/0x270
   device_move+0x2ea/0xdc0
   hci_conn_del_sysfs.cold+0x7e/0x12f
   hci_conn_del+0x56f/0xeb0
   hci_conn_hash_flush+0x155/0x1f0
   hci_dev_close_sync+0x595/0x10a0

Commit 9b851b09b392 ("Bluetooth: hci_sysfs: Fix NULL pointer dereference
in device_del()") removed the same race for BNEP network devices by
limiting hci_conn_del_sysfs() to rfcomm ttys again; for the ttys it is
still there.

Add a lock to hci_sysfs.c that hci_conn_del_sysfs() holds while it moves
the rfcomm ttys, and hci_conn_detach_child() that detaches a device
under the same lock. rfcomm_dev_destruct() calls it before
tty_unregister_device(): either hci_conn_del_sysfs() has already moved
the tty, or it no longer finds it among the children of the connection,
and device_del() always runs with no parent. The lock is global and
innermost, so RFCOMM needs neither to find the controller of the
connection, which hci_get_route() no longer returns once HCI_UP is
cleared, nor to take hdev->lock, which is ordered before rfcomm_mutex
and rfcomm_dev_destruct() can run in krfcommd under rfcomm_mutex.

Reproduced on bluetooth.git (b8897792d795) with a vhci controller: an
L2CAP connect brings up an ACL link, RFCOMMCREATEDEV creates a tty that
is reparented under hci0:1, and RFCOMMRELEASEDEV races an HCI
Disconnection Complete event, HCIDEVDOWN or the removal of the
controller. With msleep() calls widening the windows in device_del()
and in hci_conn_del_sysfs(), every run crashes as above in the first
round. Without any delay, a stress test with four threads creating,
opening and releasing ttys while the link is repeatedly dropped crashes
with the first trace within 20 seconds.

With this patch, with and without the delays, 100 rounds of each
ordering and trigger, rounds with a connected DLC (an emulated RFCOMM
peer), the syzbot BNEP reproducer and 90 seconds of the stress test
(about 33000 tty cycles and 2700 link drops) ran with no KASAN, lockdep
or hung task report, and a KCSAN build reported nothing in the code
changed here.

Fixes: acea6852f32b ("[BLUETOOTH]: Move children of connection device to NULL before connection down.")
Cc: stable@vger.kernel.org
Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Lorenzo Ferrari <loreferro01@gmail.com>
---
Changes v2 -> v3:
 - Serialize with a lock in hci_sysfs.c instead of hdev->lock, after the
   sashiko review of v2: hci_get_route() returns NULL once
   hci_dev_close_sync() has cleared HCI_UP while the connections are
   still being deleted, and taking hdev->lock in rfcomm_dev_destruct(),
   which can run in krfcommd under rfcomm_mutex, inverts the order that
   commit ac022970e9fb ("Bluetooth: RFCOMM: connect the session socket
   without rfcomm_mutex") restored for rfcomm_dlc_open().
 - Leave rfcomm_dev_shutdown() unchanged: concurrent device_move() calls
   are serialized by device_pm_lock(), only device_del() is not.
 - Rebased on bluetooth.git b8897792d795.
Changes v1 -> v2:
 - Take and release hdev->lock in the same branch (clang context
   analysis).

v2: https://lore.kernel.org/linux-bluetooth/20261130173508.78016-1-loreferro01@gmail.com/
v1: https://lore.kernel.org/linux-bluetooth/20261130103529.65147-1-loreferro01@gmail.com/

Unrelated to this patch, the same inversion is still taken when the DLC
of an RFCOMM tty connects: rfcomm_dev_state_change() calls
rfcomm_reparent_device(), which takes hdev->lock, from krfcommd under
rfcomm_mutex. With an emulated peer, opening the tty and then sending an
Encryption Change event makes lockdep report it on b8897792d795:

  -> #2 (&hdev->lock): rfcomm_reparent_device <- rfcomm_dev_state_change
                       <- rfcomm_run
  -> #0 (rfcomm_mutex): rfcomm_security_cfm <- hci_encrypt_cfm
                        <- hci_encrypt_change_evt

 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_sysfs.c        | 23 +++++++++++++++++++++++
 net/bluetooth/rfcomm/tty.c       | 10 +++++++++-
 3 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 7cf63bc0f4..85ac1dff0f 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -1998,6 +1998,7 @@ void hci_init_sysfs(struct hci_dev *hdev);
 void hci_conn_init_sysfs(struct hci_conn *conn);
 void hci_conn_add_sysfs(struct hci_conn *conn);
 void hci_conn_del_sysfs(struct hci_conn *conn);
+void hci_conn_detach_child(struct device *dev);
 
 #define SET_HCIDEV_DEV(hdev, pdev) ((hdev)->dev.parent = (pdev))
 #define GET_HCIDEV_DEV(hdev) ((hdev)->dev.parent)
diff --git a/net/bluetooth/hci_sysfs.c b/net/bluetooth/hci_sysfs.c
index c2065abf75..71bb61f0df 100644
--- a/net/bluetooth/hci_sysfs.c
+++ b/net/bluetooth/hci_sysfs.c
@@ -34,6 +34,27 @@ static int __match_tty(struct device *dev, const void *data)
 	return !strncmp(dev_name(dev), "rfcomm", 6);
 }
 
+/* Serializes hci_conn_del_sysfs() moving the rfcomm ttys out of a connection
+ * with hci_conn_detach_child() detaching one before it is unregistered.
+ */
+static DEFINE_MUTEX(hci_conn_child_lock);
+
+/* Detach @dev from the connection device it was moved under, if any.
+ *
+ * device_del() reads dev->parent once and later unlinks the device from
+ * that parent's klist, and a device_move() concurrent with device_del() acts
+ * on a device that is going away. Callers detach the device with this before
+ * unregistering it, so that hci_conn_del_sysfs() can't move it meanwhile.
+ */
+void hci_conn_detach_child(struct device *dev)
+{
+	mutex_lock(&hci_conn_child_lock);
+	if (dev->parent)
+		device_move(dev, NULL, DPM_ORDER_DEV_LAST);
+	mutex_unlock(&hci_conn_child_lock);
+}
+EXPORT_SYMBOL(hci_conn_detach_child);
+
 void hci_conn_init_sysfs(struct hci_conn *conn)
 {
 	struct hci_dev *hdev = conn->hdev;
@@ -79,6 +100,7 @@ void hci_conn_del_sysfs(struct hci_conn *conn)
 	/* If there are devices using the connection as parent reset it to NULL
 	 * before unregistering the device.
 	 */
+	mutex_lock(&hci_conn_child_lock);
 	while (1) {
 		struct device *dev;
 
@@ -88,6 +110,7 @@ void hci_conn_del_sysfs(struct hci_conn *conn)
 		device_move(dev, NULL, DPM_ORDER_DEV_LAST);
 		put_device(dev);
 	}
+	mutex_unlock(&hci_conn_child_lock);
 
 	device_unregister(&conn->dev);
 }
diff --git a/net/bluetooth/rfcomm/tty.c b/net/bluetooth/rfcomm/tty.c
index 43a03837e3..166878a66d 100644
--- a/net/bluetooth/rfcomm/tty.c
+++ b/net/bluetooth/rfcomm/tty.c
@@ -89,8 +89,16 @@ static void rfcomm_dev_destruct(struct tty_port *port)
 
 	rfcomm_dlc_put(dlc);
 
-	if (dev->tty_dev)
+	if (dev->tty_dev) {
+		/* hci_conn_del_sysfs() moves the tty out of its connection when
+		 * the link goes down: detach it serialized with that first.
+		 * With the last port reference gone and the DLC detached above,
+		 * rfcomm_dev_shutdown() and rfcomm_reparent_device() can no
+		 * longer move it.
+		 */
+		hci_conn_detach_child(dev->tty_dev);
 		tty_unregister_device(rfcomm_tty_driver, dev->id);
+	}
 
 	mutex_lock(&rfcomm_dev_lock);
 	list_del(&dev->list);
-- 
2.56.1

