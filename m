Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068623;
	b=wxL1UTVtrM8FeriTOh1XRIpYWM2PfMdoywOSuDuqlg4BYrWyVCIBMe3Di/p/oBD2PhKm
	 CDgyX9g9mST+fZjB2FigsXOq5GwWDmZ3WeSSsCnTo6o2Pb624C9d/F0WjDrpqej+Z/O1Q
	 kA4rS5cp7NKcU7So7jZ675h62uYtmyQcmNDf41LnRD5R+lbEhHqgBTQl35s6jhrVWhO2x
	 9GtHQHUZHV0WR//7yzntgcg6YiW4E8iZQmx7ozffdQr7aeS7lawGOmav074CeVRFajJSF
	 p0t0LLwbhG5GpgMWonvgcI203kHBHliiBTpKT9RtG93CbIH6a7AJJaqkuM6Qo5kMS9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=abm5QZir51e1ciEDlTodZ+phdXQmRix8sHyst/+Hs5o=;
	b=VwnRwg6s84xkMxcXKUiEwNDfBIFNZK9YAdaoWD5ihV8VYMO55mEqTgKoPOP7kxYcdxgo
	 y5h27BJDTym9ACLRWmWLx3OfZkwOmPYdYvL70HSRIbaLGrt42meovbyqFy1UUmOoroXc0
	 6ddToNEFLTNVBby/PXoQqLsFFGLFW+NER701gFo7hyiLtnoxXFfcCfYvVqga0MmZ8jf9Z
	 L7oxnMpJvcnzsjlpfb4IV/iRiKo4E7qyRRnfPQYkskCsUb6/rmq0K6aVYmg6RFkWsot7M
	 RYTUzfDz/K9CnefKHxtF6mTCyOH2Ii+BnAxsIGezwMm9Rw7oAW/WdlGyntRaNjJXAJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3FxmDYk;
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C3C606A327
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 19:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77C3C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3FxmDYk
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-99e0082c434so2577631241.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 11:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796068621; x=1796673421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=abm5QZir51e1ciEDlTodZ+phdXQmRix8sHyst/+Hs5o=;
        b=U3FxmDYkIOo51CVOJ44kzkaketyVylhh0B5KC4DcbfOWkHmOLHJI1/C01Zi8f0pUbD
         2TVCae9Vi0PQotwRfYhpNK9+meTCui0F0COqv4d9F3BOs123uBvaXpdA3sAcRbEn4gRB
         /0XK6HM0Vj4p1J8x/csnhP58EqMIaRX84DoR87lKAb3gmcvDRPiKTXYtQy3ApIR3o79H
         QCOOHsllSC8+0qd5FMl83wUxaZi1VhccYuNf2OkeXlopfhr3m+nI/+6a2hw9JxXnTcl1
         F9q79LKaAXyNfoG7jNxp8Z/LG9VjZD+JwUXrW4IiwfJ6b/84mes20kZW3sM6GGl2AY6B
         2t3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068621; x=1796673421;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=abm5QZir51e1ciEDlTodZ+phdXQmRix8sHyst/+Hs5o=;
        b=qq6023wxJyCG1MI1YlkWO9Oqcf2eKngBgXk2e6hcFzW6ufE05SWS1oFXuyyQBRG9fe
         2I8jRviZ66Le1j3P3kOmQtHwWOB7hFuqFv+dNCIdp5zD/NtjNjclfFgXmOU47OexkIoL
         wCfAZcApg7V0B0Or68IbVVI4IQEcvhJGt9wT+vmuv+qrB+4hZK5S8VGGITWzEX7oLkEK
         qIhsy2LNLbOz9ODW9sjBU029hJZbkwqhfesTAkOjMXVMwunao9iRZ6sx2L5qAyF8mpAR
         hKYsFct1XCDqhFxqNAiRpahde6nY+e9ws4H1IaYGzF/GqpN9NuthS+ojHCzZqJn7YbiO
         /uVg==
X-Gm-Message-State: APuU4Z9qkWDtEEJCHMuZO50hyPekqPSGmQIj28pqdlh/+T89uz/AKg3n
	aE2dbG/AqIOmQnfRVtgVcjjPaQvDhdbr55iQKW1Hn6Sg0XLxfFGCJvPj+RkbRVSe
X-Gm-Gg: AZFdTZdJr40KNoq2BEU9IemidbIP4mWJusoExwNa6tZVH7BTNb+Lzcd2XgPbSwipjkn
	qZ5bav6yQRowqfXqJAy9LuMf120fUFqWdXTgQzqDVzyeUiqcdkEOUZc40/KKPS5En5tAxgqWhw6
	xPJ7AZDR1jVLNJy0qBkESIw0zhURzOSB07RbSbObFVrpOtWE1JVwMaLCZxdDmiTV7q6f3nDw7IK
	qTpWfPRcEYTuiAHK+d2Qq0Gccck3O+IVakq0wFCXYif/d7GMv0AXQDA1qPIDlvXGI5XbUvPSibx
	2sk0ige0jRlHqOLenGGbZuK4Yh6LDLazUFXFm36UaEx1f0impAaSBECQC1clM1zotp1e9a2naPb
	D10bd7IDeZ0rG2WC2Ye8UWVCLPSxO1BUNEPFc+e00NE4A+ps4PDreojSjb44WK/oTan0Wt5Mv06
	xZsV/AqqZQRcCMQafUY/PYO7GG3txjhQq6gjxzdi20vEqeq9MtU5/hiVQ0JwBWQQBvCOKRwnx0E
	w83l2LILVcvo6rkSKbDeLCf/NnBVvHK981HEqtl8Oh7gqJu0luaGRfnoUxNAkUyIY7JPrj8JWxy
	JYB4GotEfwn80OQHRMZQFQpriqEbe5RNutFC5FRmzahS58Qynp63ckVrj64aCFndI48IKvuo/0G
	aohhfTCwbZru+ZPqbCdnxHAalVWlo7q7G5lsFjQSF4sbczs4pjGc4aGXTAHwdqIXXmdFIf8i8zO
	s4rYgZhD6bTGtL1H2g7Zy0cuxo
X-Received: by 2002:a05:6102:3f4a:b0:79c:99ea:2c9a with SMTP id ada2fe7eead31-7d739696e2emr19226539137.11.1796068621052;
        Mon, 30 Nov 2026 11:57:01 -0800 (PST)
Received: from lvondent-mobl5.taila91cb8.ts.net ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6dec7cb5sm36694016241.2.2026.11.30.11.57.00
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:57:00 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v8 4/5] Bluetooth: L2CAP: Fix accepting channels with insufficient security
Date: Mon, 30 Nov 2026 14:56:53 -0500
Message-ID: <20261130195654.560637-5-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261130195654.560637-1-luiz.dentz@gmail.com>
References: <20261130195654.560637-1-luiz.dentz@gmail.com>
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

From: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>

When the link security changes, l2cap_security_cfm() doesn't check
that the result meets the security level required by the channels:

 - If encryption completes it sets chan->sec_level to hcon->sec_level,
   so a channel requiring a higher security level than the one the
   link ended up with has its requirement lowered instead of being
   refused.

 - A channel in BT_CONNECT2 is accepted, or offered to the listener if
   it uses BT_DEFER_SETUP, as long as the status is success and the
   encryption key size is valid, e.g. if the peer disables encryption
   while the channel waits for userspace to authorize it, the channel
   is offered again and, once authorized, it is established over an
   unencrypted link.

 - A channel in BT_CONNECT is started as long as the status is
   success, no matter if the link meets its security level.

 - The security level of the link is updated when authentication
   completes, before encryption is enabled, so it can't be used alone
   to tell if the link is secure enough.

Fix this by treating encryption completing with a security level
below the one required by a channel as a downgrade: the security level
of the channel is no longer lowered and the channel is disconnected,
or refused with L2CAP_CR_SEC_BLOCK if it was pending. There is no way
to disconnect a fixed channel at L2CAP, so for those the link is
disconnected instead, which also applies when encryption is disabled
since l2cap_check_encryption() doesn't handle them. Channels in
BT_CONNECT2 and BT_CONNECT are only accepted, or started, if the link
is encrypted and meets their security level, and established channels
are not resumed if it doesn't. Authentication completing before
encryption is enabled is not considered encryption being disabled, the
channels just wait for it.

Since chan->sec_level follows the security level of the link once
encryption is enabled it can't tell what a channel requires, so keep
that in the new min_sec_level, which is set wherever the security level
is requested for the channel, otherwise channels that never asked for
more than BT_SECURITY_LOW, like SMP, would be considered downgraded
when the link is paired again with a lower security level.

Deferred LE Credit Based and Enhanced Credit Based channels wait in
BT_CONNECT2 for userspace to authorize them, which doesn't check the
security level, so refuse them there if the link no longer meets it,
with the channel kept locked until it is closed so it can't be
authorized meanwhile. Only that channel is refused, the others of the
same request are responded individually. The Enhanced Credit Based
channels accepted while the response of their request is pending are
not disconnected on a downgrade, since the peer doesn't know about them
yet, but refused by the response instead. Enhanced Credit Based
channels are only refused there since the response of the request is
only sent once all of its channels have been authorized or refused.

This means a channel requiring a security level that pairing can't
provide, e.g. BT_SECURITY_HIGH when the IO capability is
NoInputNoOutput, is now refused instead of being connected with the
security level the link ended up with.

AI assistance was used in finding and preparing this patch.

Fixes: f66dc81f44d9 ("Bluetooth: Add support for deferring L2CAP connection setup")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 include/net/bluetooth/l2cap.h |   7 ++
 net/bluetooth/l2cap_core.c    | 153 ++++++++++++++++++++++++++++++++--
 net/bluetooth/l2cap_sock.c    |  44 ++++++++--
 net/bluetooth/rfcomm/core.c   |   1 +
 4 files changed, 188 insertions(+), 17 deletions(-)

diff --git a/include/net/bluetooth/l2cap.h b/include/net/bluetooth/l2cap.h
index 72d9d56c6f2a..a68aa4228206 100644
--- a/include/net/bluetooth/l2cap.h
+++ b/include/net/bluetooth/l2cap.h
@@ -544,7 +544,12 @@ struct l2cap_chan {
 	__u8		chan_type;
 	__u8		chan_policy;
 
+	/* The security level of the link, which sec_level follows once
+	 * encryption is enabled, so it can't tell what the channel requires,
+	 * that is what min_sec_level is for.
+	 */
 	__u8		sec_level;
+	__u8		min_sec_level;
 	__u8		mic_len;
 
 	__u8		ident;
@@ -987,6 +992,8 @@ int l2cap_add_psm(struct l2cap_chan *chan, bdaddr_t *src, __le16 psm);
 int l2cap_add_scid(struct l2cap_chan *chan,  __u16 scid);
 
 struct l2cap_chan *l2cap_chan_create(void);
+bool l2cap_chan_sec_level_ok(struct l2cap_chan *chan);
+void l2cap_chan_close(struct l2cap_chan *chan, int reason);
 void l2cap_chan_close_unlocked(struct l2cap_chan *chan, int reason)
 	__must_not_hold(&chan->lock);
 int l2cap_chan_connect(struct l2cap_chan *chan, __le16 psm, u16 cid,
diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index 363ac139deeb..65593fa0086a 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -551,6 +551,7 @@ void l2cap_chan_set_defaults(struct l2cap_chan *chan, struct l2cap_chan *pchan)
 	chan->remote_tx_win = chan->tx_win;
 	chan->ack_win = L2CAP_DEFAULT_TX_WINDOW;
 	chan->sec_level = BT_SECURITY_LOW;
+	chan->min_sec_level = BT_SECURITY_LOW;
 	chan->flush_to = L2CAP_DEFAULT_FLUSH_TO;
 	chan->retrans_timeout = L2CAP_DEFAULT_RETRANS_TO;
 	chan->monitor_timeout = L2CAP_DEFAULT_MONITOR_TO;
@@ -567,6 +568,7 @@ void l2cap_chan_set_defaults(struct l2cap_chan *chan, struct l2cap_chan *pchan)
 		chan->tx_win = pchan->tx_win;
 		chan->tx_win_max = pchan->tx_win_max;
 		chan->sec_level = pchan->sec_level;
+		chan->min_sec_level = pchan->min_sec_level;
 		chan->mic_len = pchan->mic_len;
 		chan->conf_state = pchan->conf_state;
 		chan->flags = pchan->flags;
@@ -4089,7 +4091,14 @@ static void l2cap_ecred_list_count(struct l2cap_chan *chan, void *data)
 		count->pending++;
 		return;
 	case BT_CONNECTED:
-		count->accepted++;
+		/* The link may no longer meet the security level of the
+		 * channel since it was accepted, in which case it is refused
+		 * by the response.
+		 */
+		if (l2cap_chan_sec_level_ok(chan))
+			count->accepted++;
+		else
+			count->refused++;
 		return;
 	default:
 		/* If not connected or pending accept it has been refused */
@@ -4184,7 +4193,7 @@ static void l2cap_ecred_rsp_defer(struct l2cap_chan *chan, void *data)
 	/* Include all channels pending with the same ident, the ones refused
 	 * have no destination CID if only some of them were.
 	 */
-	if (chan->state == BT_CONNECTED) {
+	if (chan->state == BT_CONNECTED && l2cap_chan_sec_level_ok(chan)) {
 		rsp_flex->dcid[rsp->count++] = cpu_to_le16(chan->scid);
 	} else {
 		if (rsp->partial)
@@ -5227,6 +5236,8 @@ static int l2cap_le_connect_rsp(struct l2cap_conn *conn,
 		sec_level = hcon->sec_level + 1;
 		if (chan->sec_level < sec_level)
 			chan->sec_level = sec_level;
+		if (chan->min_sec_level < sec_level)
+			chan->min_sec_level = sec_level;
 
 		/* We'll need to send a new Connect Request */
 		clear_bit(FLAG_LE_CONN_REQ_SENT, &chan->flags);
@@ -5843,6 +5854,8 @@ static inline int l2cap_ecred_conn_rsp(struct l2cap_conn *conn,
 			sec_level = hcon->sec_level + 1;
 			if (chan->sec_level < sec_level)
 				chan->sec_level = sec_level;
+			if (chan->min_sec_level < sec_level)
+				chan->min_sec_level = sec_level;
 
 			/* We'll need to send a new Connect Request */
 			clear_bit(FLAG_ECRED_CONN_REQ_SENT, &chan->flags);
@@ -8149,11 +8162,37 @@ static inline void l2cap_check_encryption(struct l2cap_chan *chan, u8 encrypt)
 	}
 }
 
+/* Check if the link meets the security level required by the channel, which
+ * for anything above BT_SECURITY_LOW needs the link to be encrypted since the
+ * security level of the link is updated when authentication completes, before
+ * encryption is enabled.
+ */
+static bool l2cap_chan_sec_level_met(struct hci_conn *hcon,
+				     struct l2cap_chan *chan)
+{
+	if (chan->min_sec_level <= BT_SECURITY_LOW)
+		return true;
+
+	return test_bit(HCI_CONN_ENCRYPT, hcon->flags) &&
+	       hcon->sec_level >= chan->min_sec_level;
+}
+
+void l2cap_chan_close(struct l2cap_chan *chan, int reason)
+{
+	/* Context analysis: caller holds chan->lock and chan->conn->lock */
+	context_unsafe(__l2cap_chan_close(chan, reason));
+}
+
+bool l2cap_chan_sec_level_ok(struct l2cap_chan *chan)
+{
+	return l2cap_chan_sec_level_met(chan->conn->hcon, chan);
+}
+
 static void l2cap_security_cfm(struct hci_conn *hcon, u8 status, u8 encrypt)
 	__must_hold(&hcon->hdev->lock)
 {
 	struct l2cap_conn *conn = hcon->l2cap_data;
-	struct l2cap_chan *chan;
+	struct l2cap_chan *chan, *tmp;
 
 	if (!conn)
 		return;
@@ -8162,7 +8201,9 @@ static void l2cap_security_cfm(struct hci_conn *hcon, u8 status, u8 encrypt)
 
 	mutex_lock(&conn->lock);
 
-	list_for_each_entry(chan, &conn->chan_l, list) {
+	list_for_each_entry_safe(chan, tmp, &conn->chan_l, list) {
+		bool unmet, encrypting, downgrade = false;
+
 		l2cap_chan_lock(chan);
 
 		lockdep_assert_held(&chan->conn->lock);
@@ -8170,8 +8211,96 @@ static void l2cap_security_cfm(struct hci_conn *hcon, u8 status, u8 encrypt)
 		BT_DBG("chan %p scid 0x%4.4x state %s", chan, chan->scid,
 		       state_to_string(chan->state));
 
-		if (!status && encrypt)
-			chan->sec_level = hcon->sec_level;
+		/* Authentication completing before encryption is enabled
+		 * updates the security level of the link, so it already meets
+		 * the one required, but it is not encrypted yet: encryption is
+		 * expected to follow instead of it having been disabled.
+		 */
+		encrypting = !status && !encrypt &&
+			     chan->min_sec_level > BT_SECURITY_LOW &&
+			     !test_bit(HCI_CONN_ENCRYPT, hcon->flags) &&
+			     hcon->sec_level >= chan->min_sec_level;
+
+		/* The requirement of the channel may change under chan->lock */
+		unmet = !status && !encrypting &&
+			!l2cap_chan_sec_level_met(hcon, chan);
+
+		if (!status && encrypt) {
+			/* Encryption completing with a security level below
+			 * the one the channel requires is a downgrade, don't
+			 * lower the requirement of the channel to match it.
+			 */
+			if (unmet)
+				downgrade = true;
+			else
+				chan->sec_level = hcon->sec_level;
+		} else if (unmet && chan->chan_type != L2CAP_CHAN_CONN_ORIENTED) {
+			/* Unlike the other channels, l2cap_check_encryption()
+			 * doesn't handle fixed ones, so encryption being
+			 * disabled is a downgrade for them as well.
+			 */
+			downgrade = true;
+		}
+
+		/* The response to an Enhanced Credit Based request is only sent
+		 * once all of its channels are authorized or refused, so the
+		 * ones accepted while waiting for it can't be disconnected yet:
+		 * the response refuses them if the link doesn't meet their
+		 * security level by then.
+		 */
+		if ((downgrade || unmet) &&
+		    chan->mode == L2CAP_MODE_EXT_FLOWCTL &&
+		    test_bit(FLAG_DEFER_SETUP, &chan->flags) &&
+		    !test_bit(FLAG_ECRED_CONN_REQ_SENT, &chan->flags)) {
+			l2cap_chan_unlock(chan);
+			continue;
+		}
+
+		/* A channel that is not established yet is refused as soon as
+		 * the link doesn't meet its security level, while an
+		 * established one is only closed on a downgrade since
+		 * l2cap_check_encryption() handles encryption being disabled.
+		 *
+		 * Enhanced Credit Based channels waiting in BT_CONNECT2 are
+		 * refused when userspace authorizes them instead, since the
+		 * response of the request is only sent once all of its
+		 * channels have been authorized or refused.
+		 */
+		if ((downgrade && (chan->chan_type != L2CAP_CHAN_CONN_ORIENTED ||
+				   chan->state == BT_CONNECTED ||
+				   chan->state == BT_CONFIG)) ||
+		    (unmet && (chan->state == BT_CONNECT ||
+			       (chan->state == BT_CONNECT2 &&
+				chan->mode == L2CAP_MODE_LE_FLOWCTL)))) {
+			/* There is no way to disconnect a fixed channel at
+			 * L2CAP, so drop the link, which takes down the rest
+			 * of the channels as well.
+			 */
+			if (chan->chan_type != L2CAP_CHAN_CONN_ORIENTED) {
+				hci_disconnect(hcon, HCI_ERROR_AUTH_FAILURE);
+				l2cap_chan_unlock(chan);
+				break;
+			}
+
+			/* The channel may be removed from the list */
+			l2cap_chan_hold(chan);
+			__l2cap_chan_close(chan, ECONNREFUSED);
+
+			if (test_bit(FLAG_DEL, &chan->flags))
+				chan->ops->close(chan);
+
+			l2cap_chan_unlock(chan);
+			l2cap_chan_put(chan);
+			continue;
+		}
+
+		/* A channel waiting for the encryption to be enabled has to
+		 * wait for it before being accepted, started or resumed.
+		 */
+		if (encrypting) {
+			l2cap_chan_unlock(chan);
+			continue;
+		}
 
 		if (!__l2cap_no_conn_pending(chan)) {
 			l2cap_chan_unlock(chan);
@@ -8180,14 +8309,19 @@ static void l2cap_security_cfm(struct hci_conn *hcon, u8 status, u8 encrypt)
 
 		if (!status && (chan->state == BT_CONNECTED ||
 				chan->state == BT_CONFIG)) {
-			chan->ops->resume(chan);
+			/* Don't resume a channel the link is not secure enough
+			 * for, l2cap_check_encryption() deals with it.
+			 */
+			if (!unmet)
+				chan->ops->resume(chan);
 			l2cap_check_encryption(chan, encrypt);
 			l2cap_chan_unlock(chan);
 			continue;
 		}
 
 		if (chan->state == BT_CONNECT) {
-			if (!status && l2cap_check_enc_key_size(hcon, chan))
+			if (!status && l2cap_chan_sec_level_met(hcon, chan) &&
+			    l2cap_check_enc_key_size(hcon, chan))
 				l2cap_start_connection(chan);
 			else
 				__set_chan_timer(chan, L2CAP_DISC_TIMEOUT);
@@ -8197,7 +8331,8 @@ static void l2cap_security_cfm(struct hci_conn *hcon, u8 status, u8 encrypt)
 			struct l2cap_conn_rsp rsp;
 			__u16 res, stat;
 
-			if (!status && l2cap_check_enc_key_size(hcon, chan)) {
+			if (!status && l2cap_check_enc_key_size(hcon, chan) &&
+			    l2cap_chan_sec_level_met(hcon, chan)) {
 				if (test_bit(FLAG_DEFER_SETUP, &chan->flags)) {
 					res = L2CAP_CR_PEND;
 					stat = L2CAP_CS_AUTHOR_PEND;
diff --git a/net/bluetooth/l2cap_sock.c b/net/bluetooth/l2cap_sock.c
index ec5d25067bc5..456db92f35eb 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -47,6 +47,15 @@ static struct sock *l2cap_sock_alloc(struct net *net, struct socket *sock,
 				     struct l2cap_chan *chan);
 static void l2cap_sock_cleanup_listen(struct sock *parent);
 
+/* Set the security level required by the channel, as opposed to the one of the
+ * link that chan->sec_level follows.
+ */
+static void l2cap_sock_set_sec_level(struct l2cap_chan *chan, __u8 level)
+{
+	chan->sec_level = level;
+	chan->min_sec_level = level;
+}
+
 bool l2cap_is_socket(struct socket *sock)
 {
 	return sock && sock->ops == &l2cap_sock_ops;
@@ -143,15 +152,15 @@ static int l2cap_sock_bind(struct socket *sock, struct sockaddr_unsized *addr, i
 	switch (chan->chan_type) {
 	case L2CAP_CHAN_CONN_LESS:
 		if (__le16_to_cpu(la.l2_psm) == L2CAP_PSM_3DSP)
-			chan->sec_level = BT_SECURITY_SDP;
+			l2cap_sock_set_sec_level(chan, BT_SECURITY_SDP);
 		break;
 	case L2CAP_CHAN_CONN_ORIENTED:
 		if (__le16_to_cpu(la.l2_psm) == L2CAP_PSM_SDP ||
 		    __le16_to_cpu(la.l2_psm) == L2CAP_PSM_RFCOMM)
-			chan->sec_level = BT_SECURITY_SDP;
+			l2cap_sock_set_sec_level(chan, BT_SECURITY_SDP);
 		break;
 	case L2CAP_CHAN_RAW:
-		chan->sec_level = BT_SECURITY_SDP;
+		l2cap_sock_set_sec_level(chan, BT_SECURITY_SDP);
 		break;
 	case L2CAP_CHAN_FIXED:
 		/* Fixed channels default to the L2CAP core not holding a
@@ -867,11 +876,11 @@ static int l2cap_sock_setsockopt_old(struct socket *sock, int optname,
 		}
 
 		if (opt & L2CAP_LM_AUTH)
-			chan->sec_level = BT_SECURITY_LOW;
+			l2cap_sock_set_sec_level(chan, BT_SECURITY_LOW);
 		if (opt & L2CAP_LM_ENCRYPT)
-			chan->sec_level = BT_SECURITY_MEDIUM;
+			l2cap_sock_set_sec_level(chan, BT_SECURITY_MEDIUM);
 		if (opt & L2CAP_LM_SECURE)
-			chan->sec_level = BT_SECURITY_HIGH;
+			l2cap_sock_set_sec_level(chan, BT_SECURITY_HIGH);
 
 		assign_bit(FLAG_ROLE_SWITCH, &chan->flags,
 			   opt & L2CAP_LM_MASTER);
@@ -940,7 +949,7 @@ static int l2cap_sock_setsockopt(struct socket *sock, int level, int optname,
 	int err = 0;
 	u32 opt, phys;
 	u16 mtu;
-	u8 mode;
+	u8 mode, sec_level, min_sec_level;
 
 	BT_DBG("sk %p", sk);
 
@@ -991,7 +1000,10 @@ static int l2cap_sock_setsockopt(struct socket *sock, int level, int optname,
 			break;
 		}
 
-		chan->sec_level = sec.level;
+		sec_level = chan->sec_level;
+		min_sec_level = chan->min_sec_level;
+
+		l2cap_sock_set_sec_level(chan, sec.level);
 		chan->mic_len = sec.mic_len;
 
 		conn = l2cap_chan_conn(chan);
@@ -1002,6 +1014,9 @@ static int l2cap_sock_setsockopt(struct socket *sock, int level, int optname,
 		if (chan->scid == L2CAP_CID_ATT) {
 			l2cap_chan_req_mic_len(chan, conn->hcon);
 			if (smp_conn_security(conn->hcon, sec.level)) {
+				/* Don't keep a requirement that failed */
+				chan->sec_level = sec_level;
+				chan->min_sec_level = min_sec_level;
 				err = -EINVAL;
 				break;
 			}
@@ -1019,6 +1034,8 @@ static int l2cap_sock_setsockopt(struct socket *sock, int level, int optname,
 			else
 				sk->sk_state_change(sk);
 		} else {
+			chan->sec_level = sec_level;
+			chan->min_sec_level = min_sec_level;
 			err = -EINVAL;
 		}
 		break;
@@ -1284,6 +1301,17 @@ static int l2cap_sock_defer(struct sock *sk)
 		if (!have_conn) {
 			release_sock(sk);
 			err = -ENOTCONN;
+		} else if ((chan->mode == L2CAP_MODE_EXT_FLOWCTL ||
+			    bdaddr_type_is_le(chan->src_type)) &&
+			   !l2cap_chan_sec_level_ok(chan)) {
+			/* The link doesn't meet the security level required
+			 * anymore, refuse the connection like closing it would,
+			 * without releasing the channel so it can't be
+			 * authorized meanwhile.
+			 */
+			release_sock(sk);
+			l2cap_chan_close(chan, ECONNREFUSED);
+			err = -ECONNREFUSED;
 		} else if (chan->mode == L2CAP_MODE_EXT_FLOWCTL) {
 			sk->sk_state = BT_CONNECTED;
 			chan->state = BT_CONNECTED;
diff --git a/net/bluetooth/rfcomm/core.c b/net/bluetooth/rfcomm/core.c
index e6af6f5f5914..66c88390ca88 100644
--- a/net/bluetooth/rfcomm/core.c
+++ b/net/bluetooth/rfcomm/core.c
@@ -852,6 +852,7 @@ static struct socket *rfcomm_session_connect(bdaddr_t *src, bdaddr_t *dst,
 	/* Set MTU to 0 so L2CAP can auto select the MTU */
 	l2cap_pi(sk)->chan->imtu = 0;
 	l2cap_pi(sk)->chan->sec_level = sec_level;
+	l2cap_pi(sk)->chan->min_sec_level = sec_level;
 	if (l2cap_ertm)
 		l2cap_pi(sk)->chan->mode = L2CAP_MODE_ERTM;
 	release_sock(sk);
-- 
2.56.0

