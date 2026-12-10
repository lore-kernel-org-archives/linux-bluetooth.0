Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939600;
	b=dYzFIY4GxxyWJrDt/N/m2LUcXXMWGh/cFeyOyMIwTYe22w6tOtu4ga/QL9tqzqgQNDK+
	 oOjiYovoeBl5mqmBm5L4cqOlFlPZvQo36eh3wf/VoPQg14lluIOXwN6g2OUivlOvcKQog
	 iTvivWAnA6yWTx4vAf3EWhRNg6xMmlKNPLl6wpPD/M9VLhlsB77eXn6XQsJ6QJlkKL2Yn
	 XP323Ab7VXEkw4jnMEnVnOI/SchB1SrxqZ2wGlvyQT1yAwrP0hF26HDVyz6LOlxr3eofo
	 eGSvxwdB1oOaOGNARr2fYtnaw0sjylsBc0MCIWm9TBzQ55D63tYtfXk6wOQ9EbtcQvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939600;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=/VA2x7fJ8BteOEZUunCmvNXbzSa/A9ulK2HBfXFbHRM=;
	b=Lu6ZyBVxPI87/gwqhbsHLwNfkMPy6i6pviDRFwqM7vANuunJsXldwHxq3DUGhUSPHazR
	 tLbINCOSvlog2AMlRMGYGxLR0weko/Fr+9Qy4unlswuOdiW58h7rttGHifSUaPrW2zLLO
	 nSVz/uzyv/9lUYGRp9lhr/aUTsXaGJey/SKeBmMADSPPjnB4Y7zXPYMi/GG0UjZ1UTcrM
	 8caegCpDpI6P+mhDS9r4vBBIlzYVfzZyrS6+3iLKZEvowd9QeolId937HDYWK5dOqtMUB
	 X6vPq4uwE2oULf7eg2uP0wXK7TwOcRrhRN6bFC17shuMSlhLN6koYw3H+qMNcWQL/UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="WsFh/UH0";
	arc=none smtp.remote-ip=79.135.106.30
Received: from mail-10630.protonmail.ch (mail-10630.protonmail.ch [79.135.106.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A3A606A31A;
	Thu, 10 Dec 2026 21:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1A3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=WsFh/UH0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796939597; x=1797198797;
	bh=/VA2x7fJ8BteOEZUunCmvNXbzSa/A9ulK2HBfXFbHRM=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=WsFh/UH0QP1f4XZoaECvFd1gEP/duINvhPSiR1diM/2GTAVcMysNfqwRN86v+xWI+
	 mRxFLX9Bx8L44kX6EKkrUxx6/mTcF7c9CAeFrHRnnY9T+p7Oz96Tpw2sgJljrIJUio
	 nBmiLGhG0Pg5vFx+yw7pWUos7GrhCE7cg0FG4PgMoDMBZIGkt/9qBIcJvFb7XQwR3p
	 I2emxmHcq7jQqIrJOnDcGoNyimR01yJCQo+VXokyBmeqJp4lnYOJlg4mHOkNEkKXAJ
	 7o+N57DD5m9IOtLY2O65neGr/cBvlEuWRbcm0V0RLyKRXi6OS5mSIEsjWB48FZQN41
	 mDX/8ZMqATruQ==
Date: Thu, 10 Dec 2026 21:53:12 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: luiz.dentz@gmail.com, marcel@holtmann.org, linux-kernel@vger.kernel.org, artu72@gmail.com, Kyle Pepper <cochcoder@proton.me>
Subject: [RFC PATCH v6 1/2] Bluetooth: Handle HCI credit-only events separately
Message-ID: <20261210215230.929887-2-cochcoder@proton.me>
In-Reply-To: <20261210215230.929887-1-cochcoder@proton.me>
References: <20261210215230.929887-1-cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: c78ed0b6f6cb4ade265a1e2c857c81da4bcddec2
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

Command Complete and Command Status with opcode zero can advertise
available command packets without completing a command. A header-only
Command Complete currently takes the missing-status path and can leave
the queue stopped despite the controller granting a credit. Command
Status can also run the request completion path for a credit indication.

Handle these events before opcode dispatch and exclude them from deferred
event matching. Update the idle command queue without cancelling a
command's own timer or invoking its callback. Keep Linux's single
in-flight command accounting: while the
command timer is pending, its own response will supply the next credit
count. Ignore credit-only events during reset or queue drain.

Codex implemented the credit-only branch and tested the event handlers
with source-based fixtures and Bluetooth W=3D1 builds.

AI assistance: gpt-6.2-sol

Signed-off-by: Kyle Pepper <cochcoder@proton.me>
---
Changes since v5:
- Drop the generic synchronous LE event matcher and keep the existing
  deferred completion path.
- Handle opcode-zero Command Complete and Command Status as credit
  notifications without satisfying a waiting request or cancelling the
  in-flight command timer.

 net/bluetooth/hci_event.c |   58 +++++++++++++++++++++++++++++++++++++++++=
+---
 1 file changed, 54 insertions(+), 4 deletions(-)

diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 98070f5e8..0bc90e6ae 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -4152,10 +4152,8 @@ static void hci_remote_features_evt(struct hci_dev *=
hdev, void *data,
 =09hci_dev_unlock(hdev);
 }
=20
-static inline void handle_cmd_cnt_and_timer(struct hci_dev *hdev, u8 ncmd)
+static void handle_cmd_cnt(struct hci_dev *hdev, u8 ncmd)
 {
-=09cancel_delayed_work(&hdev->cmd_timer);
-
 =09rcu_read_lock();
 =09if (!test_bit(HCI_RESET, &hdev->flags)) {
 =09=09if (ncmd) {
@@ -4170,6 +4168,27 @@ static inline void handle_cmd_cnt_and_timer(struct h=
ci_dev *hdev, u8 ncmd)
 =09rcu_read_unlock();
 }
=20
+static void handle_cmd_cnt_and_timer(struct hci_dev *hdev, u8 ncmd)
+{
+=09cancel_delayed_work(&hdev->cmd_timer);
+=09handle_cmd_cnt(hdev, ncmd);
+}
+
+static void hci_cmd_credit_evt(struct hci_dev *hdev, u8 ncmd)
+{
+=09if (test_bit(HCI_RESET, &hdev->flags) ||
+=09    hci_dev_test_flag(hdev, HCI_CMD_DRAIN_WORKQUEUE) ||
+=09    delayed_work_pending(&hdev->cmd_timer))
+=09=09return;
+
+=09if (!ncmd)
+=09=09atomic_set(&hdev->cmd_cnt, 0);
+=09handle_cmd_cnt(hdev, ncmd);
+
+=09if (ncmd && !skb_queue_empty(&hdev->cmd_q))
+=09=09queue_work(hdev->workqueue, &hdev->cmd_work);
+}
+
 static u8 hci_cc_le_read_def_data_len_v2(struct hci_dev *hdev, void *data,
 =09=09=09=09=09 struct sk_buff *skb)
 {
@@ -4871,6 +4890,11 @@ static void hci_cmd_complete_evt(struct hci_dev *hde=
v, void *data,
=20
 =09bt_dev_dbg(hdev, "opcode 0x%4.4x", *opcode);
=20
+=09if (*opcode =3D=3D HCI_OP_NOP) {
+=09=09hci_cmd_credit_evt(hdev, ev->ncmd);
+=09=09return;
+=09}
+
 =09for (i =3D 0; i < ARRAY_SIZE(hci_cc_table); i++) {
 =09=09if (hci_cc_table[i].op =3D=3D *opcode) {
 =09=09=09*status =3D hci_cc_func(hdev, &hci_cc_table[i], skb);
@@ -5009,6 +5033,11 @@ static void hci_cmd_status_evt(struct hci_dev *hdev,=
 void *data,
=20
 =09bt_dev_dbg(hdev, "opcode 0x%4.4x", *opcode);
=20
+=09if (*opcode =3D=3D HCI_OP_NOP) {
+=09=09hci_cmd_credit_evt(hdev, ev->ncmd);
+=09=09return;
+=09}
+
 =09for (i =3D 0; i < ARRAY_SIZE(hci_cs_table); i++) {
 =09=09if (hci_cs_table[i].op =3D=3D *opcode) {
 =09=09=09hci_cs_table[i].func(hdev, ev->status);
@@ -8835,6 +8864,26 @@ static void hci_event_func(struct hci_dev *hdev, u8 =
event, struct sk_buff *skb,
 =09=09ev->func(hdev, data, skb);
 }
=20
+static bool hci_is_cmd_credit_evt(struct sk_buff *skb, u8 event)
+{
+=09unsigned int offset =3D HCI_EVENT_HDR_SIZE;
+=09__le16 opcode;
+
+=09switch (event) {
+=09case HCI_EV_CMD_COMPLETE:
+=09=09offset +=3D offsetof(struct hci_ev_cmd_complete, opcode);
+=09=09break;
+=09case HCI_EV_CMD_STATUS:
+=09=09offset +=3D offsetof(struct hci_ev_cmd_status, opcode);
+=09=09break;
+=09default:
+=09=09return false;
+=09}
+
+=09return !skb_copy_bits(skb, offset, &opcode, sizeof(opcode)) &&
+=09       opcode =3D=3D cpu_to_le16(HCI_OP_NOP);
+}
+
 void hci_event_packet(struct hci_dev *hdev, struct sk_buff *skb)
 {
 =09struct hci_event_hdr *hdr =3D (void *) skb->data;
@@ -8864,7 +8913,8 @@ void hci_event_packet(struct hci_dev *hdev, struct sk=
_buff *skb)
 =09/* Only match event if command OGF is not for LE */
 =09if (hdev->req_skb &&
 =09    hci_opcode_ogf(hci_skb_opcode(hdev->req_skb)) !=3D 0x08 &&
-=09    hci_skb_event(hdev->req_skb) =3D=3D event) {
+=09    hci_skb_event(hdev->req_skb) =3D=3D event &&
+=09    !hci_is_cmd_credit_evt(skb, event)) {
 =09=09hci_req_cmd_complete(hdev, hci_skb_opcode(hdev->req_skb),
 =09=09=09=09     status, &req_complete, &req_complete_skb);
 =09=09req_evt =3D event;

