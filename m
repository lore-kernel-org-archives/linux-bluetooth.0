Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929810;
	b=haexXn/SysxNOFV+A6oFO3M53EMDS8iMg+HgeXIczWXc3VxhFgcmOM14n1cAnb3DBgVw
	 ZEpDvb/8Egn+o/QZ6iWAn9pSl95cqwTjw3bA2GT471HGSp+nOOvBGMT56KWuBtsoSmSOJ
	 UIlBiRnK/FMBhgMAdtge4Cdy3+tDkQbHV8CE835v6uZ2B7yOMwGZAiGVlOd7W6CDXCzKT
	 KnEQNNPsrkJ3ePX5cYy3c3aO5B7K2FEZuW0z4SxFF32QakKrDV5r12F1dXfaMgvdwxztt
	 ZyF9DMjkFTfrGLigUieWmtAQowvhVT1ovE5cfgRRCMLnxWivDL4IxdR2dv1/FUPK63w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929810;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Uv7H7axqk8nwbDFOs7Z9H3q8DjxUDO7Qrrfkc9cQjO4=;
	b=feXrPO3FE9hoSWmV5eQ9eDa9RZU/gr+kW5cXzmvIOw7jsprxpCzRg0tuDLiBi1zjNJ9Z
	 EO7sTCh7XcCChGi1wuSQegnR+3PCJ+U03jSqU7WVta/69JwDcZnX5tCgK3x5WffqgObV3
	 Vd5yFS+mTks0tvuYQN5n+e7SMxURHgLHQjjks85e7TFDhuXqpGyYFIAJueySxhplSskP/
	 Eut1D9aQMS5utK80/ddjTb5JC/y6K4mDyHvKGGJE+VJ+6NgqOf7LDxqHs0dvb+0C5NFa6
	 Zn0Ze4kD/lGk6/LTTxXjq4daVUJzVJbFdLrwSno8eHrdfJC9kw4yCIx4pPcjcac8p6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=b4DJCadK;
	arc=none smtp.remote-ip=79.135.106.120
Received: from mail-106120.protonmail.ch (mail-106120.protonmail.ch [79.135.106.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA385606A32D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 19:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA385606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=b4DJCadK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796929796; x=1797188996;
	bh=Uv7H7axqk8nwbDFOs7Z9H3q8DjxUDO7Qrrfkc9cQjO4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=b4DJCadKDGSdaIt2py6MRNJAXnjDtIn0UwCbbKzit6u9RwRzo8A1cSzEj+2uSETGe
	 XsvMxayUMJ7lxwGQNe5shSFcf5CJv8GzUcrXfJ6spjtr/oyk6rVASikcukNiONo0OL
	 gjLaDA/I5wFDzoNt5I7zNF5/kNVzxUoMwbibKyI4ZPxrZCnfia6+cHOW/1tCTSCQH9
	 0MqPUyF1RiC3iQ5Q1CV8efMoOt/r3/AK1RcVY70FBi8vHtMTJ3OiTWOtQCIGlcU7kd
	 Vx2u9xgdH/W7VYSYtaMyokbBBKU+iDdpCrSRH+Ip9HiMTu3bQ2ll/wr3z1eVVRawGK
	 KcKh/qEnQLaKA==
Date: Thu, 10 Dec 2026 19:09:51 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: marcel@holtmann.org, luiz.dentz@gmail.com, artu72@gmail.com
Subject: [RFC PATCH v5 1/2] Bluetooth: Allow custom matching of synchronous LE events
Message-ID: <20261210190935.259218-2-cochcoder@proton.me>
In-Reply-To: <20261210190935.259218-1-cochcoder@proton.me>
References: <20261203184044.134357-1-cochcoder@proton.me> <20261204010225.3029996-1-cochcoder@proton.me> <20261210190935.259218-1-cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: 43d1942ee1f436ef50d5d36b92d1943f843a9ab7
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

LE Connection Update Complete includes a connection handle, but the
synchronous HCI request can complete on the event code alone. An update
for a different connection can therefore complete the wrong request.

Allow a synchronous LE event request to install an optional matcher.
Use it for LE Connection Update Complete to check the command and event
payload lengths, match the connection handle, and return the controller
status. Events that do not match still go through normal dispatch.
Callers without a matcher keep event-only completion.

Keep timeout and disconnect errors, remove abandoned queued commands,
and preserve raw HCI status. Ignore unrelated command completions while
a matched request is pending.

Codex folded the supplied matcher, cleanup and cancellation fixes and
prepared the offline validation.

AI assistance: gpt-6.1-sol

Signed-off-by: Kyle Pepper <cochcoder@proton.me>
---
 include/net/bluetooth/bluetooth.h |  14 ++
 include/net/bluetooth/hci_core.h  |   2 +
 include/net/bluetooth/hci_sync.h  |  10 ++
 net/bluetooth/hci_conn.c          |   5 +-
 net/bluetooth/hci_core.c          |   9 ++
 net/bluetooth/hci_event.c         |  37 +++--
 net/bluetooth/hci_sync.c          | 216 +++++++++++++++++++++++++++---
 7 files changed, 261 insertions(+), 32 deletions(-)

diff --git a/include/net/bluetooth/bluetooth.h b/include/net/bluetooth/blue=
tooth.h
index 777bc1a03..58f8a7186 100644
--- a/include/net/bluetooth/bluetooth.h
+++ b/include/net/bluetooth/bluetooth.h
@@ -572,6 +572,20 @@ int hci_ethtool_ts_info(unsigned int index, int sk_pro=
to,
 #define HCI_REQ_START=09BIT(0)
 #define HCI_REQ_SKB=09BIT(1)
=20
+/**
+ * typedef hci_req_match_t - match an LE event against a pending sync comm=
and
+ * @cmd: pending command, starting at its HCI command header
+ * @event: LE Meta event, starting at the LE subevent payload
+ * @status: completion status, set only on a match
+ *
+ * Called from hci_le_meta_evt() with hdev->lock held; must not sleep.
+ * The caller arming the request holds hdev->req_lock.
+ *
+ * Return: true if @event completes @cmd and @status was set, else false.
+ */
+typedef bool (*hci_req_match_t)(const struct sk_buff *cmd,
+=09=09=09       const struct sk_buff *event, u8 *status);
+
 struct hci_ctrl {
 =09struct sock *sk;
 =09u16 opcode;
diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_c=
ore.h
index a5a759e8f..94b1e0c57 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -546,6 +546,8 @@ struct hci_dev {
 =09__u32=09=09=09req_status;
 =09__u32=09=09=09req_result;
 =09struct sk_buff=09=09*req_skb;
+=09/* Protected by hdev->lock; the sync request owner holds req_lock. */
+=09hci_req_match_t=09=09req_match;
 =09struct sk_buff=09=09*req_rsp;
=20
 =09void=09=09=09*smp_data;
diff --git a/include/net/bluetooth/hci_sync.h b/include/net/bluetooth/hci_s=
ync.h
index eab827dfa..e12b088a8 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -37,6 +37,16 @@ struct hci_cmd_sync_work_entry {
 };
=20
 struct adv_info;
+struct hci_cp_le_conn_update;
+
+/* Wait for LE Connection Update Complete for cp->handle. The caller must
+ * hold hdev->req_lock and pass a positive timeout in jiffies.
+ * Returns 0, a negative errno, or a positive HCI status.
+ */
+int hci_le_conn_update_wait_sync(struct hci_dev *hdev,
+=09=09=09=09 const struct hci_cp_le_conn_update *cp,
+=09=09=09=09 u32 timeout);
+void hci_le_conn_update_cancel(struct hci_dev *hdev, __le16 handle);
=20
 struct sk_buff *hci_cmd_sync_alloc(struct hci_dev *hdev, u16 opcode, u32 p=
len,
 =09=09=09=09   const void *param, struct sock *sk);
diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index efeeb7858..0a4dec70b 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -542,10 +542,7 @@ static int le_conn_update_sync(struct hci_dev *hdev, v=
oid *data)
=20
 =09hci_dev_unlock(hdev);
=20
-=09err =3D __hci_cmd_sync_status_sk(hdev, HCI_OP_LE_CONN_UPDATE,
-=09=09=09=09       sizeof(cp), &cp,
-=09=09=09=09       HCI_EV_LE_CONN_UPDATE_COMPLETE,
-=09=09=09=09       timeout, NULL);
+=09err =3D hci_le_conn_update_wait_sync(hdev, &cp, timeout);
 =09if (err)
 =09=09return err;
=20
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9a..d7ab192ff 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -4232,6 +4232,15 @@ void hci_req_cmd_complete(struct hci_dev *hdev, u16 =
opcode, u8 status,
 =09=09return;
 =09}
=20
+=09/* A matched request waits for its own event: the Command Complete or
+=09 * Status of another command must neither finish it nor stop tracking.
+=09 */
+=09skb =3D hdev->req_skb;
+=09if (READ_ONCE(hdev->req_match) && skb &&
+=09    bt_cb(skb)->hci.req_flags & HCI_REQ_SKB &&
+=09    hci_skb_opcode(skb) !=3D opcode)
+=09=09return;
+
 =09/* If we reach this point this event matches the last command sent */
 =09hci_dev_clear_flag(hdev, HCI_CMD_PENDING);
=20
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 98070f5e8..ad75894d5 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -3608,6 +3608,7 @@ static void hci_disconn_complete_evt(struct hci_dev *=
hdev, void *data,
 =09}
=20
 =09conn->state =3D BT_CLOSED;
+=09hci_le_conn_update_cancel(hdev, ev->handle);
=20
 =09/* Only peek at the flag here: hci_conn_del() (via hci_conn_unlink())
 =09 * still needs it set to know whether to report the security level
@@ -4901,7 +4902,9 @@ static void hci_cmd_complete_evt(struct hci_dev *hdev=
, void *data,
 =09hci_req_cmd_complete(hdev, *opcode, *status, req_complete,
 =09=09=09     req_complete_skb);
=20
-=09if (hci_dev_test_flag(hdev, HCI_CMD_PENDING)) {
+=09/* A matched request stays pending across other commands */
+=09if (hci_dev_test_flag(hdev, HCI_CMD_PENDING) &&
+=09    !READ_ONCE(hdev->req_match)) {
 =09=09bt_dev_err(hdev,
 =09=09=09   "unexpected event for opcode 0x%4.4x", *opcode);
 =09=09return;
@@ -5027,7 +5030,8 @@ static void hci_cmd_status_evt(struct hci_dev *hdev, =
void *data,
 =09if (ev->status || (hdev->req_skb && !hci_skb_event(hdev->req_skb))) {
 =09=09hci_req_cmd_complete(hdev, *opcode, ev->status, req_complete,
 =09=09=09=09     req_complete_skb);
-=09=09if (hci_dev_test_flag(hdev, HCI_CMD_PENDING)) {
+=09=09if (hci_dev_test_flag(hdev, HCI_CMD_PENDING) &&
+=09=09    !READ_ONCE(hdev->req_match)) {
 =09=09=09bt_dev_err(hdev, "unexpected event for opcode 0x%4.4x",
 =09=09=09=09   *opcode);
 =09=09=09return;
@@ -8517,17 +8521,30 @@ static void hci_le_meta_evt(struct hci_dev *hdev, v=
oid *data,
 {
 =09struct hci_ev_le_meta *ev =3D data;
 =09const struct hci_le_ev *subev;
+=09struct sk_buff *cmd;
+=09hci_req_match_t match;
+=09u8 result =3D 0;
=20
 =09bt_dev_dbg(hdev, "subevent 0x%2.2x", ev->subevent);
=20
-=09/* Only match event if command OGF is for LE */
-=09if (hdev->req_skb &&
-=09   (hci_opcode_ogf(hci_skb_opcode(hdev->req_skb)) =3D=3D 0x08 ||
-=09    hci_skb_opcode(hdev->req_skb) =3D=3D HCI_OP_NOP) &&
-=09    hci_skb_event(hdev->req_skb) =3D=3D ev->subevent) {
-=09=09*opcode =3D hci_skb_opcode(hdev->req_skb);
-=09=09hci_req_cmd_complete(hdev, *opcode, 0x00, req_complete,
-=09=09=09=09     req_complete_skb);
+=09/* Avoid taking hdev->lock for reports with no pending command. */
+=09if (READ_ONCE(hdev->req_skb)) {
+=09=09hci_dev_lock(hdev);
+=09=09cmd =3D hdev->req_skb;
+=09=09if (cmd && (hci_opcode_ogf(hci_skb_opcode(cmd)) =3D=3D 0x08 ||
+=09=09=09    hci_skb_opcode(cmd) =3D=3D HCI_OP_NOP) &&
+=09=09    hci_skb_event(cmd) =3D=3D ev->subevent) {
+=09=09=09match =3D hdev->req_match;
+=09=09=09if (!match ||
+=09=09=09    (READ_ONCE(hdev->req_status) =3D=3D HCI_REQ_PEND &&
+=09=09=09     match(cmd, skb, &result))) {
+=09=09=09=09*opcode =3D hci_skb_opcode(cmd);
+=09=09=09=09*status =3D result;
+=09=09=09=09hci_req_cmd_complete(hdev, *opcode, result, req_complete,
+=09=09=09=09=09=09     req_complete_skb);
+=09=09=09}
+=09=09}
+=09=09hci_dev_unlock(hdev);
 =09}
=20
 =09subev =3D &hci_le_ev_table[ev->subevent];
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index ece4d8e44..0ce14b76b 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -20,6 +20,18 @@
 #include "aosp.h"
 #include "leds.h"
=20
+static void hci_cmd_sync_clear_req_skb(struct hci_dev *hdev)
+{
+=09if (hdev->req_skb) {
+=09=09struct sock *sk =3D hci_skb_sk(hdev->req_skb);
+
+=09=09if (sk)
+=09=09=09sock_put(sk);
+=09}
+=09kfree_skb(hdev->req_skb);
+=09hdev->req_skb =3D NULL;
+}
+
 static void hci_cmd_sync_complete(struct hci_dev *hdev, u8 result, u16 opc=
ode,
 =09=09=09=09  struct sk_buff *skb)
 {
@@ -36,14 +48,7 @@ static void hci_cmd_sync_complete(struct hci_dev *hdev, =
u8 result, u16 opcode,
 =09 * response skb doesn't carry it.
 =09 */
 =09hci_dev_lock(hdev);
-=09if (hdev->req_skb) {
-=09=09struct sock *sk =3D hci_skb_sk(hdev->req_skb);
-
-=09=09if (sk)
-=09=09=09sock_put(sk);
-=09}
-=09kfree_skb(hdev->req_skb);
-=09hdev->req_skb =3D NULL;
+=09hci_cmd_sync_clear_req_skb(hdev);
 =09hci_dev_unlock(hdev);
=20
 =09if (skb)
@@ -156,10 +161,86 @@ static void hci_request_init(struct hci_request *req,=
 struct hci_dev *hdev)
 =09req->err =3D 0;
 }
=20
+static void hci_req_match_set(struct hci_dev *hdev, hci_req_match_t match)
+{
+=09hci_dev_lock(hdev);
+=09hdev->req_match =3D match;
+=09hci_dev_unlock(hdev);
+}
+
+struct hci_req_match_cleanup {
+=09struct work_struct work;
+=09struct hci_dev *hdev;
+};
+
+static void hci_cmd_sync_match_reset_work(struct work_struct *work)
+{
+=09struct hci_req_match_cleanup *cleanup =3D
+=09=09container_of(work, struct hci_req_match_cleanup, work);
+=09struct hci_dev *hdev =3D cleanup->hdev;
+=09struct sk_buff *skb, *tmp;
+=09struct sk_buff_head unsent;
+=09unsigned long flags;
+
+=09__skb_queue_head_init(&unsent);
+
+=09hci_dev_lock(hdev);
+
+=09/* req_lock allows only one sync request, so any sync command that
+=09 * is still queued belongs to an abandoned one and must not be sent.
+=09 */
+=09spin_lock_irqsave(&hdev->cmd_q.lock, flags);
+=09skb_queue_walk_safe(&hdev->cmd_q, skb, tmp) {
+=09=09if (bt_cb(skb)->hci.req_flags & HCI_REQ_SKB &&
+=09=09    bt_cb(skb)->hci.req_complete_skb =3D=3D hci_cmd_sync_complete) {
+=09=09=09__skb_unlink(skb, &hdev->cmd_q);
+=09=09=09__skb_queue_tail(&unsent, skb);
+=09=09}
+=09}
+=09spin_unlock_irqrestore(&hdev->cmd_q.lock, flags);
+
+=09hci_dev_clear_flag(hdev, HCI_CMD_PENDING);
+=09hci_cmd_sync_clear_req_skb(hdev);
+=09hdev->req_match =3D NULL;
+
+=09/* Stop later commands from being tracked as this request, without
+=09 * turning a timeout into HCI_REQ_DONE (which is zero).
+=09 */
+=09if (READ_ONCE(hdev->req_status) =3D=3D HCI_REQ_PEND) {
+=09=09hdev->req_result =3D ETIMEDOUT;
+=09=09WRITE_ONCE(hdev->req_status, HCI_REQ_CANCELED);
+=09}
+
+=09hci_dev_unlock(hdev);
+
+=09while ((skb =3D __skb_dequeue(&unsent))) {
+=09=09if (hci_skb_sk(skb))
+=09=09=09sock_put(hci_skb_sk(skb));
+=09=09kfree_skb(skb);
+=09}
+
+=09if (atomic_read(&hdev->cmd_cnt) && !skb_queue_empty(&hdev->cmd_q))
+=09=09queue_work(hdev->workqueue, &hdev->cmd_work);
+}
+
+/* Drop request state on hdev->workqueue, which serializes against command
+ * sending and event processing. Must not be called with hdev->lock held.
+ */
+static void hci_cmd_sync_match_reset(struct hci_dev *hdev)
+{
+=09struct hci_req_match_cleanup cleanup =3D { .hdev =3D hdev };
+
+=09INIT_WORK_ONSTACK(&cleanup.work, hci_cmd_sync_match_reset_work);
+=09queue_work(hdev->workqueue, &cleanup.work);
+=09flush_work(&cleanup.work);
+=09destroy_work_on_stack(&cleanup.work);
+}
+
 /* This function requires the caller holds hdev->req_lock. */
-struct sk_buff *__hci_cmd_sync_sk(struct hci_dev *hdev, u16 opcode, u32 pl=
en,
-=09=09=09=09  const void *param, u8 event, u32 timeout,
-=09=09=09=09  struct sock *sk)
+static struct sk_buff *hci_cmd_sync_match(struct hci_dev *hdev, u16 opcode=
,
+=09=09=09=09=09  u32 plen, const void *param,
+=09=09=09=09=09  u8 event, u32 timeout, struct sock *sk,
+=09=09=09=09=09  hci_req_match_t match, u8 *hci_status)
 {
 =09struct hci_request req;
 =09struct sk_buff *skb;
@@ -170,22 +251,38 @@ struct sk_buff *__hci_cmd_sync_sk(struct hci_dev *hde=
v, u16 opcode, u32 plen,
 =09hci_request_init(&req, hdev);
=20
 =09hci_cmd_sync_add(&req, opcode, plen, param, event, sk);
+=09if (match) {
+=09=09if (req.err)
+=09=09=09return ERR_PTR(req.err);
+=09=09/* Clear what an interrupted or timed out request left. */
+=09=09hci_cmd_sync_match_reset(hdev);
+=09=09hci_req_match_set(hdev, match);
+=09}
=20
 =09WRITE_ONCE(hdev->req_status, HCI_REQ_PEND);
=20
 =09err =3D hci_req_sync_run(&req);
-=09if (err < 0)
+=09if (err < 0 && !match)
 =09=09return ERR_PTR(err);
=20
-=09err =3D wait_event_interruptible_timeout(hdev->req_wait_q,
-=09=09=09=09=09       READ_ONCE(hdev->req_status) !=3D HCI_REQ_PEND,
-=09=09=09=09=09       timeout);
-
-=09if (err =3D=3D -ERESTARTSYS)
-=09=09return ERR_PTR(-EINTR);
+=09if (!err)
+=09=09err =3D wait_event_interruptible_timeout(hdev->req_wait_q,
+=09=09=09=09=09=09       READ_ONCE(hdev->req_status) !=3D HCI_REQ_PEND,
+=09=09=09=09=09=09       timeout);
+=09if (match)
+=09=09hci_cmd_sync_match_reset(hdev);
+=09if (err =3D=3D -ERESTARTSYS) {
+=09=09if (!match)
+=09=09=09return ERR_PTR(-EINTR);
+=09=09err =3D -EINTR;
+=09}
+=09if (err < 0)
+=09=09goto done;
=20
 =09switch (READ_ONCE(hdev->req_status)) {
 =09case HCI_REQ_DONE:
+=09=09if (hci_status)
+=09=09=09*hci_status =3D hdev->req_result;
 =09=09err =3D -bt_to_errno(hdev->req_result);
 =09=09break;
=20
@@ -198,6 +295,7 @@ struct sk_buff *__hci_cmd_sync_sk(struct hci_dev *hdev,=
 u16 opcode, u32 plen,
 =09=09break;
 =09}
=20
+done:
 =09WRITE_ONCE(hdev->req_status, 0);
 =09hdev->req_result =3D 0;
 =09skb =3D hdev->req_rsp;
@@ -218,8 +316,90 @@ struct sk_buff *__hci_cmd_sync_sk(struct hci_dev *hdev=
, u16 opcode, u32 plen,
=20
 =09return skb;
 }
+
+struct sk_buff *__hci_cmd_sync_sk(struct hci_dev *hdev, u16 opcode, u32 pl=
en,
+=09=09=09=09  const void *param, u8 event, u32 timeout,
+=09=09=09=09  struct sock *sk)
+{
+=09return hci_cmd_sync_match(hdev, opcode, plen, param, event, timeout, sk=
,
+=09=09=09=09  NULL, NULL);
+}
 EXPORT_SYMBOL(__hci_cmd_sync_sk);
=20
+/* Caller must hold hdev->req_lock.
+ * Returns 0, a negative errno, or the (positive) HCI status.
+ */
+static int __hci_cmd_sync_le_match(struct hci_dev *hdev, u16 opcode, u32 p=
len,
+=09=09=09=09   const void *param, u8 event, u32 timeout,
+=09=09=09=09   hci_req_match_t match)
+{
+=09struct sk_buff *skb;
+=09u8 status =3D 0;
+
+=09if (match && hci_opcode_ogf(opcode) !=3D 0x08)
+=09=09return -EINVAL;
+
+=09skb =3D hci_cmd_sync_match(hdev, opcode, plen, param, event, timeout, N=
ULL,
+=09=09=09=09 match, &status);
+=09/* A non-zero status always comes with an ERR_PTR, nothing to free */
+=09if (status)
+=09=09return status;
+=09if (IS_ERR(skb))
+=09=09return PTR_ERR(skb) =3D=3D -ENODATA ? 0 : PTR_ERR(skb);
+
+=09kfree_skb(skb);
+=09return 0;
+}
+
+static bool le_conn_update_match(const struct sk_buff *cmd,
+=09=09=09=09 const struct sk_buff *event, u8 *status)
+{
+=09struct hci_ev_le_conn_update_complete ev_buf;
+=09struct hci_cp_le_conn_update cp_buf;
+=09const struct hci_ev_le_conn_update_complete *ev;
+=09const struct hci_cp_le_conn_update *cp;
+
+=09if (hci_skb_opcode(cmd) !=3D HCI_OP_LE_CONN_UPDATE)
+=09=09return false;
+
+=09cp =3D skb_header_pointer(cmd, HCI_COMMAND_HDR_SIZE, sizeof(cp_buf),
+=09=09=09=09&cp_buf);
+=09ev =3D skb_header_pointer(event, 0, sizeof(ev_buf), &ev_buf);
+=09if (!cp || !ev || cp->handle !=3D ev->handle)
+=09=09return false;
+
+=09*status =3D ev->status;
+=09return true;
+}
+
+int hci_le_conn_update_wait_sync(struct hci_dev *hdev,
+=09=09=09=09 const struct hci_cp_le_conn_update *cp,
+=09=09=09=09 u32 timeout)
+{
+=09return __hci_cmd_sync_le_match(hdev, HCI_OP_LE_CONN_UPDATE, sizeof(*cp)=
,
+=09=09=09=09       cp, HCI_EV_LE_CONN_UPDATE_COMPLETE,
+=09=09=09=09       timeout, le_conn_update_match);
+}
+
+/* Stop waiting for an update of a link that is gone.
+ * Caller holds hdev->lock.
+ */
+void hci_le_conn_update_cancel(struct hci_dev *hdev, __le16 handle)
+{
+=09struct hci_cp_le_conn_update cp_buf;
+=09const struct hci_cp_le_conn_update *cp;
+=09struct sk_buff *cmd =3D hdev->req_skb;
+
+=09if (!hdev->req_match || !cmd ||
+=09    hci_skb_opcode(cmd) !=3D HCI_OP_LE_CONN_UPDATE)
+=09=09return;
+
+=09cp =3D skb_header_pointer(cmd, HCI_COMMAND_HDR_SIZE, sizeof(cp_buf),
+=09=09=09=09&cp_buf);
+=09if (cp && cp->handle =3D=3D handle)
+=09=09hci_cmd_sync_cancel_sync(hdev, ENOTCONN);
+}
+
 /* This function requires the caller holds hdev->req_lock. */
 struct sk_buff *__hci_cmd_sync(struct hci_dev *hdev, u16 opcode, u32 plen,
 =09=09=09       const void *param, u32 timeout)

