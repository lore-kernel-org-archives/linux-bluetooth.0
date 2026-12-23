Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029632;
	b=p9y7ACzUxCv1VKH68F+jbvzgrWAZnTKOIAwFxYsrwHrunzRBjWaJXZhKDsfdA6LNDR/R
	 sktsQAbnE3FFKSt43vtZO2Uqz5TwbcFiw8vfiQd66oVWCvppKJuNaTQmP8ru3+cyJoMOd
	 nTrG8I5/maND3Br/ztkCtswMeCLulAFDCh02RBmCHlhtzBzjyIZnrz6x7gLdBHNsWpO0k
	 9guKGYkrron3ZNN2AYA84385mZFsvvkNMSEF0a9US15//qBNdfKV8VkGt81X9Vthu3BsE
	 O1U3jsQQqxb9UgJS3QwiW3mYUwMeNX6XdjLWPMBldSfJUQPP/PnHqS63uEBfAuQpc1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6cMzTnD8BLj1BqX6Se8ZqAY8fVyAf4/U94TrLhKqtAk=;
	b=WCr6fUhNF619qjPdDRKNjYcmMNMa2jskycAP3/VgQJXzewcU7ZYzyCcx97B4TzBRZrRX
	 YQ8RCs0VCFgJ1MYbygvtIPUn47e2zNX85SWiWuJog5Kkws9GQsxb3sN/INqYFuifuiEys
	 BlD/orquGZtxw/8UX3Drq9QO9vXojD2/vZ+9p2IkDpCOkacyG127TarS9yAxjJ1xFtzLr
	 s1KQyq60amOgAI1x2GSsciUgIier79f5BqnMvWn7nQ8d/yvpkKRSto1mVQo7Gn6tH9uHA
	 CYIvAXr9d9E6il54A7oMUneTUjlyY85AiVooJTnLgp9Lc8iwQBVkagTpnIOFLOc4Krw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o45F9IjL;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 888B1606A338
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 12:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 888B1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o45F9IjL
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f076c2b102so180256f8f.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 04:40:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798029630; x=1798634430; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6cMzTnD8BLj1BqX6Se8ZqAY8fVyAf4/U94TrLhKqtAk=;
        b=o45F9IjLMbxPdOiOFU+z+/47IrSypD5Cx5I4IhZl0E0gK5m903sX0cGEnIKDcJ0jbm
         3NkxDA7u9kPjql9k0vVHhV0PW1AXtpAwtPY1qdth+t0w57yoSKrKzO59VMXgAO+i1YIA
         e+xIbvkhntjgUkTeilhn0orSMmEmhY5+R7n4iYOjXhRvKbZz8/dco/NldGgEkhbesFHu
         UQ5ZuaItwEqsNqzn5fl+c++QnCUZFmegE446g7SdF72TgEuXQ1tNF8Fi634GZpoQLMLM
         8TpnXgvjUI6OvR4x0TZ9QLrDBNdyJXwGhasIQ3iYMFZ3WYQC89MA7EK74m8xTF7WH+ne
         XflQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029630; x=1798634430;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6cMzTnD8BLj1BqX6Se8ZqAY8fVyAf4/U94TrLhKqtAk=;
        b=ZKH/7os7VmJSCFGm+i98r/TRUvX5bRsWkBX0WJUK22rGG3SWYBaU69JO3/6P3yC5cY
         qWGHpPnKFd4nFh3FPQd4N2CnHInVVpmBFNnH3wo/34HezpsdGIKFklTyYpEwQJiyjLO+
         95vfSp7avN9Wqa6xPVsjTrxxnGrXR84wOoZKGAwTaKUy4Rvc8Qj1gSV2ak0St43Gg4Z0
         0O6pp+YAQe2hGsm7tE00JMP57csi5Y0hvRLs12VfCY8cOcR+TEoQWy9mks/H92Nk1P3Q
         4pgbPqb4WDrTX8LTLSSEK8MtjmLhHz1sRx7F2Oy/un9qhiMT3AEPhoKFHilXu111CKOm
         yXSQ==
X-Gm-Message-State: AB4q+uF2q4TyyvjwPX6tawYpp7RMsPGf4spHUMkcgDPMO3qY+3vS5ciq
	hKA9lc7+2QXoNvseY4J4NnMPkDORGV2ef3ZZftd6p9N38UXvyWjRFBPWeJgjM2C4
X-Gm-Gg: AZFdTZfrXxQVSkkAsqG+iWotdptQz1dZ9EhYdlmMjl1IrdL051MugfKUPNtbfd3VkuL
	8f4NJxWcTgfPefgisLmnSrYUOB85jYCx/0TAiIRrGj6Pb3Wr4ESUjz9U1if86Qh+bfxHjhMOaTx
	q7aHAOuJTcGdm9+GTgDyFjsTQ6wu1KrLye5SKvNOned6y8VD5fTS20Sqb/oSD7RGaR8yx7xFeNG
	FndH/iI5kOKpHyK6oRyu+9nsViYQiBPy4eQWaNHlD5a3C1TNOiTDCfBEtX2mE35TpnUVOYoQGhJ
	nu/PA065P23EUVZENaCxEzRS8KT//ndWrxbXUVR4JJDxCD1+DNd5bL/MuzP6nhMyWcqSF6Xsr5m
	APwHERd4PH24QoNeITEv1csGlnh8fc5wgAJSkGNg6H16NbiO09/1DecrYU6RuHSuBJr7LTZQtwW
	DTjKpIkhEOhpLuFLii3QdSn/qpDwC/Xa/ImBfJsp5T6DQQobbfrxztq+nDdtG82oPn3wSuky49S
	HNxnRnYwUVAcVWeGcsWKMOahnRwXBaTFtYH6AZ+yrfhVzNmQwdgmjgmCeqPaQlR4Bg3DTXTmZou
	suZiSx0WslHFlpt/RZkgs3QhaNaykWzsEoHJQl/GL8+hTMTRVhjSISO/AXgzk3QJafbI1eLdsBc
	=
X-Received: by 2002:a05:6000:4543:b0:48e:6675:3a77 with SMTP id ffacd0b85a97d-4effbc9901fmr7128022f8f.3.1798029629528;
        Wed, 23 Dec 2026 04:40:29 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3bc:c900:ec0f:ed9a:49d5:69e7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea1423fsm5732930f8f.0.2026.12.23.04.40.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:40:29 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v2 3/6] Bluetooth: PA: Add periodic advertising sockets
Date: Wed, 23 Dec 2026 13:40:17 +0100
Message-ID: <20261223124020.355308-4-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223124020.355308-1-rolandschober1968@gmail.com>
References: <20261223124020.355308-1-rolandschober1968@gmail.com>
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

Periodic advertising can only be started by an ISO broadcast socket so
far, as the train of a BIG. Add a socket for a train of its own:

  sk = socket(AF_BLUETOOTH, SOCK_SEQPACKET, BTPROTO_PA);
  bind(sk, ...);                  local address and advertising SID
  setsockopt(sk, SOL_BLUETOOTH, BT_PA_PARAMS, ...);
  setsockopt(sk, SOL_BLUETOOTH, BT_PA_ADV_DATA, ...);
  connect(sk, ...);               BDADDR_ANY: start the train
  close(sk);                      end it

A socket is one train. bind() selects the controller by its address, as
the other sockets do. BT_PA_PARAMS takes the periodic advertising
interval, in the units of the HCI command, and the parameters of
Periodic Advertising with Responses, which are refused until a later
patch adds it. Its struct starts with a version, so that fields can be
added at its end, and has no padding: its reserved octet is 0, as are
the fields of the subevents of a train without subevents.
BT_PA_ADV_DATA takes the data of the advertising set which announces
the train. The advertising is neither connectable nor scannable, on the
LE 1M PHY and without a timeout. The periodic advertising data stays
empty until a later patch adds sendmsg() for it.

A controller has one train, and none while something else advertises:
connect() fails with -EBUSY while there is a train, an advertising
instance, Set Advertising, a mesh transmission or a BIG which the
controller sends. HCI_LE_PA_TRAIN is set from connect() until the set
of the train is removed, for the checks the other way round, which the
next patch adds.

connect() queues one function which checks this again, as what was
queued before has run by then, adds the advertising set as instance 1,
sets it up and enables it and its train. If a step fails, connect()
fails with that error and the set is removed again. Nothing is kept for
a second try, and nothing of a train exists before connect() or after
close(). close() queues the removal of the set.

Suspend, power off and Set Low Energy off end the train before they go
on, from where they hold the cmd_sync lock: the socket gets an error
and the set is removed. The close of a controller, as for a reset after
a hardware error, ends it as well and forgets the set, which the
controller loses. What is still queued for a train does nothing once it
runs, as it belongs to a socket which has no train anymore.

As for a BIG, MGMT sends Advertising Removed for the instance when its
set is removed.

The sockets are an experimental feature, enabled over MGMT as the ISO
sockets are:

  8268b0a5-0073-4844-8342-88faa9d82204

The synchronization to the train of a remote device, connect() to its
address, is not supported.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/bluetooth.h |  37 +-
 include/net/bluetooth/hci.h       |   1 +
 include/net/bluetooth/pa.h        |  42 ++
 net/bluetooth/Makefile            |   2 +-
 net/bluetooth/af_bluetooth.c      |   4 +
 net/bluetooth/hci_sync.c          |   9 +
 net/bluetooth/mgmt.c              |  76 +++-
 net/bluetooth/pa.c                | 688 ++++++++++++++++++++++++++++++
 8 files changed, 855 insertions(+), 4 deletions(-)
 create mode 100644 include/net/bluetooth/pa.h
 create mode 100644 net/bluetooth/pa.c

diff --git a/include/net/bluetooth/bluetooth.h b/include/net/bluetooth/bluetooth.h
index 777bc1a0336b..fa8acfb9b04b 100644
--- a/include/net/bluetooth/bluetooth.h
+++ b/include/net/bluetooth/bluetooth.h
@@ -55,7 +55,8 @@
 #define BTPROTO_HIDP	6
 #define BTPROTO_AVDTP	7
 #define BTPROTO_ISO	8
-#define BTPROTO_LAST	BTPROTO_ISO
+#define BTPROTO_PA	9
+#define BTPROTO_LAST	BTPROTO_PA
 
 #define SOL_HCI		0
 #define SOL_L2CAP	6
@@ -358,6 +359,9 @@ struct bt_codecs {
 
 #define BT_SCM_PKT_SEQNUM	0x05
 
+#define BT_PA_PARAMS		23
+#define BT_PA_ADV_DATA		24
+
 __printf(1, 2)
 void bt_info(const char *fmt, ...);
 __printf(1, 2)
@@ -775,6 +779,37 @@ static inline bool iso_inited(void)
 }
 #endif
 
+#if IS_ENABLED(CONFIG_BT_LE)
+int pa_init(void);
+int pa_exit(void);
+bool pa_inited(void);
+void pa_train_end_sync(struct hci_dev *hdev, u8 reason);
+void pa_train_drop(struct hci_dev *hdev);
+#else
+static inline int pa_init(void)
+{
+	return 0;
+}
+
+static inline int pa_exit(void)
+{
+	return 0;
+}
+
+static inline bool pa_inited(void)
+{
+	return false;
+}
+
+static inline void pa_train_end_sync(struct hci_dev *hdev, u8 reason)
+{
+}
+
+static inline void pa_train_drop(struct hci_dev *hdev)
+{
+}
+#endif
+
 int mgmt_init(void);
 void mgmt_exit(void);
 void mgmt_cleanup(struct sock *sk);
diff --git a/include/net/bluetooth/hci.h b/include/net/bluetooth/hci.h
index 762c9d052cba..a18891197682 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -458,6 +458,7 @@ enum {
 	HCI_LE_ADV,
 	HCI_LE_ADV_0,
 	HCI_LE_PER_ADV,
+	HCI_LE_PA_TRAIN,
 	HCI_LE_SCAN,
 	HCI_SSP_ENABLED,
 	HCI_SC_ENABLED,
diff --git a/include/net/bluetooth/pa.h b/include/net/bluetooth/pa.h
new file mode 100644
index 000000000000..86b693d26404
--- /dev/null
+++ b/include/net/bluetooth/pa.h
@@ -0,0 +1,42 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * BlueZ - Bluetooth protocol stack for Linux
+ */
+
+#ifndef __PA_H
+#define __PA_H
+
+/* A socket is one periodic advertising train. bind() takes the address of
+ * the controller and the advertising SID of the train, connect() to
+ * BDADDR_ANY starts the train on that controller.
+ */
+struct sockaddr_pa {
+	sa_family_t	pa_family;
+	bdaddr_t	pa_bdaddr;
+	__u8		pa_bdaddr_type;
+	__u8		pa_sid;
+};
+
+/* BT_PA_PARAMS, in the units of LE Set Periodic Advertising Parameters. With
+ * num_subevents 0 the train is plain periodic advertising, and the other
+ * fields of the subevents are 0. Otherwise it is Periodic Advertising with
+ * Responses.
+ *
+ * New fields are added at the end of this struct: version tells which
+ * fields are valid. Reserved fields are 0.
+ */
+#define BT_PA_PARAMS_VERSION_1	0x0001
+
+struct bt_pa_params {
+	__u16	version;
+	__u16	min_interval;		/* 1.25 ms */
+	__u16	max_interval;		/* 1.25 ms */
+	__u8	num_subevents;
+	__u8	subevent_interval;	/* 1.25 ms */
+	__u8	response_slot_delay;	/* 1.25 ms */
+	__u8	response_slot_spacing;	/* 0.125 ms */
+	__u8	num_response_slots;
+	__u8	reserved;
+};
+
+#endif /* __PA_H */
diff --git a/net/bluetooth/Makefile b/net/bluetooth/Makefile
index b78ad98864d4..f7db093631cc 100644
--- a/net/bluetooth/Makefile
+++ b/net/bluetooth/Makefile
@@ -19,7 +19,7 @@ bluetooth-y := af_bluetooth.o hci_core.o hci_conn.o hci_event.o mgmt.o \
 bluetooth-$(CONFIG_DEV_COREDUMP) += coredump.o
 
 bluetooth-$(CONFIG_BT_BREDR) += sco.o
-bluetooth-$(CONFIG_BT_LE) += iso.o
+bluetooth-$(CONFIG_BT_LE) += iso.o pa.o
 bluetooth-$(CONFIG_BT_LEDS) += leds.o
 bluetooth-$(CONFIG_BT_MSFTEXT) += msft.o
 bluetooth-$(CONFIG_BT_AOSPEXT) += aosp.o
diff --git a/net/bluetooth/af_bluetooth.c b/net/bluetooth/af_bluetooth.c
index 103d61d13fbf..1b6e67d4acf1 100644
--- a/net/bluetooth/af_bluetooth.c
+++ b/net/bluetooth/af_bluetooth.c
@@ -53,6 +53,7 @@ static const char *const bt_key_strings[BT_MAX_PROTO] = {
 	"sk_lock-AF_BLUETOOTH-BTPROTO_HIDP",
 	"sk_lock-AF_BLUETOOTH-BTPROTO_AVDTP",
 	"sk_lock-AF_BLUETOOTH-BTPROTO_ISO",
+	"sk_lock-AF_BLUETOOTH-BTPROTO_PA",
 };
 
 static struct lock_class_key bt_slock_key[BT_MAX_PROTO];
@@ -66,6 +67,7 @@ static const char *const bt_slock_key_strings[BT_MAX_PROTO] = {
 	"slock-AF_BLUETOOTH-BTPROTO_HIDP",
 	"slock-AF_BLUETOOTH-BTPROTO_AVDTP",
 	"slock-AF_BLUETOOTH-BTPROTO_ISO",
+	"slock-AF_BLUETOOTH-BTPROTO_PA",
 };
 
 void bt_sock_reclassify_lock(struct sock *sk, int proto)
@@ -993,6 +995,8 @@ static int __init bt_init(void)
 
 static void __exit bt_exit(void)
 {
+	pa_exit();
+
 	iso_exit();
 
 	mgmt_exit();
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index c7742d03f3e2..f59d9dcc7513 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -6369,6 +6369,9 @@ int hci_dev_close_sync(struct hci_dev *hdev)
 	 */
 	drain_workqueue(hdev->workqueue);
 
+	/* The train of a PA socket ends with the controller */
+	pa_train_drop(hdev);
+
 	hci_dev_lock(hdev);
 
 	hci_discovery_set_state(hdev, DISCOVERY_STOPPED);
@@ -6838,6 +6841,9 @@ static int hci_power_off_sync(struct hci_dev *hdev)
 			goto out;
 	}
 
+	/* The train of a PA socket ends before the sets are cleared */
+	pa_train_end_sync(hdev, HCI_ERROR_REMOTE_POWER_OFF);
+
 	err = hci_clear_adv_sync(hdev, NULL, false);
 	if (err)
 		goto out;
@@ -7309,6 +7315,9 @@ int hci_suspend_sync(struct hci_dev *hdev)
 	/* Mark device as suspended */
 	hdev->suspended = true;
 
+	/* The train of a PA socket ends before the controller sleeps */
+	pa_train_end_sync(hdev, HCI_ERROR_REMOTE_POWER_OFF);
+
 	/* Pause discovery if not already stopped */
 	hci_pause_discovery_sync(hdev);
 
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 51dea11b269f..41e05992a951 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -2244,6 +2244,9 @@ static int set_le_sync(struct hci_dev *hdev, void *data)
 	mutex_unlock(&hdev->mgmt_pending_lock);
 
 	if (!val) {
+		/* The train of a PA socket ends with Low Energy */
+		pa_train_end_sync(hdev, HCI_ERROR_LOCAL_HOST_TERM);
+
 		hci_clear_adv_instance_sync(hdev, NULL, 0x00, true);
 
 		if (hci_dev_test_flag(hdev, HCI_LE_ADV))
@@ -4831,6 +4834,12 @@ static const u8 iso_socket_uuid[16] = {
 	0x6a, 0x49, 0xe0, 0x05, 0x88, 0xf1, 0xba, 0x6f,
 };
 
+/* 8268b0a5-0073-4844-8342-88faa9d82204 */
+static const u8 pa_socket_uuid[16] = {
+	0x04, 0x22, 0xd8, 0xa9, 0xfa, 0x88, 0x42, 0x83,
+	0x44, 0x48, 0x73, 0x00, 0xa5, 0xb0, 0x68, 0x82,
+};
+
 /* 2ce463d7-7a03-4d8d-bf05-5f24e8f36e76 */
 static const u8 mgmt_mesh_uuid[16] = {
 	0x76, 0x6e, 0xf3, 0xe8, 0x24, 0x5f, 0x05, 0xbf,
@@ -4848,8 +4857,8 @@ static int read_exp_features_info(struct sock *sk, struct hci_dev *hdev,
 
 	bt_dev_dbg(hdev, "sock %p", sk);
 
-	/* Enough space for 7 features */
-	len = sizeof(*rp) + (sizeof(rp->features[0]) * 7);
+	/* Enough space for 8 features */
+	len = sizeof(*rp) + (sizeof(rp->features[0]) * 8);
 	rp = kzalloc(len, GFP_KERNEL);
 	if (!rp)
 		return -ENOMEM;
@@ -4903,6 +4912,13 @@ static int read_exp_features_info(struct sock *sk, struct hci_dev *hdev,
 		idx++;
 	}
 
+	if (IS_ENABLED(CONFIG_BT_LE)) {
+		flags = pa_inited() ? BIT(0) : 0;
+		memcpy(rp->features[idx].uuid, pa_socket_uuid, 16);
+		rp->features[idx].flags = cpu_to_le32(flags);
+		idx++;
+	}
+
 	if (hdev && lmp_le_capable(hdev)) {
 		if (hci_dev_test_flag(hdev, HCI_MESH_EXPERIMENTAL))
 			flags = BIT(0);
@@ -5320,6 +5336,61 @@ static int set_iso_socket_func(struct sock *sk, struct hci_dev *hdev,
 
 	return err;
 }
+
+static int set_pa_socket_func(struct sock *sk, struct hci_dev *hdev,
+			      struct mgmt_cp_set_exp_feature *cp, u16 data_len)
+{
+	struct mgmt_rp_set_exp_feature rp;
+	bool val, changed = false;
+	int err;
+
+	/* Command requires to use the non-controller index */
+	if (hdev)
+		return mgmt_cmd_status(sk, hdev->id,
+				       MGMT_OP_SET_EXP_FEATURE,
+				       MGMT_STATUS_INVALID_INDEX);
+
+	/* Parameters are limited to a single octet */
+	if (data_len != MGMT_SET_EXP_FEATURE_SIZE + 1)
+		return mgmt_cmd_status(sk, MGMT_INDEX_NONE,
+				       MGMT_OP_SET_EXP_FEATURE,
+				       MGMT_STATUS_INVALID_PARAMS);
+
+	/* Only boolean on/off is supported */
+	if (cp->param[0] != 0x00 && cp->param[0] != 0x01)
+		return mgmt_cmd_status(sk, MGMT_INDEX_NONE,
+				       MGMT_OP_SET_EXP_FEATURE,
+				       MGMT_STATUS_INVALID_PARAMS);
+
+	val = cp->param[0] ? true : false;
+	if (val)
+		err = pa_init();
+	else
+		err = pa_exit();
+
+	/* -EALREADY: the sockets were enabled or disabled already */
+	if (err && err != -EALREADY)
+		return mgmt_cmd_status(sk, MGMT_INDEX_NONE,
+				       MGMT_OP_SET_EXP_FEATURE,
+				       mgmt_status(err));
+
+	if (!err)
+		changed = true;
+
+	memcpy(rp.uuid, pa_socket_uuid, 16);
+	rp.flags = cpu_to_le32(val ? BIT(0) : 0);
+
+	hci_sock_set_flag(sk, HCI_MGMT_EXP_FEATURE_EVENTS);
+
+	err = mgmt_cmd_complete(sk, MGMT_INDEX_NONE,
+				MGMT_OP_SET_EXP_FEATURE, 0,
+				&rp, sizeof(rp));
+
+	if (changed)
+		exp_feature_changed(hdev, pa_socket_uuid, val, sk);
+
+	return err;
+}
 #endif
 
 static const struct mgmt_exp_feature {
@@ -5337,6 +5408,7 @@ static const struct mgmt_exp_feature {
 	EXP_FEAT(le_simultaneous_roles_uuid, set_le_simultaneous_roles_func),
 #ifdef CONFIG_BT_LE
 	EXP_FEAT(iso_socket_uuid, set_iso_socket_func),
+	EXP_FEAT(pa_socket_uuid, set_pa_socket_func),
 #endif
 
 	/* end with a null feature */
diff --git a/net/bluetooth/pa.c b/net/bluetooth/pa.c
new file mode 100644
index 000000000000..e92e806cb870
--- /dev/null
+++ b/net/bluetooth/pa.c
@@ -0,0 +1,688 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * BlueZ - Bluetooth protocol stack for Linux
+ *
+ * Periodic advertising sockets: a socket is the periodic advertising train
+ * which its controller sends.
+ */
+
+#include <linux/module.h>
+
+#include <net/bluetooth/bluetooth.h>
+#include <net/bluetooth/hci_core.h>
+#include <net/bluetooth/mgmt.h>
+#include <net/bluetooth/pa.h>
+
+/* The advertising instance of the train. A controller has one train and
+ * nothing else which advertises while it has one, so this one is free.
+ */
+#define PA_INSTANCE	0x01
+
+#define PA_CONN_TIMEOUT	(HZ * 20)
+
+static const struct proto_ops pa_sock_ops;
+
+static struct bt_sock_list pa_sk_list = {
+	.lock = __RW_LOCK_UNLOCKED(pa_sk_list.lock)
+};
+
+struct pa_pinfo {
+	struct bt_sock		bt;
+	bdaddr_t		src;
+	__u8			src_type;
+	__u8			sid;
+	struct bt_pa_params	params;
+	__u8			adv_data[HCI_MAX_EXT_AD_LENGTH];
+	__u8			adv_data_len;
+	struct hci_dev		*hdev;	/* From connect() to release() */
+
+	/* Under hdev->lock: the socket has the train of hdev, from connect()
+	 * until the train ends, and the advertising set of the train once
+	 * its start has added it.
+	 */
+	bool			train;
+	bool			has_set;
+};
+
+#define pa_pi(sk) ((struct pa_pinfo *)sk)
+
+/* The socket which has the train of a controller, with hdev->lock held */
+static struct sock *pa_train_sk(struct hci_dev *hdev)
+{
+	struct sock *sk;
+
+	read_lock(&pa_sk_list.lock);
+
+	sk_for_each(sk, &pa_sk_list.head) {
+		if (pa_pi(sk)->hdev == hdev && pa_pi(sk)->train)
+			break;
+	}
+
+	read_unlock(&pa_sk_list.lock);
+
+	return sk;
+}
+
+/* The controller has no train anymore, with hdev->lock held: the next one
+ * may start.
+ */
+static void pa_train_free(struct hci_dev *hdev, bool has_set)
+{
+	if (has_set)
+		hci_remove_adv_instance(hdev, PA_INSTANCE);
+
+	hci_dev_clear_flag(hdev, HCI_LE_PA_TRAIN);
+}
+
+static int pa_stop_sync(struct hci_dev *hdev, void *data)
+{
+	struct adv_info *adv;
+
+	/* Power off and Set Low Energy off have removed the set already */
+	hci_dev_lock(hdev);
+	adv = hci_find_adv_instance(hdev, PA_INSTANCE);
+	hci_dev_unlock(hdev);
+
+	if (!adv)
+		return 0;
+
+	/* Disables the advertising set and its train before removing it */
+	return hci_remove_ext_adv_instance_sync(hdev, PA_INSTANCE, NULL);
+}
+
+static void pa_stop_complete(struct hci_dev *hdev, void *data, int err)
+{
+	/* Dequeued by pa_train_end(), which removes the set itself */
+	if (err == -ECANCELED)
+		return;
+
+	hci_dev_lock(hdev);
+	pa_train_free(hdev, true);
+	hci_dev_unlock(hdev);
+}
+
+/* The train of a socket ends, with hdev->lock held. Its advertising set is
+ * removed if it has one, behind what is queued already, and the next train
+ * may start after that.
+ */
+static void pa_train_stop(struct sock *sk)
+{
+	struct pa_pinfo *pi = pa_pi(sk);
+	struct hci_dev *hdev = pi->hdev;
+	bool has_set = pi->has_set;
+
+	pi->train = false;
+	pi->has_set = false;
+
+	/* A controller which is down has lost the set already */
+	if (has_set &&
+	    !hci_cmd_sync_queue(hdev, pa_stop_sync, NULL, pa_stop_complete))
+		return;
+
+	pa_train_free(hdev, has_set);
+}
+
+/* The train of a socket has ended: the socket gets the error */
+static void pa_sock_ended(struct sock *sk, int err)
+{
+	lock_sock(sk);
+	sk->sk_state = BT_CLOSED;
+	sk->sk_err = err;
+	sk->sk_state_change(sk);
+	sk_error_report(sk);
+	release_sock(sk);
+}
+
+/* End the train of a controller, with hci_req_sync_lock() held: from the
+ * cmd_sync queue or where the controller is suspended or closed, which
+ * cannot wait for what is queued. The socket gets the error of @reason.
+ * With @remove the advertising set of the train is removed from the
+ * controller, otherwise only forgotten.
+ *
+ * What is queued for the train does nothing once it runs: the start, the
+ * data of the socket and the removal of the set, which is dequeued here.
+ */
+static void pa_train_end(struct hci_dev *hdev, u8 reason, bool remove)
+{
+	struct sock *sk;
+	bool has_set;
+
+	hci_dev_lock(hdev);
+
+	if (!hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN)) {
+		hci_dev_unlock(hdev);
+		return;
+	}
+
+	/* The removal of the set of a train whose socket was closed */
+	has_set = hci_cmd_sync_dequeue(hdev, pa_stop_sync, NULL, NULL);
+
+	sk = pa_train_sk(hdev);
+	if (sk) {
+		bt_dev_dbg(hdev, "sk %p reason 0x%2.2x", sk, reason);
+
+		has_set = pa_pi(sk)->has_set;
+		pa_pi(sk)->train = false;
+		pa_pi(sk)->has_set = false;
+		pa_sock_ended(sk, bt_to_errno(reason));
+	}
+
+	hci_dev_unlock(hdev);
+
+	if (has_set && remove)
+		pa_stop_sync(hdev, NULL);
+
+	hci_dev_lock(hdev);
+	pa_train_free(hdev, has_set);
+	hci_dev_unlock(hdev);
+}
+
+/* Suspend, power off and Set Low Energy off */
+void pa_train_end_sync(struct hci_dev *hdev, u8 reason)
+{
+	pa_train_end(hdev, reason, true);
+}
+
+/* The controller is closed, without power off before: the set is gone with
+ * the reset of the controller when it is opened again.
+ */
+void pa_train_drop(struct hci_dev *hdev)
+{
+	pa_train_end(hdev, HCI_ERROR_LOCAL_HOST_TERM, false);
+}
+
+/* A BIS of a BIG which the controller sends, in any state: a BIG takes its
+ * advertising set when it is set up, not when it is bound.
+ */
+static bool pa_has_big(struct hci_dev *hdev)
+{
+	struct hci_conn *c;
+	bool found = false;
+
+	rcu_read_lock();
+
+	list_for_each_entry_rcu(c, &hdev->conn_hash.list, list) {
+		if (c->type == BIS_LINK && c->role == HCI_ROLE_MASTER) {
+			found = true;
+			break;
+		}
+	}
+
+	rcu_read_unlock();
+
+	return found;
+}
+
+/* Nothing else advertises on the controller, with hdev->lock held: no
+ * Set Advertising, advertising instance, mesh transmission or BIG.
+ */
+static int pa_adv_check(struct hci_dev *hdev)
+{
+	if (!hci_dev_test_flag(hdev, HCI_LE_ENABLED))
+		return -EOPNOTSUPP;
+
+	if (hci_dev_test_flag(hdev, HCI_ADVERTISING) ||
+	    hci_dev_test_flag(hdev, HCI_LE_ADV) ||
+	    hdev->adv_instance_cnt || !list_empty(&hdev->mesh_pending) ||
+	    pa_has_big(hdev))
+		return -EBUSY;
+
+	return 0;
+}
+
+static int pa_start_sync(struct hci_dev *hdev, void *data)
+{
+	struct sock *sk = data;
+	struct pa_pinfo *pi = pa_pi(sk);
+	struct bt_pa_params params;
+	struct adv_info *adv;
+	int err;
+
+	hci_dev_lock(hdev);
+
+	/* The socket was closed or the train was ended meanwhile */
+	if (!pi->train) {
+		hci_dev_unlock(hdev);
+		return -ECANCELED;
+	}
+
+	/* What was queued before connect() has run by now */
+	err = pa_adv_check(hdev);
+	if (err) {
+		hci_dev_unlock(hdev);
+		return err;
+	}
+
+	adv = hci_add_per_instance(hdev, PA_INSTANCE, pi->sid,
+				   MGMT_ADV_FLAG_SEC_1M, 0, NULL,
+				   hdev->le_adv_min_interval,
+				   hdev->le_adv_max_interval);
+	if (IS_ERR(adv)) {
+		hci_dev_unlock(hdev);
+		return PTR_ERR(adv);
+	}
+
+	adv->pending = false;
+	hci_set_adv_instance_data(hdev, PA_INSTANCE, pi->adv_data_len,
+				  pi->adv_data, 0, NULL);
+
+	/* Written even if there is none: with one set, the set is the one of
+	 * Set Advertising too, which leaves its data in it.
+	 */
+	adv->adv_data_changed = true;
+	pi->has_set = true;
+
+	/* Not changed anymore once connect() was called */
+	params = pi->params;
+
+	hci_dev_unlock(hdev);
+
+	return hci_start_per_adv_sync(hdev, PA_INSTANCE, pi->sid, 0, NULL,
+				      MGMT_ADV_FLAG_SEC_1M,
+				      params.min_interval,
+				      params.max_interval, 0);
+}
+
+static void pa_start_complete(struct hci_dev *hdev, void *data, int err)
+{
+	struct sock *sk = data;
+
+	bt_dev_dbg(hdev, "sk %p err %d", sk, err);
+
+	/* Closed or ended meanwhile, or the controller is unregistered */
+	if (err == -ECANCELED)
+		goto put;
+
+	hci_dev_lock(hdev);
+
+	if (!pa_pi(sk)->train)
+		goto unlock;
+
+	if (err) {
+		/* An HCI status or an error */
+		pa_train_stop(sk);
+		pa_sock_ended(sk, err > 0 ? bt_to_errno(err) : -err);
+		goto unlock;
+	}
+
+	lock_sock(sk);
+	sk->sk_state = BT_CONNECTED;
+	sk->sk_state_change(sk);
+	release_sock(sk);
+
+unlock:
+	hci_dev_unlock(hdev);
+put:
+	sock_put(sk);
+}
+
+static int pa_start(struct sock *sk, struct hci_dev *hdev)
+{
+	struct pa_pinfo *pi = pa_pi(sk);
+	int err;
+
+	hci_dev_lock(hdev);
+
+	if (!hdev_is_powered(hdev)) {
+		err = -ENETDOWN;
+		goto unlock;
+	}
+
+	if (!ext_adv_capable(hdev) || !per_adv_capable(hdev)) {
+		err = -EOPNOTSUPP;
+		goto unlock;
+	}
+
+	/* One train on a controller, and nothing else which advertises */
+	if (hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN)) {
+		err = -EBUSY;
+		goto unlock;
+	}
+
+	err = pa_adv_check(hdev);
+	if (err)
+		goto unlock;
+
+	/* The set of the train is added once the start runs, after what
+	 * was queued before.
+	 */
+	sock_hold(sk);
+	err = hci_cmd_sync_queue(hdev, pa_start_sync, sk, pa_start_complete);
+	if (err) {
+		sock_put(sk);
+		goto unlock;
+	}
+
+	/* From here on nothing else starts to advertise */
+	hci_dev_set_flag(hdev, HCI_LE_PA_TRAIN);
+	pi->train = true;
+
+unlock:
+	hci_dev_unlock(hdev);
+	return err;
+}
+
+static int pa_sock_connect(struct socket *sock, struct sockaddr_unsized *addr,
+			   int alen, int flags)
+{
+	struct sockaddr_pa *sa = (struct sockaddr_pa *)addr;
+	struct sock *sk = sock->sk;
+	struct hci_dev *hdev;
+	int err;
+
+	if (alen < sizeof(*sa) || addr->sa_family != AF_BLUETOOTH)
+		return -EINVAL;
+
+	/* The synchronization to the train of a remote device is not
+	 * supported.
+	 */
+	if (bacmp(&sa->pa_bdaddr, BDADDR_ANY))
+		return -EOPNOTSUPP;
+
+	lock_sock(sk);
+
+	if (sk->sk_state != BT_BOUND) {
+		err = -EBADFD;
+		goto done;
+	}
+
+	hdev = hci_get_route(BDADDR_ANY, &pa_pi(sk)->src, pa_pi(sk)->src_type);
+	if (!hdev) {
+		err = -EHOSTUNREACH;
+		goto done;
+	}
+
+	pa_pi(sk)->hdev = hdev;
+	sk->sk_state = BT_CONNECT;
+
+	/* hdev->lock is taken before the lock of a socket */
+	release_sock(sk);
+
+	err = pa_start(sk, hdev);
+
+	lock_sock(sk);
+
+	if (err) {
+		sk->sk_state = BT_BOUND;
+		pa_pi(sk)->hdev = NULL;
+		hci_dev_put(hdev);
+		goto done;
+	}
+
+	/* The start may have failed already */
+	err = sock_error(sk);
+	if (!err)
+		err = bt_sock_wait_state(sk, BT_CONNECTED,
+					 sock_sndtimeo(sk, flags & O_NONBLOCK));
+
+done:
+	release_sock(sk);
+	return err;
+}
+
+static int pa_sock_bind(struct socket *sock, struct sockaddr_unsized *addr,
+			int addr_len)
+{
+	struct sockaddr_pa *sa = (struct sockaddr_pa *)addr;
+	struct sock *sk = sock->sk;
+	int err = 0;
+
+	if (!addr || addr_len < sizeof(*sa) || addr->sa_family != AF_BLUETOOTH)
+		return -EINVAL;
+
+	if (!bdaddr_type_is_le(sa->pa_bdaddr_type) || sa->pa_sid > 0x0f)
+		return -EINVAL;
+
+	lock_sock(sk);
+
+	if (sk->sk_state != BT_OPEN) {
+		err = -EBADFD;
+		goto done;
+	}
+
+	bacpy(&pa_pi(sk)->src, &sa->pa_bdaddr);
+	pa_pi(sk)->src_type = sa->pa_bdaddr_type;
+	pa_pi(sk)->sid = sa->pa_sid;
+	sk->sk_state = BT_BOUND;
+
+done:
+	release_sock(sk);
+	return err;
+}
+
+static bool pa_params_valid(const struct bt_pa_params *params)
+{
+	if (params->version != BT_PA_PARAMS_VERSION_1 || params->reserved ||
+	    params->min_interval < 0x0006 ||
+	    params->min_interval > params->max_interval)
+		return false;
+
+	/* The fields of the subevents are 0 without subevents. With them,
+	 * the controller checks them. Their number is checked here, as data
+	 * for a subevent is checked against it.
+	 */
+	if (!params->num_subevents)
+		return !params->subevent_interval &&
+		       !params->response_slot_delay &&
+		       !params->response_slot_spacing &&
+		       !params->num_response_slots;
+
+	return params->num_subevents <= 0x80;
+}
+
+static int pa_sock_setsockopt(struct socket *sock, int level, int optname,
+			      sockptr_t optval, unsigned int optlen)
+{
+	u8 adv_data[HCI_MAX_EXT_AD_LENGTH];
+	struct sock *sk = sock->sk;
+	struct bt_pa_params params;
+	int err = 0;
+
+	if (level != SOL_BLUETOOTH)
+		return -ENOPROTOOPT;
+
+	lock_sock(sk);
+
+	/* The train is started with what was set before connect() */
+	if (sk->sk_state != BT_OPEN && sk->sk_state != BT_BOUND) {
+		err = -EBADFD;
+		goto done;
+	}
+
+	switch (optname) {
+	case BT_PA_PARAMS:
+		if (optlen < sizeof(params)) {
+			err = -EINVAL;
+			break;
+		}
+
+		err = copy_struct_from_sockptr(&params, sizeof(params),
+					       optval, optlen);
+		if (err)
+			break;
+
+		if (!pa_params_valid(&params)) {
+			err = -EINVAL;
+			break;
+		}
+
+		/* Periodic Advertising with Responses is not supported */
+		if (params.num_subevents) {
+			err = -EOPNOTSUPP;
+			break;
+		}
+
+		pa_pi(sk)->params = params;
+		break;
+
+	case BT_PA_ADV_DATA:
+		if (optlen > sizeof(adv_data)) {
+			err = -EINVAL;
+			break;
+		}
+
+		if (copy_from_sockptr(adv_data, optval, optlen)) {
+			err = -EFAULT;
+			break;
+		}
+
+		memcpy(pa_pi(sk)->adv_data, adv_data, optlen);
+		pa_pi(sk)->adv_data_len = optlen;
+		break;
+
+	default:
+		err = -ENOPROTOOPT;
+		break;
+	}
+
+done:
+	release_sock(sk);
+	return err;
+}
+
+static int pa_sock_release(struct socket *sock)
+{
+	struct sock *sk = sock->sk;
+	struct hci_dev *hdev;
+
+	if (!sk)
+		return 0;
+
+	hdev = pa_pi(sk)->hdev;
+	if (hdev) {
+		hci_dev_lock(hdev);
+
+		/* The train ends with its socket */
+		if (pa_pi(sk)->train)
+			pa_train_stop(sk);
+
+		hci_dev_unlock(hdev);
+	}
+
+	bt_sock_unlink(&pa_sk_list, sk);
+
+	if (hdev)
+		hci_dev_put(hdev);
+
+	lock_sock(sk);
+	sk->sk_state = BT_CLOSED;
+	sock_orphan(sk);
+	release_sock(sk);
+
+	sock_put(sk);
+
+	return 0;
+}
+
+static void pa_sock_destruct(struct sock *sk)
+{
+	skb_queue_purge(&sk->sk_receive_queue);
+}
+
+static struct proto pa_proto = {
+	.name		= "PA",
+	.owner		= THIS_MODULE,
+	.obj_size	= sizeof(struct pa_pinfo)
+};
+
+static int pa_sock_create(struct net *net, struct socket *sock, int protocol,
+			  int kern)
+{
+	struct sock *sk;
+
+	sock->state = SS_UNCONNECTED;
+
+	if (sock->type != SOCK_SEQPACKET)
+		return -ESOCKTNOSUPPORT;
+
+	sock->ops = &pa_sock_ops;
+
+	sk = bt_sock_alloc(net, sock, &pa_proto, protocol, GFP_ATOMIC, kern);
+	if (!sk)
+		return -ENOMEM;
+
+	sk->sk_destruct = pa_sock_destruct;
+	sk->sk_sndtimeo = PA_CONN_TIMEOUT;
+
+	pa_pi(sk)->src_type = BDADDR_LE_PUBLIC;
+	pa_pi(sk)->params.version = BT_PA_PARAMS_VERSION_1;
+	pa_pi(sk)->params.min_interval = 0x0050;	/* 100 ms */
+	pa_pi(sk)->params.max_interval = 0x0050;
+
+	bt_sock_link(&pa_sk_list, sk);
+
+	return 0;
+}
+
+static const struct proto_ops pa_sock_ops = {
+	.family		= PF_BLUETOOTH,
+	.owner		= THIS_MODULE,
+	.release	= pa_sock_release,
+	.bind		= pa_sock_bind,
+	.connect	= pa_sock_connect,
+	.listen		= sock_no_listen,
+	.accept		= sock_no_accept,
+	.getname	= sock_no_getname,
+	.sendmsg	= sock_no_sendmsg,
+	.recvmsg	= sock_no_recvmsg,
+	.poll		= bt_sock_poll,
+	.ioctl		= bt_sock_ioctl,
+	.mmap		= sock_no_mmap,
+	.socketpair	= sock_no_socketpair,
+	.shutdown	= sock_no_shutdown,
+	.setsockopt	= pa_sock_setsockopt,
+};
+
+static const struct net_proto_family pa_sock_family_ops = {
+	.family	= PF_BLUETOOTH,
+	.owner	= THIS_MODULE,
+	.create	= pa_sock_create,
+};
+
+static bool inited;
+
+bool pa_inited(void)
+{
+	return inited;
+}
+
+int pa_init(void)
+{
+	int err;
+
+	BUILD_BUG_ON(sizeof(struct sockaddr_pa) > sizeof(struct sockaddr));
+
+	if (inited)
+		return -EALREADY;
+
+	err = proto_register(&pa_proto, 0);
+	if (err < 0)
+		return err;
+
+	err = bt_sock_register(BTPROTO_PA, &pa_sock_family_ops);
+	if (err < 0) {
+		BT_ERR("PA socket registration failed");
+		proto_unregister(&pa_proto);
+		return err;
+	}
+
+	BT_INFO("PA socket layer initialized");
+
+	inited = true;
+
+	return 0;
+}
+
+int pa_exit(void)
+{
+	if (!inited)
+		return -EALREADY;
+
+	bt_sock_unregister(BTPROTO_PA);
+
+	proto_unregister(&pa_proto);
+
+	inited = false;
+
+	return 0;
+}
-- 
2.47.3

