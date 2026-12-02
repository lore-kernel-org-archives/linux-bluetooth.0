Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255825;
	b=SBQKK1vArnmYUoPNUQwzW2CwUHfSs3JBogdFf1Q3ofiHbSfxyKzhbLx3FZK7Y3yfd84a
	 egaTRgzr2gKsstXJIWg4QrOmbhh0KywQtMrGXV5klJ4bBmrG5/booqwC9sgtEbOTAcbr+
	 2Wdm9xPFI2wumE40J/e3ZuQLA6I+6vOIYVxi8LyKGVyH4/tHEvqyZ6X++Zx2T/dIf4gYT
	 mgoA9RYm9k/LxR1O7A0MGzKD3U3Jwh9a9jGUhChfh04/1BDik60x7xJNRuQFjzFcBayGJ
	 4/bQUo2gm9P46ingVDnoQIyrBTu8tXwksG50QsFtPCuXMx9Gx9dti52mvMBKkVxN+2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255825;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=pA1QG+6WL+GuymUPC4hFvjUvQdKT1+9e6QMrW2n6loE=;
	b=y0XdyXkcvEFgFETSSdTjqdtkZWwW0RcZRqyE41QlneWtQ5NvaRmDA7THxLv3WnT1fQ0j
	 eWQUAze6yGXW2XxhD+clXX3I2e8iNAzbZvGJgHOT1oFVbqm2pW+yJe/UO2eYvuYOZbEmr
	 +TmDAe41cMwVYVjX9QBi9+8BuxEWoEzFSkao7DOHVDEmtvg0FhRmZ609Ut0hB/YsC66Eg
	 3MWCufQk6PtPjNIqr6baqyJ2WiQJ0YODjEYvV7n3kNwdtOKBfaybLUQC8fn5sbWLKyivY
	 cdnd+rxhHh1/1roP+ulQYJ+iQMnVMEC4lSMTgItVM12To2T6R1KNf6edmE1GooJrS+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=6oaad7tdgnewhokglqodxdfdxy.protonmail2 header.b=ybXv6ALS;
	arc=none smtp.remote-ip=185.70.43.103
Received: from mail-43103.protonmail.ch (mail-43103.protonmail.ch [185.70.43.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D72B606A32C
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 23:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D72B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=6oaad7tdgnewhokglqodxdfdxy.protonmail2 header.b=ybXv6ALS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=6oaad7tdgnewhokglqodxdfdxy.protonmail2; t=1796255822;
	x=1796515022; bh=pA1QG+6WL+GuymUPC4hFvjUvQdKT1+9e6QMrW2n6loE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ybXv6ALS7F96rWvAa6tTFi7HQteLj0G1O06LH7P0u4gVMWQiuZaPPyvFCwsveXZzX
	 kYx8U/D/R6cyvKJstOVkr1Zu/ECl5NbP5kQxSyqREuxoAJcNZhYUZf4xBqT4776CRu
	 h2QiVWjD3SJrSKodbi9kSH6Kftz1tWiMh+jmMXFmE+Q9BApecwl1ic/7ddfhg+bO5p
	 qiPrHCPWydI2/tCnRuVpaag5ooNUxX7M2EALhdLHaA1BxgqqRODBgQzdJKL9XMDYqq
	 ahJyTrfPa0xqgRn4JVPO4wGDOoTRt1+5QreUD+NreT5vleX+Bb09T+OV5VtOiYGsUG
	 JHeh/limzKyKQ==
Date: Wed, 02 Dec 2026 23:56:58 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: marcel@holtmann.org, luiz.dentz@gmail.com
Subject: [RFC PATCH 2/2] Bluetooth: Add LE connection event length requests
Message-ID: <20261202235641.3242127-3-cochcoder@proton.me>
In-Reply-To: <20261202235641.3242127-1-cochcoder@proton.me>
References: <20261202235641.3242127-1-cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: 14494518248692e1a5edb4651b800bdfb5b082b1
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Allow connected Central LE sockets to request advisory connection
event length hints without replacing the live interval, latency or timeout.
Keep the request on the shared connection and preserve it in later updates.

Expose queued or executing work as -EINPROGRESS in an optional extended
getter. Report the final error without clearing a newer pending request.
Four-byte reads return the requested hint prefix. HCI completion confirms
the procedure outcome, not reserved airtime.

AI assistance: Codex (GPT-6).

Signed-off-by: Kyle Pepper <cochcoder@proton.me>
---
Base: bluetooth-next 7a1a7a5baa1e0f84d0568fc999421ee7dcbccaf5.
This is a first public kernel CE RFC; local candidate numbers are not
previous public versions. No kernel CE Message-ID is verified.

BlueZ companion, already archived:
https://lore.kernel.org/linux-bluetooth/20261202160403.226082-1-cochcoder@p=
roton.me/

Offline validation: four W=3D1 objects; GCC/Clang source-extracted LE dispa=
tch
and CE queue tests; getter lengths 0..16 and baseline/negative controls.
The exact source has no hardware, PTS or running-kernel lockdep result.
Older integrated N8/MT7922 trials do not establish general controller suppo=
rt.

diff --git a/include/net/bluetooth/bluetooth.h b/include/net/bluetooth/blue=
tooth.h
--- a/include/net/bluetooth/bluetooth.h
+++ b/include/net/bluetooth/bluetooth.h
@@ -358,6 +358,19 @@
=20
 #define BT_SCM_PKT_SEQNUM=090x05
=20
+#define BT_LE_CONN_EVENT_LEN=0923
+/* Connection-wide advisory hints in 0.625 ms units; zero is unspecified. =
*/
+struct bt_le_conn_event_len {
+=09__u16 min;
+=09__u16 max;
+};
+
+struct bt_le_conn_event_len_state {
+=09struct bt_le_conn_event_len request;
+=09/* Zero, -EINPROGRESS, or the last completed request's negative errno. =
*/
+=09__s32 status;
+};
+
 __printf(1, 2)
 void bt_info(const char *fmt, ...);
 __printf(1, 2)
diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_c=
ore.h
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -786,6 +786,10 @@
 =09__u16=09=09le_conn_interval;
 =09__u16=09=09le_conn_latency;
 =09__u16=09=09le_supv_timeout;
+=09__u16=09=09le_min_ce_len;
+=09__u16=09=09le_max_ce_len;
+=09unsigned int=09le_ce_pending;
+=09int=09=09le_ce_status;
 =09__u16=09=09le_rate_interval;
 =09__u16=09=09le_subrate;
 =09__u16=09=09le_rate_latency;
@@ -2493,6 +2497,7 @@
=20
 u32 hci_conn_get_phy(struct hci_conn *conn);
 int hci_conn_set_phy(struct hci_conn *conn, u32 phys);
+int hci_conn_set_le_event_len(struct hci_conn *conn, u16 min, u16 max);
=20
 /* ----- HCI Sockets ----- */
 void hci_send_to_sock(struct hci_dev *hdev, struct sk_buff *skb);
diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -536,8 +536,8 @@
 =09cp.conn_interval_max=09=3D cpu_to_le16(d->max);
 =09cp.conn_latency=09=09=3D cpu_to_le16(d->latency);
 =09cp.supervision_timeout=09=3D cpu_to_le16(d->to_multiplier);
-=09cp.min_ce_len=09=09=3D cpu_to_le16(0x0000);
-=09cp.max_ce_len=09=09=3D cpu_to_le16(0x0000);
+=09cp.min_ce_len=09=09=3D cpu_to_le16(conn->le_min_ce_len);
+=09cp.max_ce_len=09=09=3D cpu_to_le16(conn->le_max_ce_len);
 =09timeout=09=09=09=3D conn->conn_timeout;
=20
 =09hci_dev_unlock(hdev);
@@ -602,6 +602,96 @@
 =09=09hci_conn_put(conn);
 =09=09kfree(d);
 =09}
+}
+
+static int le_conn_event_len_sync(struct hci_dev *hdev, void *data)
+{
+=09struct hci_conn *conn =3D data;
+=09struct hci_cp_le_conn_update cp =3D {};
+=09u16 timeout;
+
+=09hci_dev_lock(hdev);
+
+=09if (!hci_conn_valid(hdev, conn) || conn->state !=3D BT_CONNECTED) {
+=09=09hci_dev_unlock(hdev);
+=09=09return -ENOTCONN;
+=09}
+
+=09/* Change only the local hints, preserving the live link parameters. */
+=09cp.handle =3D cpu_to_le16(conn->handle);
+=09cp.conn_interval_min =3D cpu_to_le16(conn->le_conn_interval);
+=09cp.conn_interval_max =3D cpu_to_le16(conn->le_conn_interval);
+=09cp.conn_latency =3D cpu_to_le16(conn->le_conn_latency);
+=09cp.supervision_timeout =3D cpu_to_le16(conn->le_supv_timeout);
+=09cp.min_ce_len =3D cpu_to_le16(conn->le_min_ce_len);
+=09cp.max_ce_len =3D cpu_to_le16(conn->le_max_ce_len);
+=09timeout =3D conn->conn_timeout;
+
+=09hci_dev_unlock(hdev);
+
+=09return __hci_cmd_sync_status_sk(hdev, HCI_OP_LE_CONN_UPDATE,
+=09=09=09=09       sizeof(cp), &cp,
+=09=09=09=09       HCI_EV_LE_CONN_UPDATE_COMPLETE,
+=09=09=09=09       timeout, NULL);
+}
+
+static void le_conn_event_len_complete(struct hci_dev *hdev, void *data,
+=09=09=09=09       int err)
+{
+=09struct hci_conn *conn =3D data;
+
+=09hci_dev_lock(hdev);
+=09/* An older completion must not mark a newer queued request ready. */
+=09if (!--conn->le_ce_pending)
+=09=09conn->le_ce_status =3D err > 0 ? -bt_to_errno(err) : err;
+=09hci_dev_unlock(hdev);
+
+=09if (err)
+=09=09bt_dev_dbg(hdev, "LE connection event length request failed (%d)",
+=09=09=09   err);
+
+=09hci_conn_put(conn);
+}
+
+/* Device must be locked. The values describe the local request, not airti=
me. */
+int hci_conn_set_le_event_len(struct hci_conn *conn, u16 min, u16 max)
+{
+=09struct hci_dev *hdev =3D conn->hdev;
+=09u16 old_min, old_max;
+=09int err;
+
+=09if (conn->type !=3D LE_LINK || conn->role !=3D HCI_ROLE_MASTER)
+=09=09return -EOPNOTSUPP;
+
+=09if (!hci_conn_valid(hdev, conn) || conn->state !=3D BT_CONNECTED)
+=09=09return -ENOTCONN;
+
+=09if (min > max)
+=09=09return -EINVAL;
+
+=09old_min =3D conn->le_min_ce_len;
+=09old_max =3D conn->le_max_ce_len;
+=09conn->le_min_ce_len =3D min;
+=09conn->le_max_ce_len =3D max;
+
+=09/* Queued work reads the latest request under the device lock. */
+=09if (hci_cmd_sync_lookup_entry(hdev, le_conn_event_len_sync, conn,
+=09=09=09=09      le_conn_event_len_complete))
+=09=09return 0;
+
+=09err =3D hci_cmd_sync_queue(hdev, le_conn_event_len_sync,
+=09=09=09=09 hci_conn_get(conn),
+=09=09=09=09 le_conn_event_len_complete);
+=09if (err) {
+=09=09conn->le_min_ce_len =3D old_min;
+=09=09conn->le_max_ce_len =3D old_max;
+=09=09hci_conn_put(conn);
+=09} else {
+=09=09conn->le_ce_pending++;
+=09=09conn->le_ce_status =3D -EINPROGRESS;
+=09}
+
+=09return err;
 }
=20
 /* Device _must_ be locked */
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -7640,8 +7640,8 @@
 =09cp.interval_max =3D ev->interval_max;
 =09cp.latency =3D ev->latency;
 =09cp.timeout =3D ev->timeout;
-=09cp.min_ce_len =3D 0;
-=09cp.max_ce_len =3D 0;
+=09cp.min_ce_len =3D cpu_to_le16(hcon->le_min_ce_len);
+=09cp.max_ce_len =3D cpu_to_le16(hcon->le_max_ce_len);
=20
 =09hci_send_cmd(hdev, HCI_OP_LE_CONN_PARAM_REQ_REPLY, sizeof(cp), &cp);
=20
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -8188,14 +8188,23 @@
 {
 =09struct hci_cp_le_conn_update cp;
=20
+=09hci_dev_lock(hdev);
+
+=09if (!hci_conn_valid(hdev, conn) || conn->state !=3D BT_CONNECTED) {
+=09=09hci_dev_unlock(hdev);
+=09=09return -ENOTCONN;
+=09}
+
 =09memset(&cp, 0, sizeof(cp));
 =09cp.handle=09=09=3D cpu_to_le16(conn->handle);
 =09cp.conn_interval_min=09=3D cpu_to_le16(params->conn_min_interval);
 =09cp.conn_interval_max=09=3D cpu_to_le16(params->conn_max_interval);
 =09cp.conn_latency=09=09=3D cpu_to_le16(params->conn_latency);
 =09cp.supervision_timeout=09=3D cpu_to_le16(params->supervision_timeout);
-=09cp.min_ce_len=09=09=3D cpu_to_le16(0x0000);
-=09cp.max_ce_len=09=09=3D cpu_to_le16(0x0000);
+=09cp.min_ce_len=09=09=3D cpu_to_le16(conn->le_min_ce_len);
+=09cp.max_ce_len=09=09=3D cpu_to_le16(conn->le_max_ce_len);
+
+=09hci_dev_unlock(hdev);
=20
 =09return __hci_cmd_sync_status(hdev, HCI_OP_LE_CONN_UPDATE,
 =09=09=09=09     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
diff --git a/net/bluetooth/l2cap_sock.c b/net/bluetooth/l2cap_sock.c
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -591,6 +591,50 @@
 =09return err;
 }
=20
+static int l2cap_sock_conn_event_len(struct sock *sk,
+=09=09=09=09     struct bt_le_conn_event_len *len, int *status, bool set)
+{
+=09struct l2cap_chan *chan =3D l2cap_pi(sk)->chan;
+=09struct l2cap_conn *conn;
+=09bool have_conn;
+=09int err =3D 0;
+
+=09l2cap_chan_lock(chan);
+=09conn =3D l2cap_chan_conn(chan);
+=09if (!conn) {
+=09=09l2cap_chan_unlock(chan);
+=09=09return -ENOTCONN;
+=09}
+=09l2cap_conn_get(conn);
+=09l2cap_chan_unlock(chan);
+
+=09/* Match the device -> connection -> channel -> socket lock order. */
+=09hci_dev_lock(conn->hcon->hdev);
+=09have_conn =3D l2cap_chan_lock_conn(chan);
+=09lock_sock(sk);
+
+=09if (l2cap_chan_conn(chan) !=3D conn || sk->sk_state !=3D BT_CONNECTED |=
|
+=09    !hci_conn_valid(conn->hcon->hdev, conn->hcon) ||
+=09    conn->hcon->state !=3D BT_CONNECTED) {
+=09=09err =3D -ENOTCONN;
+=09} else if (conn->hcon->type !=3D LE_LINK) {
+=09=09err =3D -EOPNOTSUPP;
+=09} else if (set) {
+=09=09err =3D hci_conn_set_le_event_len(conn->hcon, len->min, len->max);
+=09} else {
+=09=09len->min =3D conn->hcon->le_min_ce_len;
+=09=09len->max =3D conn->hcon->le_max_ce_len;
+=09=09*status =3D conn->hcon->le_ce_status;
+=09}
+
+=09release_sock(sk);
+=09l2cap_chan_unlock_conn(chan, have_conn);
+=09hci_dev_unlock(conn->hcon->hdev);
+=09l2cap_conn_put(conn);
+
+=09return err;
+}
+
 static int l2cap_sock_getsockopt(struct socket *sock, int level, int optna=
me,
 =09=09=09=09 sockopt_t *sopt)
 {
@@ -613,6 +657,21 @@
 =09=09return -ENOPROTOOPT;
=20
 =09len =3D sopt->optlen;
+=09if (optname =3D=3D BT_LE_CONN_EVENT_LEN) {
+=09=09struct bt_le_conn_event_len_state event_len;
+
+=09=09err =3D l2cap_sock_conn_event_len(sk, &event_len.request,
+=09=09=09=09=09=09&event_len.status, false);
+=09=09if (err)
+=09=09=09return err;
+
+=09=09len =3D min_t(size_t, len, sizeof(event_len));
+=09=09if (copy_to_iter(&event_len, len, &sopt->iter_out) !=3D len)
+=09=09=09return -EFAULT;
+
+=09=09sopt->optlen =3D len;
+=09=09return 0;
+=09}
=20
 =09l2cap_chan_lock(chan);
 =09lock_sock(sk);
@@ -958,6 +1017,20 @@
=20
 =09if (level !=3D SOL_BLUETOOTH)
 =09=09return -ENOPROTOOPT;
+
+=09if (optname =3D=3D BT_LE_CONN_EVENT_LEN) {
+=09=09struct bt_le_conn_event_len event_len;
+
+=09=09if (optlen !=3D sizeof(event_len))
+=09=09=09return -EINVAL;
+
+=09=09err =3D copy_safe_from_sockptr(&event_len, sizeof(event_len),
+=09=09=09=09=09     optval, optlen);
+=09=09if (err)
+=09=09=09return err;
+
+=09=09return l2cap_sock_conn_event_len(sk, &event_len, NULL, true);
+=09}
=20
 =09l2cap_chan_lock(chan);
 =09lock_sock(sk);

