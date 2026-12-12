Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055709;
	b=pqcMefxKWdi5ADaq6xUseWKKO3RiBhZmBFIbwxtNnoLguRb4BuviNskZvCppP6P+WE56
	 D0ly+azJTyl82HkU9Pvd1n3uxiGmfg0KPh4bzmQl+Vm2c1Dm035MMxB1N/Q07GJIeW9MF
	 bjcGJa0p8QQUdWCtBdx+XDepUlHjtyQIgB6H7WB+6ZHDcoYBnLD9i+WwIpr0doDPvJIjM
	 2TI9Sk1L0tWD5Lx+WTopJYDybmYmcE4umz8NCD/rL/8SLPdjcgc2CFNCs1qJToKXzcq0b
	 /XZ77Id7EiKf6JB3rGrDp0C0aEqp7txtDMPWWgc6E18gr9lkczkHylYCGf4Tej9W+7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055709;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=yrsX0UxUJ8GcI8azTKEQE0uh4nA9tcVEXsfSnvI+V6A=;
	b=RPpScAw12lGcMQOwOVvQdWJUdFO+T7eb3ujT/E3jY3LkXkuf6pC5WRMB2r2UY2d4h94e
	 qmO6ynH7zS5GRuXKQkjsDKCQt4dRP6xDWGR0lxFBJENd8EaEOfAYnLKYsn7INVTlvz04g
	 ajw5vSUJ4P+hHLlYDVYNujgWYcTufMmrPzc/KxQdjTneAE8loNQPBOwTkaQCrxyY9B7rx
	 AaUTsltlInQg8/c01NpU7UmnJnZQcbYvLnIyFUy2PpsMb9mr804O02yteT8miFMSBzyUR
	 RY2FPjLKNpPzGYrncg7gbNQ6cpIQfBfCmIzVkF3zaKp6LCovtapihnUe20wsqcAA13w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=qxn5el6uznhkzej2zx4vjxrfqq.protonmail2 header.b=AEOMkXSV;
	arc=none smtp.remote-ip=79.135.106.118
Received: from mail-106118.protonmail.ch (mail-106118.protonmail.ch [79.135.106.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9198606A31D;
	Sat, 12 Dec 2026 06:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9198606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=qxn5el6uznhkzej2zx4vjxrfqq.protonmail2 header.b=AEOMkXSV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=qxn5el6uznhkzej2zx4vjxrfqq.protonmail2; t=1797055706;
	x=1797314906; bh=yrsX0UxUJ8GcI8azTKEQE0uh4nA9tcVEXsfSnvI+V6A=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=AEOMkXSVcdl8gGMYOtdOYRRdHQYub1yi70HhQgXQeO/6GCYLhwLfJpYInYuRQYFuH
	 4Ml/piJb3MMRdn4cWvZ2y4VXh4HwGfGqheVIO0LmxvMcnLbTdhlXnnjY93V58Y95NR
	 gAQK0pE4jhGrE2hZSX285kMFBUNRjrPYYgO5jz1/B0TZf3DDuccGHFc1daS0uQini0
	 lKWq5h1yGF8VY57fs3Df/bf+g20T0dMw6WTXHumY8yv3FqNGaVMb0oB0cOjZZ/cTMr
	 QseTprO12TkVfPkQqwHsBqWWXBjt8EW45A9JUJFC91pDZbFIfk/9LgHCNKzIwkMc4H
	 hYtxmM7cU4pmg==
Date: Sat, 12 Dec 2026 06:08:19 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Andrea Mastellone <artu72@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, linux-kernel@vger.kernel.org
Subject: [RFC PATCH v7 2/2] Bluetooth: Prefer a temporary interval in peer LE updates
Message-ID: <20261212060727.195676-3-cochcoder@proton.me>
In-Reply-To: <20261212060727.195676-1-cochcoder@proton.me>
References: <20261210215230.929887-1-cochcoder@proton.me> <20261212060727.195676-1-cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: 6733589fd3cd27ee7b2b9c996f14ec9695ad308c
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

Andrea Mastellone observed that an AX210 returned a keyboard link to
22.5 ms after the keyboard requested 20=E2=80=9325 ms. That choice disrupte=
d
two ASHA streams on 20 ms links, even with CE length hints. Selecting
20 ms for the keyboard would have satisfied the peer's request.

Add Set LE Interval Preference (0x005e) for one connected central LE
link. The payload is an MGMT address followed by a little-endian
interval in 1.25 ms units and a little-endian lifetime in seconds.
Command Complete echoes the address. Writing zero for both values
clears the preference. Disconnect and expiry also end its effect.

Apply the preference to accepted L2CAP and Link Layer peer updates if
it is inside the requested range. Narrow only the HCI command's
interval bounds. Preserve the peer's original bounds in stored
connection parameters and MGMT events. Userspace chooses the link and
interval. Setting a preference does not update the link immediately.

Codex drafted the implementation, source fixtures and changelog from
the report of the keyboard renegotiation and coexistence results.

AI assistance: gpt-6.2-sol

Signed-off-by: Kyle Pepper <cochcoder@proton.me>
---
 include/net/bluetooth/hci_core.h |  5 ++++
 include/net/bluetooth/mgmt.h     |  8 +++++++
 net/bluetooth/hci_conn.c         | 31 +++++++++++++++++++++---
 net/bluetooth/hci_event.c        |  7 +++---
 net/bluetooth/mgmt.c             | 41 ++++++++++++++++++++++++++++++++
 5 files changed, 86 insertions(+), 6 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_c=
ore.h
index b8156b3..c89b4a1 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -786,6 +786,8 @@ struct hci_conn {
 =09__u16=09=09le_conn_min_interval;
 =09__u16=09=09le_conn_max_interval;
 =09__u16=09=09le_conn_interval;
+=09__u16=09=09le_conn_interval_pref;
+=09ktime_t=09=09le_conn_interval_pref_until;
 =09__u16=09=09le_conn_latency;
 =09__u16=09=09le_supv_timeout;
 =09__u16=09=09le_rate_interval;
@@ -1954,6 +1956,9 @@ int hci_bdaddr_list_del_with_irk(struct list_head *li=
st, bdaddr_t *bdaddr,
 =09=09=09=09 u8 type);
 void hci_bdaddr_list_clear(struct list_head *list);
=20
+void hci_conn_set_interval_pref(struct hci_conn *conn, u16 interval, u16 s=
econds);
+u16 hci_conn_interval_pref(struct hci_conn *conn, u16 min, u16 max);
+
 struct hci_ce_len hci_conn_get_ce_len(struct hci_conn *conn);
 int hci_ce_len_set(struct hci_dev *hdev, bdaddr_t *addr, u8 addr_type,
 =09=09   struct hci_ce_len len);
diff --git a/include/net/bluetooth/mgmt.h b/include/net/bluetooth/mgmt.h
index 7552f89..651bf46 100644
--- a/include/net/bluetooth/mgmt.h
+++ b/include/net/bluetooth/mgmt.h
@@ -924,6 +924,14 @@ struct mgmt_rp_load_conn_event_len {
 =09struct mgmt_addr_info addr;
 } __packed;
=20
+#define MGMT_OP_SET_LE_INTERVAL_PREF=090x005E
+struct mgmt_cp_set_le_interval_pref {
+=09struct mgmt_addr_info addr;
+=09__le16 interval;
+=09__le16 seconds;
+} __packed;
+#define MGMT_SET_LE_INTERVAL_PREF_SIZE=0911
+
 #define MGMT_EV_CMD_COMPLETE=09=090x0001
 struct mgmt_ev_cmd_complete {
 =09__le16=09opcode;
diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index d2817a6..2d4322e 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -23,6 +23,7 @@
 /* Bluetooth HCI connection handling. */
=20
 #include <linux/export.h>
+#include <linux/timekeeping.h>
 #include <linux/debugfs.h>
 #include <linux/errqueue.h>
=20
@@ -509,6 +510,28 @@ struct le_conn_update_data {
 =09u16=09to_multiplier;
 };
=20
+void hci_conn_set_interval_pref(struct hci_conn *conn, u16 interval, u16 s=
econds)
+{
+=09lockdep_assert_held(&conn->hdev->lock);
+
+=09conn->le_conn_interval_pref =3D interval;
+=09conn->le_conn_interval_pref_until =3D
+=09=09ktime_add_ms(ktime_get_boottime(), (u64)seconds * MSEC_PER_SEC);
+}
+
+u16 hci_conn_interval_pref(struct hci_conn *conn, u16 min, u16 max)
+{
+=09u16 interval =3D conn->le_conn_interval_pref;
+
+=09lockdep_assert_held(&conn->hdev->lock);
+
+=09if (interval && interval >=3D min && interval <=3D max &&
+=09    ktime_before(ktime_get_boottime(), conn->le_conn_interval_pref_unti=
l))
+=09=09return interval;
+
+=09return 0;
+}
+
 static int le_conn_update_sync(struct hci_dev *hdev, void *data)
 {
 =09struct le_conn_update_data *d =3D data;
@@ -516,7 +539,7 @@ static int le_conn_update_sync(struct hci_dev *hdev, vo=
id *data)
 =09struct hci_conn_params *params;
 =09struct hci_cp_le_conn_update cp;
 =09struct hci_ce_len ce_len;
-=09u16 timeout;
+=09u16 preferred, timeout;
 =09u8 store_hint;
 =09int err;
=20
@@ -532,9 +555,11 @@ static int le_conn_update_sync(struct hci_dev *hdev, v=
oid *data)
 =09}
=20
 =09memset(&cp, 0, sizeof(cp));
+=09/* Keep the peer's original bounds for storage and MGMT reporting. */
+=09preferred =3D hci_conn_interval_pref(conn, d->min, d->max);
 =09cp.handle=09=09=3D cpu_to_le16(conn->handle);
-=09cp.conn_interval_min=09=3D cpu_to_le16(d->min);
-=09cp.conn_interval_max=09=3D cpu_to_le16(d->max);
+=09cp.conn_interval_min=09=3D cpu_to_le16(preferred ?: d->min);
+=09cp.conn_interval_max=09=3D cpu_to_le16(preferred ?: d->max);
 =09cp.conn_latency=09=09=3D cpu_to_le16(d->latency);
 =09cp.supervision_timeout=09=3D cpu_to_le16(d->to_multiplier);
 =09ce_len =3D hci_conn_get_ce_len(conn);
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 6bccf8b..8a0094e 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -7616,7 +7616,7 @@ static void hci_le_remote_conn_param_req_evt(struct h=
ci_dev *hdev, void *data,
 =09struct hci_cp_le_conn_param_req_reply cp;
 =09struct hci_ce_len ce_len;
 =09struct hci_conn *hcon;
-=09u16 handle, min, max, latency, timeout;
+=09u16 handle, min, max, latency, timeout, preferred =3D 0;
=20
 =09bt_dev_dbg(hdev, "handle 0x%4.4x", __le16_to_cpu(ev->handle));
=20
@@ -7665,11 +7665,12 @@ static void hci_le_remote_conn_param_req_evt(struct=
 hci_dev *hdev, void *data,
=20
 =09=09mgmt_new_conn_param(hdev, &hcon->dst, hcon->dst_type,
 =09=09=09=09    store_hint, min, max, latency, timeout);
+=09=09preferred =3D hci_conn_interval_pref(hcon, min, max);
 =09}
=20
 =09cp.handle =3D ev->handle;
-=09cp.interval_min =3D ev->interval_min;
-=09cp.interval_max =3D ev->interval_max;
+=09cp.interval_min =3D cpu_to_le16(preferred ?: min);
+=09cp.interval_max =3D cpu_to_le16(preferred ?: max);
 =09cp.latency =3D ev->latency;
 =09cp.timeout =3D ev->timeout;
 =09ce_len =3D hci_conn_get_ce_len(hcon);
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 3e87494..1f66439 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -131,6 +131,7 @@ static const u16 mgmt_commands[] =3D {
 =09MGMT_OP_MESH_SEND_CANCEL,
 =09MGMT_OP_HCI_CMD_SYNC,
 =09MGMT_OP_LOAD_CONN_EVENT_LEN,
+=09MGMT_OP_SET_LE_INTERVAL_PREF,
 };
=20
 static const u16 mgmt_events[] =3D {
@@ -8627,6 +8628,45 @@ complete:
 =09=09=09=09 status, &rp, sizeof(rp));
 }
=20
+static int set_le_interval_pref(struct sock *sk, struct hci_dev *hdev,
+=09=09=09=09void *data, u16 len)
+{
+=09struct mgmt_cp_set_le_interval_pref *cp =3D data;
+=09u16 interval =3D le16_to_cpu(cp->interval);
+=09u16 seconds =3D le16_to_cpu(cp->seconds);
+=09u8 status =3D MGMT_STATUS_INVALID_PARAMS;
+=09struct hci_conn *conn;
+
+=09if (!lmp_le_capable(hdev)) {
+=09=09status =3D MGMT_STATUS_NOT_SUPPORTED;
+=09=09goto complete;
+=09}
+
+=09if (cp->addr.type !=3D BDADDR_LE_PUBLIC && cp->addr.type !=3D BDADDR_LE=
_RANDOM)
+=09=09goto complete;
+
+=09if ((interval && (interval < 6 || interval > 3200 || !seconds)) ||
+=09    (!interval && seconds) || !bacmp(&cp->addr.bdaddr, BDADDR_ANY))
+=09=09goto complete;
+
+=09hci_dev_lock(hdev);
+=09conn =3D hci_conn_hash_lookup_le(hdev, &cp->addr.bdaddr,
+=09=09=09=09       le_addr_type(cp->addr.type));
+=09if (!conn || conn->state !=3D BT_CONNECTED) {
+=09=09status =3D MGMT_STATUS_NOT_CONNECTED;
+=09} else if (conn->role !=3D HCI_ROLE_MASTER) {
+=09=09status =3D MGMT_STATUS_NOT_SUPPORTED;
+=09} else {
+=09=09hci_conn_set_interval_pref(conn, interval, seconds);
+=09=09status =3D MGMT_STATUS_SUCCESS;
+=09}
+=09hci_dev_unlock(hdev);
+
+complete:
+=09return mgmt_cmd_complete(sk, hdev->id, MGMT_OP_SET_LE_INTERVAL_PREF,
+=09=09=09=09 status, &cp->addr, sizeof(cp->addr));
+}
+
 static int set_external_config(struct sock *sk, struct hci_dev *hdev,
 =09=09=09       void *data, u16 len)
 {
@@ -10096,6 +10136,7 @@ static const struct hci_mgmt_handler mgmt_handlers[=
] =3D {
 =09{ load_conn_subrate,       MGMT_LOAD_CONN_SUBRATE_SIZE,
 =09=09=09=09=09=09HCI_MGMT_VAR_LEN },
 =09{ load_conn_event_len,     MGMT_LOAD_CONN_EVENT_LEN_SIZE },
+=09{ set_le_interval_pref,    MGMT_SET_LE_INTERVAL_PREF_SIZE },
 };
=20
 void mgmt_index_added(struct hci_dev *hdev)

