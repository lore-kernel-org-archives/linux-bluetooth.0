Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939614;
	b=smhmEx6wo+iSiRLNEKinv67ZCEKIIsEn6NM4fZlp8iM/G1GbqCrdh6P4ac5QFavCmEWl
	 JP7PRM9VtzbgSKlfyI/39ntwDHtvv959RbgeQLYRGi5UoK12hHZYOVb4pycN04ziVeTaG
	 f3koO2e73GJT7kj1YF2Up9GCVjCz6xV2/v3JGY6MB4vl9P4huyRwldUfK/ax+8oHBCdal
	 So3DUd/FuQb/0HeUk1zGq8yye7xkbYo/3jKHdBAfQ6ZZdtW69TYOKYjeXsJtKSTKP1vio
	 DFXG+LO4BsAps7rllNjMgcmvkqO8Ckw1IMkKiZ+PeyjG9OiIIgCn7sxGWrpUykvh0FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939614;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=bZkXE1T2QIhEiTv8Lm6T43WIfgVKkhSrQFkhMHJC1/w=;
	b=dWCXp6EXB7b1Dod9N6tm/FG1FFhGtStvMyqSfIL6TjiR6SC/pS9+T0EIrV3E3vDvb0Ua
	 EL9TcnPX7rULm1jdejImfy1g0PchvqmmeFj3UqzMpBJ4qmeSdnbAz8GL0okralLmdZLum
	 40kZu+f4cVZsQ+ly1VLU5KifK42V71IM8nONOCefPfbvI7S7N4RRmBshAD9wQJ+e9sRow
	 4UpTHK9I+h1vD49+qWVpzHIMecO/s+nv5c2ZbhPsvCyn3CtHbgkwvDSyeiMNkYvP0/dgO
	 7G8fj/bpjy0xaeG/Iwl8FOl6aowJrgPv26xpX2IIlgIJ3IajQNlHrhfjrRy46R3dMiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=nUdJ7Gfm;
	arc=none smtp.remote-ip=79.135.106.28
Received: from mail-10628.protonmail.ch (mail-10628.protonmail.ch [79.135.106.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C754D606A33C
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C754D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=nUdJ7Gfm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796939611; x=1797198811;
	bh=bZkXE1T2QIhEiTv8Lm6T43WIfgVKkhSrQFkhMHJC1/w=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=nUdJ7Gfm9+mYLql/Abkdc96l/zoLkN4cNDeDIlp0ECDrUkGSt3Pu9yP0XWQCU8zv8
	 qb6fxmyHjxQvAF6QJlD6JOF26oJcpR870neSypBXHYcEq6vUKMMuYP7REot0efqyD/
	 y53Pstlm7Uq2TmHJ8AxkJY7eJvxO5uEeAieDjnFEZRaVRyWJsFAyhpLZjwD7tEM0Y4
	 qk/3ozkPw75ianeITpZWqoVxRVfiB8/j5k4rFs5hG51L/mXBcJqOtjuhH/aNAGQ/zf
	 BFlzy2JtGgjZpsqiDyYDP1362risQZ7F5Muuhao0uwunRAEfUE/KKWvSbS13d266t7
	 i6zoOnuEQpu/g==
Date: Thu, 10 Dec 2026 21:53:24 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: luiz.dentz@gmail.com, marcel@holtmann.org, linux-kernel@vger.kernel.org, artu72@gmail.com, Kyle Pepper <cochcoder@proton.me>
Subject: [RFC PATCH v6 2/2] Bluetooth: Load per-peer LE connection event length hints
Message-ID: <20261210215230.929887-3-cochcoder@proton.me>
In-Reply-To: <20261210215230.929887-1-cochcoder@proton.me>
References: <20261210215230.929887-1-cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: 0a7f737c608e57c8adf97424747bda3f93c4c8bc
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

LE connection create and update commands can carry minimum and maximum
event length hints. ASHA userspace knows the stream interval and set
size early enough to provide a hint for the first update. Issuing a
second update just to add the hint can interrupt stream startup.

Add Load Connection Event Length as an identity-addressed store. Read
the stored values when building existing central Create Connection,
Connection Update and positive Remote Connection Parameter Request
Reply commands. Do not issue an update from the new MGMT command: HCI
Update Complete does not identify which request produced it, and a peer
reply should not have to wait behind a synchronous work item.

Keep these hints separate from auto-connect state and ordinary interval
parameters. Zero clears the hint. Remove Device and Unpair Device also
clear it. The Command Complete reply echoes the address and reports the
store result, not whether the controller used the hint.

Codex implemented the store, HCI input changes and tests from the review
feedback. This builds on CE RFC work assisted by gpt-6.1-sol.

AI assistance: gpt-6.2-sol

Signed-off-by: Kyle Pepper <cochcoder@proton.me>
---
Changes since v5:
- Make the MGMT command load-only. It no longer sends a synchronous LE
  Connection Update for a live link or waits for its completion.
- Read hints when building existing central create, update and positive
  peer reply commands. Keep peer replies on their regular HCI path.
- Store hints by peer identity separately from interval and auto-connect
  state. Clear them on a zero pair, removal, unpair or controller teardown.
- Echo the peer address and type in MGMT Command Complete. Leave hint
  sizing and any reapplication to userspace.

 include/net/bluetooth/hci_core.h |   12 +++++
 include/net/bluetooth/mgmt.h     |   12 +++++
 net/bluetooth/hci_conn.c         |    6 ++
 net/bluetooth/hci_core.c         |   96 ++++++++++++++++++++++++++++++++++=
++++
 net/bluetooth/hci_event.c        |    6 ++
 net/bluetooth/hci_sync.c         |   35 +++++++++-----
 net/bluetooth/mgmt.c             |   53 +++++++++++++++++----
 7 files changed, 195 insertions(+), 25 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_c=
ore.h
index a5a759e8f..55cd0b9aa 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -584,6 +584,7 @@ struct hci_dev {
 =09struct list_head=09le_accept_list;
 =09struct list_head=09le_resolv_list;
 =09struct list_head=09le_conn_params;
+=09struct list_head=09le_ce_lengths;
 =09struct list_head=09pend_le_conns;
 =09struct list_head=09pend_le_reports;
 =09struct list_head=09blocked_keys;
@@ -873,6 +874,11 @@ struct hci_chan {
 =09__u8=09=09state;
 };
=20
+struct hci_ce_len {
+=09__le16 min;
+=09__le16 max;
+};
+
 struct hci_conn_params {
 =09struct list_head list;
 =09struct list_head action;
@@ -1948,6 +1954,12 @@ int hci_bdaddr_list_del_with_irk(struct list_head *l=
ist, bdaddr_t *bdaddr,
 =09=09=09=09 u8 type);
 void hci_bdaddr_list_clear(struct list_head *list);
=20
+struct hci_ce_len hci_conn_get_ce_len(struct hci_conn *conn);
+int hci_ce_len_set(struct hci_dev *hdev, bdaddr_t *addr, u8 addr_type,
+=09=09   struct hci_ce_len len);
+bool hci_ce_len_del(struct hci_dev *hdev, bdaddr_t *addr, u8 addr_type);
+void hci_ce_len_clear(struct hci_dev *hdev);
+
 struct hci_conn_params *hci_conn_params_lookup(struct hci_dev *hdev,
 =09=09=09=09=09       bdaddr_t *addr, u8 addr_type);
 struct hci_conn_params *hci_conn_params_add(struct hci_dev *hdev,
diff --git a/include/net/bluetooth/mgmt.h b/include/net/bluetooth/mgmt.h
index 17bdd6345..7552f8975 100644
--- a/include/net/bluetooth/mgmt.h
+++ b/include/net/bluetooth/mgmt.h
@@ -912,6 +912,18 @@ struct mgmt_cp_load_conn_subrate {
 } __packed;
 #define MGMT_LOAD_CONN_SUBRATE_SIZE=092
=20
+#define MGMT_OP_LOAD_CONN_EVENT_LEN=090x005D
+struct mgmt_cp_load_conn_event_len {
+=09struct mgmt_addr_info addr;
+=09__le16 min_ce_len;
+=09__le16 max_ce_len;
+} __packed;
+#define MGMT_LOAD_CONN_EVENT_LEN_SIZE=0911
+
+struct mgmt_rp_load_conn_event_len {
+=09struct mgmt_addr_info addr;
+} __packed;
+
 #define MGMT_EV_CMD_COMPLETE=09=090x0001
 struct mgmt_ev_cmd_complete {
 =09__le16=09opcode;
diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index efeeb7858..d2817a648 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -515,6 +515,7 @@ static int le_conn_update_sync(struct hci_dev *hdev, vo=
id *data)
 =09struct hci_conn *conn =3D d->conn;
 =09struct hci_conn_params *params;
 =09struct hci_cp_le_conn_update cp;
+=09struct hci_ce_len ce_len;
 =09u16 timeout;
 =09u8 store_hint;
 =09int err;
@@ -536,8 +537,9 @@ static int le_conn_update_sync(struct hci_dev *hdev, vo=
id *data)
 =09cp.conn_interval_max=09=3D cpu_to_le16(d->max);
 =09cp.conn_latency=09=09=3D cpu_to_le16(d->latency);
 =09cp.supervision_timeout=09=3D cpu_to_le16(d->to_multiplier);
-=09cp.min_ce_len=09=09=3D cpu_to_le16(0x0000);
-=09cp.max_ce_len=09=09=3D cpu_to_le16(0x0000);
+=09ce_len =3D hci_conn_get_ce_len(conn);
+=09cp.min_ce_len=09=09=3D ce_len.min;
+=09cp.max_ce_len=09=09=3D ce_len.max;
 =09timeout=09=09=09=3D conn->conn_timeout;
=20
 =09hci_dev_unlock(hdev);
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9a..aafbb1831 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -2500,6 +2500,100 @@ void hci_conn_params_clear_disabled(struct hci_dev =
*hdev)
 }
=20
 /* This function requires the caller holds hdev->lock */
+struct hci_peer_ce_len {
+=09struct list_head list;
+=09bdaddr_t addr;
+=09u8 addr_type;
+=09struct hci_ce_len len;
+};
+
+static struct hci_peer_ce_len *hci_ce_len_lookup(struct hci_dev *hdev,
+=09=09=09=09=09=09 bdaddr_t *addr, u8 addr_type)
+{
+=09struct hci_peer_ce_len *peer;
+
+=09lockdep_assert_held(&hdev->lock);
+=09list_for_each_entry(peer, &hdev->le_ce_lengths, list) {
+=09=09if (peer->addr_type =3D=3D addr_type && !bacmp(&peer->addr, addr))
+=09=09=09return peer;
+=09}
+
+=09return NULL;
+}
+
+struct hci_ce_len hci_conn_get_ce_len(struct hci_conn *conn)
+{
+=09struct hci_dev *hdev =3D conn->hdev;
+=09struct hci_peer_ce_len *peer;
+=09struct hci_ce_len len =3D {};
+=09struct smp_irk *irk;
+
+=09lockdep_assert_held(&hdev->lock);
+=09if (conn->role !=3D HCI_ROLE_MASTER || list_empty(&hdev->le_ce_lengths)=
)
+=09=09return len;
+
+=09peer =3D hci_ce_len_lookup(hdev, &conn->dst, conn->dst_type);
+=09if (peer)
+=09=09return peer->len;
+
+=09rcu_read_lock();
+=09irk =3D hci_get_irk(hdev, &conn->dst, conn->dst_type);
+=09if (irk)
+=09=09peer =3D hci_ce_len_lookup(hdev, &irk->bdaddr, irk->addr_type);
+=09if (peer)
+=09=09len =3D peer->len;
+=09rcu_read_unlock();
+
+=09return len;
+}
+
+int hci_ce_len_set(struct hci_dev *hdev, bdaddr_t *addr, u8 addr_type,
+=09=09   struct hci_ce_len len)
+{
+=09struct hci_peer_ce_len *peer;
+
+=09if (!len.min && !len.max) {
+=09=09hci_ce_len_del(hdev, addr, addr_type);
+=09=09return 0;
+=09}
+
+=09peer =3D hci_ce_len_lookup(hdev, addr, addr_type);
+=09if (!peer) {
+=09=09peer =3D kmalloc_obj(*peer);
+=09=09if (!peer)
+=09=09=09return -ENOMEM;
+=09=09bacpy(&peer->addr, addr);
+=09=09peer->addr_type =3D addr_type;
+=09=09list_add_tail(&peer->list, &hdev->le_ce_lengths);
+=09}
+=09peer->len =3D len;
+
+=09return 0;
+}
+
+bool hci_ce_len_del(struct hci_dev *hdev, bdaddr_t *addr, u8 addr_type)
+{
+=09struct hci_peer_ce_len *peer =3D hci_ce_len_lookup(hdev, addr, addr_typ=
e);
+
+=09if (!peer)
+=09=09return false;
+
+=09list_del(&peer->list);
+=09kfree(peer);
+=09return true;
+}
+
+void hci_ce_len_clear(struct hci_dev *hdev)
+{
+=09struct hci_peer_ce_len *peer, *tmp;
+
+=09lockdep_assert_held(&hdev->lock);
+=09list_for_each_entry_safe(peer, tmp, &hdev->le_ce_lengths, list) {
+=09=09list_del(&peer->list);
+=09=09kfree(peer);
+=09}
+}
+
 static void hci_conn_params_clear_all(struct hci_dev *hdev)
 {
 =09struct hci_conn_params *params, *tmp;
@@ -2692,6 +2786,7 @@ struct hci_dev *hci_alloc_dev_priv(int sizeof_priv)
 =09INIT_LIST_HEAD(&hdev->le_accept_list);
 =09INIT_LIST_HEAD(&hdev->le_resolv_list);
 =09INIT_LIST_HEAD(&hdev->le_conn_params);
+=09INIT_LIST_HEAD(&hdev->le_ce_lengths);
 =09INIT_LIST_HEAD(&hdev->pend_le_conns);
 =09INIT_LIST_HEAD(&hdev->pend_le_reports);
 =09INIT_LIST_HEAD(&hdev->conn_hash.list);
@@ -2925,6 +3020,7 @@ void hci_release_dev(struct hci_dev *hdev)
 =09hci_bdaddr_list_clear(&hdev->le_accept_list);
 =09hci_bdaddr_list_clear(&hdev->le_resolv_list);
 =09hci_conn_params_clear_all(hdev);
+=09hci_ce_len_clear(hdev);
 =09hci_discovery_filter_clear(hdev);
 =09hci_blocked_keys_clear(hdev);
 =09hci_codec_list_clear(&hdev->local_codecs);
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 98070f5e8..6bccf8b74 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -7614,6 +7614,7 @@ static void hci_le_remote_conn_param_req_evt(struct h=
ci_dev *hdev, void *data,
 {
 =09struct hci_ev_le_remote_conn_param_req *ev =3D data;
 =09struct hci_cp_le_conn_param_req_reply cp;
+=09struct hci_ce_len ce_len;
 =09struct hci_conn *hcon;
 =09u16 handle, min, max, latency, timeout;
=20
@@ -7671,8 +7672,9 @@ static void hci_le_remote_conn_param_req_evt(struct h=
ci_dev *hdev, void *data,
 =09cp.interval_max =3D ev->interval_max;
 =09cp.latency =3D ev->latency;
 =09cp.timeout =3D ev->timeout;
-=09cp.min_ce_len =3D 0;
-=09cp.max_ce_len =3D 0;
+=09ce_len =3D hci_conn_get_ce_len(hcon);
+=09cp.min_ce_len =3D ce_len.min;
+=09cp.max_ce_len =3D ce_len.max;
=20
 =09hci_send_cmd(hdev, HCI_OP_LE_CONN_PARAM_REQ_REPLY, sizeof(cp), &cp);
=20
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index ece4d8e44..aa1989c54 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -7533,7 +7533,8 @@ static int hci_le_directed_advertising_sync(struct hc=
i_dev *hdev,
 }
=20
 static void set_ext_conn_params(struct hci_conn *conn,
-=09=09=09=09struct hci_cp_le_ext_conn_param *p)
+=09=09=09=09struct hci_cp_le_ext_conn_param *p,
+=09=09=09=09struct hci_ce_len ce_len)
 {
 =09struct hci_dev *hdev =3D conn->hdev;
=20
@@ -7545,12 +7546,13 @@ static void set_ext_conn_params(struct hci_conn *co=
nn,
 =09p->conn_interval_max =3D cpu_to_le16(conn->le_conn_max_interval);
 =09p->conn_latency =3D cpu_to_le16(conn->le_conn_latency);
 =09p->supervision_timeout =3D cpu_to_le16(conn->le_supv_timeout);
-=09p->min_ce_len =3D cpu_to_le16(0x0000);
-=09p->max_ce_len =3D cpu_to_le16(0x0000);
+=09p->min_ce_len =3D ce_len.min;
+=09p->max_ce_len =3D ce_len.max;
 }
=20
 static int hci_le_ext_create_conn_sync(struct hci_dev *hdev,
-=09=09=09=09       struct hci_conn *conn, u8 own_addr_type)
+=09=09=09=09       struct hci_conn *conn, u8 own_addr_type,
+=09=09=09=09       struct hci_ce_len ce_len)
 {
 =09struct hci_cp_le_ext_create_conn *cp;
 =09struct hci_cp_le_ext_conn_param *p;
@@ -7571,7 +7573,7 @@ static int hci_le_ext_create_conn_sync(struct hci_dev=
 *hdev,
 =09if (scan_1m(hdev) && (conn->le_adv_phy =3D=3D HCI_ADV_PHY_1M ||
 =09=09=09      conn->le_adv_sec_phy =3D=3D HCI_ADV_PHY_1M)) {
 =09=09cp->phys |=3D LE_SCAN_PHY_1M;
-=09=09set_ext_conn_params(conn, p);
+=09=09set_ext_conn_params(conn, p, ce_len);
=20
 =09=09p++;
 =09=09plen +=3D sizeof(*p);
@@ -7580,7 +7582,7 @@ static int hci_le_ext_create_conn_sync(struct hci_dev=
 *hdev,
 =09if (scan_2m(hdev) && (conn->le_adv_phy =3D=3D HCI_ADV_PHY_2M ||
 =09=09=09      conn->le_adv_sec_phy =3D=3D HCI_ADV_PHY_2M)) {
 =09=09cp->phys |=3D LE_SCAN_PHY_2M;
-=09=09set_ext_conn_params(conn, p);
+=09=09set_ext_conn_params(conn, p, ce_len);
=20
 =09=09p++;
 =09=09plen +=3D sizeof(*p);
@@ -7589,7 +7591,7 @@ static int hci_le_ext_create_conn_sync(struct hci_dev=
 *hdev,
 =09if (scan_coded(hdev) && (conn->le_adv_phy =3D=3D HCI_ADV_PHY_CODED ||
 =09=09=09=09 conn->le_adv_sec_phy =3D=3D HCI_ADV_PHY_CODED)) {
 =09=09cp->phys |=3D LE_SCAN_PHY_CODED;
-=09=09set_ext_conn_params(conn, p);
+=09=09set_ext_conn_params(conn, p, ce_len);
=20
 =09=09plen +=3D sizeof(*p);
 =09}
@@ -7604,6 +7606,7 @@ static int hci_le_create_conn_sync(struct hci_dev *hd=
ev, void *data)
 {
 =09struct hci_cp_le_create_conn cp;
 =09struct hci_conn_params *params;
+=09struct hci_ce_len ce_len;
 =09u8 own_addr_type;
 =09int err;
 =09struct hci_conn *conn =3D data;
@@ -7680,6 +7683,10 @@ static int hci_le_create_conn_sync(struct hci_dev *h=
dev, void *data)
 =09if (err)
 =09=09goto done;
=20
+=09hci_dev_lock(hdev);
+=09ce_len =3D hci_conn_get_ce_len(conn);
+=09hci_dev_unlock(hdev);
+
 =09/* Mark create connection in flight so hci_cancel_connect_sync() can
 =09 * cancel it while blocking on the connection complete event.
 =09 */
@@ -7687,7 +7694,7 @@ static int hci_le_create_conn_sync(struct hci_dev *hd=
ev, void *data)
=20
 =09/* Send command LE Extended Create Connection if supported */
 =09if (use_ext_conn(hdev)) {
-=09=09err =3D hci_le_ext_create_conn_sync(hdev, conn, own_addr_type);
+=09=09err =3D hci_le_ext_create_conn_sync(hdev, conn, own_addr_type, ce_le=
n);
 =09=09goto done;
 =09}
=20
@@ -7703,8 +7710,8 @@ static int hci_le_create_conn_sync(struct hci_dev *hd=
ev, void *data)
 =09cp.conn_interval_max =3D cpu_to_le16(conn->le_conn_max_interval);
 =09cp.conn_latency =3D cpu_to_le16(conn->le_conn_latency);
 =09cp.supervision_timeout =3D cpu_to_le16(conn->le_supv_timeout);
-=09cp.min_ce_len =3D cpu_to_le16(0x0000);
-=09cp.max_ce_len =3D cpu_to_le16(0x0000);
+=09cp.min_ce_len =3D ce_len.min;
+=09cp.max_ce_len =3D ce_len.max;
=20
 =09/* BLUETOOTH CORE SPECIFICATION Version 5.3 | Vol 4, Part E page 2261:
 =09 *
@@ -8198,6 +8205,7 @@ int hci_le_conn_update_sync(struct hci_dev *hdev, str=
uct hci_conn *conn,
 =09=09=09    struct hci_conn_params *params)
 {
 =09struct hci_cp_le_conn_update cp;
+=09struct hci_ce_len ce_len;
=20
 =09memset(&cp, 0, sizeof(cp));
 =09cp.handle=09=09=3D cpu_to_le16(conn->handle);
@@ -8205,8 +8213,11 @@ int hci_le_conn_update_sync(struct hci_dev *hdev, st=
ruct hci_conn *conn,
 =09cp.conn_interval_max=09=3D cpu_to_le16(params->conn_max_interval);
 =09cp.conn_latency=09=09=3D cpu_to_le16(params->conn_latency);
 =09cp.supervision_timeout=09=3D cpu_to_le16(params->supervision_timeout);
-=09cp.min_ce_len=09=09=3D cpu_to_le16(0x0000);
-=09cp.max_ce_len=09=09=3D cpu_to_le16(0x0000);
+=09hci_dev_lock(hdev);
+=09ce_len =3D hci_conn_get_ce_len(conn);
+=09hci_dev_unlock(hdev);
+=09cp.min_ce_len=09=09=3D ce_len.min;
+=09cp.max_ce_len=09=09=3D ce_len.max;
=20
 =09return __hci_cmd_sync_status(hdev, HCI_OP_LE_CONN_UPDATE,
 =09=09=09=09     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 24bab42e2..c8873a0ab 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -130,6 +130,7 @@ static const u16 mgmt_commands[] =3D {
 =09MGMT_OP_MESH_SEND,
 =09MGMT_OP_MESH_SEND_CANCEL,
 =09MGMT_OP_HCI_CMD_SYNC,
+=09MGMT_OP_LOAD_CONN_EVENT_LEN,
 };
=20
 static const u16 mgmt_events[] =3D {
@@ -3408,6 +3409,7 @@ static int unpair_device(struct sock *sk, struct hci_=
dev *hdev, void *data,
 =09=09=09=09=09sizeof(rp));
 =09=09goto unlock;
 =09}
+=09hci_ce_len_del(hdev, &cp->addr.bdaddr, addr_type);
=20
 =09conn =3D hci_conn_hash_lookup_le(hdev, &cp->addr.bdaddr, addr_type);
 =09if (!conn) {
@@ -8251,16 +8253,13 @@ static int remove_device(struct sock *sk, struct hc=
i_dev *hdev,
=20
 =09=09params =3D hci_conn_params_lookup(hdev, &cp->addr.bdaddr,
 =09=09=09=09=09=09addr_type);
-=09=09if (!params) {
-=09=09=09err =3D mgmt_cmd_complete(sk, hdev->id,
-=09=09=09=09=09=09MGMT_OP_REMOVE_DEVICE,
-=09=09=09=09=09=09MGMT_STATUS_INVALID_PARAMS,
-=09=09=09=09=09=09&cp->addr, sizeof(cp->addr));
-=09=09=09goto unlock;
-=09=09}
-
-=09=09if (params->auto_connect =3D=3D HCI_AUTO_CONN_DISABLED ||
+=09=09if (!params || params->auto_connect =3D=3D HCI_AUTO_CONN_DISABLED ||
 =09=09    params->auto_connect =3D=3D HCI_AUTO_CONN_EXPLICIT) {
+=09=09=09if (hci_ce_len_del(hdev, &cp->addr.bdaddr, addr_type)) {
+=09=09=09=09device_removed(sk, hdev, &cp->addr.bdaddr,
+=09=09=09=09=09       cp->addr.type);
+=09=09=09=09goto complete;
+=09=09=09}
 =09=09=09err =3D mgmt_cmd_complete(sk, hdev->id,
 =09=09=09=09=09=09MGMT_OP_REMOVE_DEVICE,
 =09=09=09=09=09=09MGMT_STATUS_INVALID_PARAMS,
@@ -8268,6 +8267,7 @@ static int remove_device(struct sock *sk, struct hci_=
dev *hdev,
 =09=09=09goto unlock;
 =09=09}
=20
+=09=09hci_ce_len_del(hdev, &cp->addr.bdaddr, addr_type);
 =09=09hci_conn_params_free(params);
=20
 =09=09device_removed(sk, hdev, &cp->addr.bdaddr, cp->addr.type);
@@ -8302,6 +8302,7 @@ static int remove_device(struct sock *sk, struct hci_=
dev *hdev,
 =09=09=09hci_conn_params_free(p);
 =09=09}
=20
+=09=09hci_ce_len_clear(hdev);
 =09=09bt_dev_dbg(hdev, "All LE connection parameters were removed");
 =09}
=20
@@ -8590,6 +8591,39 @@ static int load_conn_subrate(struct sock *sk, struct=
 hci_dev *hdev, void *data,
 =09=09=09=09 NULL, 0);
 }
=20
+static int load_conn_event_len(struct sock *sk, struct hci_dev *hdev,
+=09=09=09       void *data, u16 len)
+{
+=09struct mgmt_cp_load_conn_event_len *cp =3D data;
+=09struct mgmt_rp_load_conn_event_len rp =3D { .addr =3D cp->addr };
+=09struct hci_ce_len ce_len =3D { .min =3D cp->min_ce_len, .max =3D cp->ma=
x_ce_len };
+=09u8 status =3D MGMT_STATUS_INVALID_PARAMS;
+=09u8 type;
+=09int err;
+
+=09if (!lmp_le_capable(hdev)) {
+=09=09status =3D MGMT_STATUS_NOT_SUPPORTED;
+=09=09goto complete;
+=09}
+
+=09if (cp->addr.type !=3D BDADDR_LE_PUBLIC && cp->addr.type !=3D BDADDR_LE=
_RANDOM)
+=09=09goto complete;
+=09type =3D le_addr_type(cp->addr.type);
+=09if (!bacmp(&cp->addr.bdaddr, BDADDR_ANY) ||
+=09    !hci_is_identity_address(&cp->addr.bdaddr, type) ||
+=09    le16_to_cpu(ce_len.min) > le16_to_cpu(ce_len.max))
+=09=09goto complete;
+
+=09hci_dev_lock(hdev);
+=09err =3D hci_ce_len_set(hdev, &cp->addr.bdaddr, type, ce_len);
+=09hci_dev_unlock(hdev);
+=09status =3D mgmt_status(err);
+
+complete:
+=09return mgmt_cmd_complete(sk, hdev->id, MGMT_OP_LOAD_CONN_EVENT_LEN,
+=09=09=09=09 status, &rp, sizeof(rp));
+}
+
 static int set_external_config(struct sock *sk, struct hci_dev *hdev,
 =09=09=09       void *data, u16 len)
 {
@@ -10058,6 +10092,7 @@ static const struct hci_mgmt_handler mgmt_handlers[=
] =3D {
 =09{ mgmt_hci_cmd_sync,       MGMT_HCI_CMD_SYNC_SIZE, HCI_MGMT_VAR_LEN },
 =09{ load_conn_subrate,       MGMT_LOAD_CONN_SUBRATE_SIZE,
 =09=09=09=09=09=09HCI_MGMT_VAR_LEN },
+=09{ load_conn_event_len,     MGMT_LOAD_CONN_EVENT_LEN_SIZE },
 };
=20
 void mgmt_index_added(struct hci_dev *hdev)

