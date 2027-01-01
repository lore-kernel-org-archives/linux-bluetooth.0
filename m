Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798809931;
	b=aVKUJrwuxfi56Qi+AHxSwdkeruetbcVdJiXNmsEoGQ5l1DuXsv6HitDAcx+ptjXKJhIr
	 EOeO6mFL3JMh11eLEooEJen42vp5rW1BKb+VFEiYp6/1/V0+B8xvliPnC8KC6F7N33+VQ
	 iAGe9zB66gJXypjHF1Nwt+23Yon7cSvx1ybAStLBbpyS9z8NIjSPMJai9ZM0pp4ZbhsuC
	 dpqYGrh4gHgti9qjR22IkZC8FJbZfBWXilr0UM2eMkoVUCP6Bit/mjST3AKEtTg8mzWD7
	 07Dr+vVbZBH0CgWb9xZj5n1jV3Ap5PbCUmDUZjUfj5NAHLPllkZguNNQx203TVvGj3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798809931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ljdl+JCyWeYcQfrEMSMaAEi5X8G4RyvRos6enfkWRFg=;
	b=DOjN75wFzFp+48mntrAIuL3s/bvCYJiRtXMbcWCZ1wKOSPQ6Ot6x7VVc2vaYVqCZjPDr
	 PNFr3H9Uh1Q9iqykXtazCmpXGHQVYu4XBWs2oCs7/9S/o4q9LUDkXKk29BnKqK6Gb/Bbz
	 xX7olXvXSVJ++XZxfeSbdk1NxYh3IKnI69UGN26t8bNhoom53mI9KwvJLSYZ2ndrO3KP9
	 1x+JWyPAin6ygogcT6HoYrB6pmLd3uhv+dF6IDcqf2+K+1PDr9h4evt2HrOkwrYYL9iNy
	 hf93lkH0AFfzqwUWk6H/TYy9Oajk9qYd4P2JzfbWU7/TOazXgbKRSasX3dS5bGwlwuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sMfWbsUB;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4325606A68B
	for <linux-bluetooth@vger.kernel.org>; Fri,  1 Jan 2027 13:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4325606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sMfWbsUB
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f15bc78cabso3780159f8f.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 01 Jan 2027 05:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798809929; x=1799414729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljdl+JCyWeYcQfrEMSMaAEi5X8G4RyvRos6enfkWRFg=;
        b=sMfWbsUB02lbY5Z258pnGElkTCZrXcxjktFPr71D0+VTMGQkKDceY9HMEw311mmNM1
         fXnM9VL89Hrh7yEArLwvIvZGHHhY8SS+V30ektnAPtLNW5lwXDgUxpBj+XK9yTvBy8qw
         5rewe9dC2Gh+WxmnnM+uxVWfPmhKEz4dO43pvEN5kNg8CobDaKkeGDge7RnUZKRMz/0B
         CppSSGJ0nukOOJkJzg3+GwsKJuYjpbEXFLH01gxqjZY/1wXkRVeAboGTnVFt/Dagj5yS
         HnBoeiv8EYaOU/UbRDdBwsdIIO5HDgy5yuywejAjSsEvp+MJUY8Amc3w7kUaRpGakkv/
         /M+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798809929; x=1799414729;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ljdl+JCyWeYcQfrEMSMaAEi5X8G4RyvRos6enfkWRFg=;
        b=oYqpDLadAtFEgRD/N9xaLrgiTeXx8fyzXBA4BPml4V3RGx+UNJJsjbATAEi8nZ0ECq
         2tEPB/pbbkmvX8Sb2B3QMy8w6ZwbprNjcJzyzAFtoTPnKaPK7vfRVAzHmBJ3eIXBWlam
         XfvjuT0inaNoLXf4qfmtpMkQJ8XrZ9immFQiGD+4xgexIrCe991DpA9YoFij4tN0GCzL
         x873dp7z0GfcPkNyyMJOlIVWXhq+UVOQaFfSgmq/QAkz3aXxUH2vpNgtnsuPC8dxtB5c
         EbvetFtxJdRwrSmrKsJfUS1OcpgXZagxx+4Y5U4GpVQzzjhnaKdWVz/xCL1FTKDK/Lpk
         mJGA==
X-Gm-Message-State: AB4q+uGVJqUp49Pd7F7kQawh68nxkra5YCGefAPCesrfMQm+QhJZAByQ
	LdZ1tGAYOZDoBFOKv1yRhOhtocEbE3ST0wI2qaaagnzPzQaoenZIt7zHUleTKg==
X-Gm-Gg: AZFdTZc4AHJ7jlF2hlqutFMDJ3stAAX7K/7RATk0HEjejIjP1awk2PxDTzpN8CZiOVM
	66rynKufCTh2Ur7zAxGiDuruAmFdvNwNITJuXBH2V9q9ifkNhP3KUAp0QMIMXpWnm5GTgmLY4U5
	55XQG9m1zw3YSsupLSoXjTGNLmssVRy57Vq6zbYS5TQrg9Vp3Z1VVjbd7OII722iI/kGX2W3FFA
	Q35QehKuHMSzyYk9jr3oHBORtqOTOXf6M478wyZpJ1P2Uo2NsWQbbPPRl9akGVADqitNSiJwnt/
	2BSrqicRPVEKRnC3IvoNv2ulVjWPP5pQapgmQ7V5hNM6CyWW3WDj9xbqT8OJrqjTK/2n08QbiMU
	LP8zxnGtoBnFyzuxW75dJdXppRYmJWoRSYxsS/GDClwF0IDY8MvjyJPmuhs0HVYKCLOY5sgjbkZ
	85nN5XVjY8pfXz0xm+5pUzf7+49YPBDdYfrzcM6VEKZaTB28mBgp7IvCDtnPFp8vWb2y5LWHk2k
	YM1EPXmOFCUrufJeaqhPRGTNcAn4dj/RHGgsmnL47em53FLrolVy5sKWZNx4ph/g5g98FySuX/k
	h9P9Z2YPf23ORdQNeWQB2sK+cJhitA/L5GbuhgUDWzkSIXWxN1P2et4qTVuDsF5p2hfIDN5vzL/
	cUBI3vgy2DKzzxHWqwf6+Le49BUnpe5aXw7+qho1+UAc=
X-Received: by 2002:a05:6000:491d:b0:4e1:d343:2127 with SMTP id ffacd0b85a97d-4effb7a7017mr50635792f8f.4.1798809929167;
        Fri, 01 Jan 2027 05:25:29 -0800 (PST)
Received: from ideapad-amd-linux ([178.99.251.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm59104780f8f.55.2027.01.01.05.25.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:25:28 -0800 (PST)
From: Jacopo Labardi <jacopolabardi@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH bluetooth-next v2 2/2] Bluetooth: SCO: Allow a 12 ms first attempt for transparent eSCO
Date: Fri,  1 Jan 2027 14:23:40 +0100
Message-ID: <20270101132340.340272-3-jacopolabardi@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101132340.340272-1-jacopolabardi@gmail.com>
References: <20270101132340.340272-1-jacopolabardi@gmail.com>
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

Some peers reject the usual transparent eSCO settings for a negotiated
speech codec. On AirPods Pro 3 with HFP codec ID 256, enhanced setup
at 13 and 8 ms returned completion status 0x20. A separate comparison
with Setup Synchronous Connection (0x0428) failed at 13 ms and
succeeded at 12 ms.

Let the audio gateway request a per-socket preference before connect().
It knows which codec was negotiated. The kernel selects the HCI command
and owns the retry state. Avoid inferring the codec from transparent
transport or matching specific devices in the kernel.

Use a u32 at SOL_SCO with SCO_SETUP_PREFERENCE. Zero selects the usual
policy. SCO_SETUP_T2_12MS requests one attempt with the T2 packet type
and retransmission effort but Max_Latency set to 12 ms. Read back the
requested policy, not the negotiated link parameters.

Limit this to outgoing transparent 16-bit eSCO over HCI. Skip the hint
if the command or either side's 2-Mbit support is unavailable. Leave
the ordinary attempt index untouched so a retryable completion can
still use the full standard table. A command status error can instead
reach userspace directly.

With an earlier prototype, command-to-completion times on one setup
were 354.0 and 625.7 ms with the preference, versus 3207.8 and 3047.7
ms when tried last. These are setup times, not acoustic latency.
The RFC itself was tested with a virtual HCI controller. All 79
control cases and 33 additional cases passed, including rejection,
exhaustion and unavailable capabilities.

This RFC builds on "Bluetooth: hci_conn: Stop retrying exhausted eSCO
settings" applied to bluetooth-next. Is a named preference at SOL_SCO
appropriate, or would an existing option be a better fit? Option 3
is provisional. No userspace ABI allocation is assumed.

Automated code generation assisted with adapting the prototype,
writing virtual controller tests and drafting this explanation.

Signed-off-by: Jacopo Labardi <jacopolabardi@gmail.com>
---
 include/net/bluetooth/hci_core.h |  3 ++-
 include/net/bluetooth/sco.h      |  5 ++++
 net/bluetooth/hci_conn.c         | 31 +++++++++++++++++++++----
 net/bluetooth/sco.c              | 39 +++++++++++++++++++++++++++++++-
 4 files changed, 71 insertions(+), 7 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index c3acafaae..9277ea25e 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -852,6 +852,7 @@ struct hci_conn {
 	struct hci_link *link;
 
 	struct bt_codec codec;
+	bool sco_t2_12ms;
 
 	void (*connect_cfm_cb)	(struct hci_conn *conn, u8 status);
 	void (*security_cfm_cb)	(struct hci_conn *conn, u8 status);
@@ -1687,7 +1688,7 @@ struct hci_conn *hci_connect_acl(struct hci_dev *hdev, bdaddr_t *dst,
 				 enum conn_reasons conn_reason, u16 timeout);
 struct hci_conn *hci_connect_sco(struct hci_dev *hdev, int type, bdaddr_t *dst,
 				 __u16 setting, struct bt_codec *codec,
-				 u16 timeout);
+				 bool t2_12ms, u16 timeout);
 struct hci_conn *hci_bind_cis(struct hci_dev *hdev, bdaddr_t *dst,
 			      __u8 dst_type, struct bt_iso_qos_ext *qos,
 			      u16 timeout);
diff --git a/include/net/bluetooth/sco.h b/include/net/bluetooth/sco.h
index 214409527..982a8312b 100644
--- a/include/net/bluetooth/sco.h
+++ b/include/net/bluetooth/sco.h
@@ -43,4 +43,9 @@ struct sco_conninfo {
 	__u8  dev_class[3];
 };
 
+/* Outgoing setup preference (__u32), set before connect(). */
+#define SCO_SETUP_PREFERENCE	0x03
+#define SCO_SETUP_DEFAULT	0
+#define SCO_SETUP_T2_12MS	1
+
 #endif /* __SCO_H */
diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index 47bffb3b7..eb86e12f9 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -417,7 +417,8 @@ static int hci_enhanced_setup_sync(struct hci_dev *hdev, void *data)
 	return -EINVAL;
 }
 
-static bool hci_setup_sync_conn(struct hci_conn *conn, __u16 handle)
+static bool hci_setup_sync_conn(struct hci_conn *conn, __u16 handle,
+				bool direct)
 {
 	struct hci_dev *hdev = conn->hdev;
 	struct hci_cp_setup_sync_conn cp;
@@ -428,7 +429,8 @@ static bool hci_setup_sync_conn(struct hci_conn *conn, __u16 handle)
 	conn->state = BT_CONNECT;
 	conn->out = true;
 
-	conn->attempt++;
+	if (!direct)
+		conn->attempt++;
 
 	cp.handle   = cpu_to_le16(handle);
 
@@ -438,6 +440,10 @@ static bool hci_setup_sync_conn(struct hci_conn *conn, __u16 handle)
 
 	switch (conn->setting & SCO_AIRMODE_MASK) {
 	case SCO_AIRMODE_TRANSP:
+		if (direct) {
+			param = &esco_param_msbc[0];
+			break;
+		}
 		if (!find_next_esco_param(conn, esco_param_msbc,
 					  ARRAY_SIZE(esco_param_msbc)))
 			return false;
@@ -461,7 +467,7 @@ static bool hci_setup_sync_conn(struct hci_conn *conn, __u16 handle)
 
 	cp.retrans_effort = param->retrans_effort;
 	cp.pkt_type = __cpu_to_le16(param->pkt_type);
-	cp.max_latency = __cpu_to_le16(param->max_latency);
+	cp.max_latency = cpu_to_le16(direct ? 12 : param->max_latency);
 
 	if (hci_send_cmd(hdev, HCI_OP_SETUP_SYNC_CONN, sizeof(cp), &cp) < 0)
 		return false;
@@ -483,6 +489,16 @@ bool hci_setup_sync(struct hci_conn *conn, __u16 handle)
 	int result;
 	struct conn_handle_t *conn_handle;
 
+	/* Consume the hint once without advancing the normal T2/T1 index. */
+	if (conn->sco_t2_12ms) {
+		conn->sco_t2_12ms = false;
+		if (conn->parent && (conn->hdev->commands[16] & 0x08) &&
+		    lmp_esco_2m_capable(conn->hdev) &&
+		    lmp_esco_2m_capable(conn->parent) &&
+		    hci_setup_sync_conn(conn, handle, true))
+			return true;
+	}
+
 	if (enhanced_sync_conn_capable(conn->hdev)) {
 		unsigned int count;
 
@@ -517,7 +533,7 @@ bool hci_setup_sync(struct hci_conn *conn, __u16 handle)
 		return result == 0;
 	}
 
-	return hci_setup_sync_conn(conn, handle);
+	return hci_setup_sync_conn(conn, handle, false);
 }
 
 struct le_conn_update_data {
@@ -1955,7 +1971,7 @@ static struct hci_link *hci_conn_link(struct hci_conn *parent,
 
 struct hci_conn *hci_connect_sco(struct hci_dev *hdev, int type, bdaddr_t *dst,
 				 __u16 setting, struct bt_codec *codec,
-				 u16 timeout)
+				 bool t2_12ms, u16 timeout)
 {
 	struct hci_conn *acl;
 	struct hci_conn *sco;
@@ -1967,6 +1983,10 @@ struct hci_conn *hci_connect_sco(struct hci_dev *hdev, int type, bdaddr_t *dst,
 		return acl;
 
 	sco = hci_conn_hash_lookup_ba(hdev, type, dst);
+	if (sco && (t2_12ms || sco->sco_t2_12ms)) {
+		hci_conn_drop(acl);
+		return ERR_PTR(-EBUSY);
+	}
 	if (!sco) {
 		sco = hci_conn_add_unset(hdev, type, dst, 0, HCI_ROLE_MASTER);
 		if (IS_ERR(sco)) {
@@ -1984,6 +2004,7 @@ struct hci_conn *hci_connect_sco(struct hci_dev *hdev, int type, bdaddr_t *dst,
 
 	sco->setting = setting;
 	sco->codec = *codec;
+	sco->sco_t2_12ms = t2_12ms;
 
 	if (acl->state == BT_CONNECTED &&
 	    (sco->state == BT_OPEN || sco->state == BT_CLOSED)) {
diff --git a/net/bluetooth/sco.c b/net/bluetooth/sco.c
index b553f3ab5..372cb69dd 100644
--- a/net/bluetooth/sco.c
+++ b/net/bluetooth/sco.c
@@ -66,6 +66,7 @@ struct sco_pinfo {
 	__u32		flags;
 	__u16		setting;
 	struct bt_codec codec;
+	bool t2_12ms;
 	struct sco_conn	*conn;
 	struct delayed_work	timeout_work;
 };
@@ -329,6 +330,7 @@ static int sco_connect(struct sock *sk)
 	bdaddr_t src, dst;
 	struct bt_codec codec;
 	__u16 setting;
+	bool t2_12ms;
 	int err, type;
 
 	lock_sock(sk);
@@ -336,6 +338,7 @@ static int sco_connect(struct sock *sk)
 	bacpy(&dst, &sco_pi(sk)->dst);
 	setting = sco_pi(sk)->setting;
 	codec = sco_pi(sk)->codec;
+	t2_12ms = sco_pi(sk)->t2_12ms;
 	release_sock(sk);
 
 	BT_DBG("%pMR -> %pMR", &src, &dst);
@@ -360,8 +363,14 @@ static int sco_connect(struct sock *sk)
 		break;
 	}
 
+	if (t2_12ms && (type != ESCO_LINK || codec.data_path ||
+			setting != BT_VOICE_TRANSPARENT_16BIT)) {
+		err = -EOPNOTSUPP;
+		goto unlock;
+	}
+
 	hcon = hci_connect_sco(hdev, type, &dst,
-			       setting, &codec,
+			       setting, &codec, t2_12ms,
 			       READ_ONCE(sk->sk_sndtimeo));
 	if (IS_ERR(hcon)) {
 		err = PTR_ERR(hcon);
@@ -1020,6 +1029,26 @@ static int sco_sock_setsockopt(struct socket *sock, int level, int optname,
 		assign_bit(BT_SK_DEFER_SETUP, &bt_sk(sk)->flags, opt);
 		break;
 
+	case SCO_SETUP_PREFERENCE:
+		if (level != SOL_SCO) {
+			err = -ENOPROTOOPT;
+			break;
+		}
+		if (optlen != sizeof(opt) ||
+		    (sk->sk_state != BT_OPEN && sk->sk_state != BT_BOUND)) {
+			err = -EINVAL;
+			break;
+		}
+		err = copy_safe_from_sockptr(&opt, sizeof(opt), optval, optlen);
+		if (err)
+			break;
+		if (opt > SCO_SETUP_T2_12MS) {
+			err = -EINVAL;
+			break;
+		}
+		sco_pi(sk)->t2_12ms = opt;
+		break;
+
 	case BT_VOICE:
 		if (sk->sk_state != BT_OPEN && sk->sk_state != BT_BOUND &&
 		    sk->sk_state != BT_CONNECT2) {
@@ -1128,6 +1157,7 @@ static int sco_sock_getsockopt_old(struct socket *sock, int optname,
 	struct sock *sk = sock->sk;
 	struct sco_options opts;
 	struct sco_conninfo cinfo;
+	u32 pref;
 	int err = 0;
 	size_t len;
 
@@ -1138,6 +1168,13 @@ static int sco_sock_getsockopt_old(struct socket *sock, int optname,
 	lock_sock(sk);
 
 	switch (optname) {
+	case SCO_SETUP_PREFERENCE:
+		pref = sco_pi(sk)->t2_12ms;
+		len = min(len, sizeof(pref));
+		if (copy_to_iter(&pref, len, &opt->iter_out) != len)
+			err = -EFAULT;
+		break;
+
 	case SCO_OPTIONS:
 		if (sk->sk_state != BT_CONNECTED &&
 		    !(sk->sk_state == BT_CONNECT2 &&
