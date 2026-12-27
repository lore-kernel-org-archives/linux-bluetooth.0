Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798367201;
	b=kQIzSh6Jo+SREtW48LwCDCXa7hBgq273sYm5yL31JAET20WitOrOFFlbcyYQKXaBQcUB
	 zVbU4qPExb9opo4DL80UxmhIe8VQPDNqTpEj9q7NtMB9R3os+/csHlxLHtrGhAARM/3Bs
	 zA3IAhyh+Fo30Si9kmSr/e+iA/Thn5Qr1XqyUhaFcNAI342Aozj267eYN6u51zN4x6TSy
	 0qHwQUgnjerjKXytL8+jyBxzwQ1QgzaX+iDijVK9HMd11bBSmittWreRLXwVSHjcZuCIF
	 KxKBV/8lBC4ARXM8xaNklraG/rEvtDKy8dJO6IK+RNo029BdnXjnyJev0EnnU6Yo1Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RZhsZxvN66P+StK6FVyESyg+7XADn857NnnLlvf/1EU=;
	b=S29uuuZQIIjaZNofrP8u3XCP+N/HdTN2zYpCt/MctFj1zVtYf0wenZW2g2754t4MioxN
	 CurnS+QdJpq64wtXjqf+k6BPzP2IkdqfF7fzT5Y9w9CHy+QYcFLPygOBjDbjXuP5IpGz6
	 xAmaULXiVV+CA3CbMKPJt08z7sQlU+NyS+YtSYDyAgeJj1V05nJXzjnjsXHjPJeDy1rnw
	 gP6WrI6LrV9HZGtxmuSeoHN92I25zNOHihlsrerYR5c6JeNHJrWir2i0pcmUTZriIBxve
	 /I4sWI+3b5G+Xwp10IP6nx6CrOq8LKg+OaUml51nsYWc06aaSUQyIfnhm1TbdNMd4Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UZ4jjx5U;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D5EA606A322
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 10:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D5EA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UZ4jjx5U
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdab617ee9so2477125e9.3
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 02:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798367198; x=1798971998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RZhsZxvN66P+StK6FVyESyg+7XADn857NnnLlvf/1EU=;
        b=UZ4jjx5UQ+SZWb+aRrI7YnDRPUsa5r9jJLoVkJ5A6/Gbr13qK3Oc8/0PSr8PGjPPKO
         63khEjV4JNXmxpl+GfGriAgFB3ojdJ+0fMyCMBKCjMxSDlqZSgQKQLsfecitith6yd+w
         3hYu4qgexX0DMoE68YZSb0u05IgHlD3FuLujViX3TaSNxFNAMkm1DPLYHNepCorczJJv
         5ycLyFjjsbeuWHcPNW0FZ8GcpCBNgQ2OH2rwORGIbiWGl/WCfsomqN5cTYxkJUBY7k3U
         Jf8XAW043O2YvOiqUUzFi4cmJVrbZwAk3qxB23P22oJPLzmcsI/M1n4esBxeSih+po1I
         AsPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367198; x=1798971998;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RZhsZxvN66P+StK6FVyESyg+7XADn857NnnLlvf/1EU=;
        b=aqoCxeNj8I2ORlj3AnlpCo1Vn0vPwzvnSps1ek5G1nsjNu/+42HVL3Y4ixi/3/n6tf
         OZdVRsq1cFeynqCwChtTivft8hvbG0B7ZPFo/HJBM+42I57LrzwPnXBxbVHUhPZEZ46b
         wg/Q2jP+F81/7M82rZWSrmcMbAwhzxGb8HidBQNoGmQmuHjyt72Y+K2Q7DlJLpM9hESF
         K1zo0Ce8aMdoLNpHxim0ufBKaBRTdlY1YxD2c67B42jq7DAPno6sSRabLGqSX89pkHKe
         RawjB2MDIHMsr1CoprGwlREtBZTx0POebF/JIqVbxdBzsp7W3BpPV7ffh9g5idi29S4b
         I73g==
X-Gm-Message-State: AB4q+uH8Tdh/IALuE1anQS91HX3HxhGIkVupi57+kIarKu+z0OzY55ss
	Xo/M8yEkpDMDgsnyyr3cI5oN/3YgjHGLRspmQ0t9fZ5tT3xQCCSsmmcFWLMe23RI
X-Gm-Gg: AZFdTZfXcFBKVvbPt4TsI3GUQ5G47MtLq7p2QDkiFhC3kguLc/CYHBBHKH6jtUT3D12
	ASmd5sQWOLDZOz+4WY0LSOX9fKX8K1rgMt2m1CzliAnsXsM+OTVUf5K4ERw0pzUbcLmxjD2xQ1Z
	t61VO4FA5QkIwWlFazH4aLlow/pJQBdM3IOwXqH9AM1tTaXSt/R9Fyd8RWT7B7gVP4xXEOZMkYi
	sfX0UKDBoiEDMB81kYd981Gp1TEKT+dW5pvOQJq8LSTkuNBn4Dp/LlJc3K3pde0tezy/wFogbKt
	QJWA3kmgYWvdevJRoi3+ITekOEMIReLPqlK2sr/tDXJcfKaJUyJUcwLjNWZhDHLtkx6gZg11MJp
	pwWUoHOmlrOZ64JPdAmmrL8XylXRkpSIUOWhzkuNV1CASAB6C/b3UbD2mG9E32eQ8/cC8LHOugL
	ka6VNTPb8RoUEn89AJZCPWr6TKhaUbLPb0tlSi+4r3FirtanIX/ffAIiNhwWh8E/C0ZEEUEogJG
	fOM908Pi+12IR7f5HUGC8+CGxbCaJ0E4mgHlFhLT4IWcZDGDyG9Rqzmz0UonfS+pkpT0+izu9si
	L2B919qc/QoWGwUt4vSRzIEbCC8eCJzJXFYQNiSie9VfJD3xSRi8hbYQEngdbkaF+F5K2wP8TR0
	=
X-Received: by 2002:a05:6000:2381:b0:4ed:d73d:6557 with SMTP id ffacd0b85a97d-4effe8b94c2mr27396195f8f.6.1798367197945;
        Sun, 27 Dec 2026 02:26:37 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b387:6e00:9abb:9b4e:2a14:9e95])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm35638844f8f.33.2026.12.27.02.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:26:37 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v4 3/6] Bluetooth: PA: Add periodic advertising sockets
Date: Sun, 27 Dec 2026 11:26:20 +0100
Message-ID: <20261227102623.3485585-4-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261227102623.3485585-1-rolandschober1968@gmail.com>
References: <20261227102623.3485585-1-rolandschober1968@gmail.com>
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
added at its end: a longer one, up to a page, is taken if the octets
after the known fields are 0. It has no padding: its reserved octet is
0, as are the fields of the subevents of a train without subevents.
BT_PA_ADV_DATA takes the data of the advertising set which announces
the train, with each field within the data, as MGMT checks it. The
advertising is neither connectable nor scannable, on the LE 1M PHY and
without a timeout. The periodic advertising data stays empty until a
later patch adds sendmsg() for it.

A controller has one train, and none while something else advertises:
connect() fails with -EBUSY while there is a train, an advertising
instance, Set Advertising, a mesh transmission or a BIG which the
controller sends. As Set Advertising, it fails while advertising is
paused, since what is paused comes back, and while the controller is
suspended, as the train would run through the suspend. It fails as well
while Set Advertising or Set Low Energy is pending, as the advertising
commands of MGMT do while Set Low Energy is: Set Advertising is on only
once it has run, and a train which was queued behind it would keep
other advertising off although its start then fails. HCI_LE_PA_TRAIN
is set from connect() until the set of the train is removed, for the
checks the other way round, which the next patch adds. connect() needs
CAP_NET_ADMIN: a train keeps all other advertising off, which MGMT
allows only to a trusted socket.

connect() queues one function which checks this again, as what was
queued before has run by then, adds the advertising set as instance 1,
sets it up and enables its train, then the set. If a step fails,
connect() fails with that error and the set is removed again. Nothing is
kept for a second try, and nothing of a train exists before connect() or
after close().

The train starts with the set then (Core Specification, Vol 4, Part E,
7.8.63), and the first advertising packet points to it. If the set is
enabled first, as for a BIG, a packet which is sent in between does not,
and a scanner which filters duplicates may never look at a later one:
an ESP32-C6 missed 13 of 40 trains of an nRF52840 that way, and none
with this order. A BIG is left as it is.

close() queues the removal of the set; if it cannot be queued,
or fails with the set still enabled, the train runs on until suspend,
power off or the close of the controller ends it.

Advertising set 0x00 can still be enabled when the train starts,
although nothing counts as advertising: a connection which a peer makes
with another set clears HCI_LE_ADV, and Set Advertising off during a
connection only clears the setting. The start disables set 0x00 where
HCI_LE_ADV_0 is set, as Set Advertising off does, and clears the flag,
also if the controller refuses the command, as it does after Set Low
Energy off has removed the set. A connection which ends the advertising
of instance 0 leaves the flag set as well: once the train has ended, it
would keep HCI_LE_ADV set, and the next train off. If the command is
cancelled or times out, the set may still be enabled: the start fails,
as for each other command which it loses, and the flag stays, so that
the next start disables the set.

The abort of a connection which is still set up cancels the HCI command
which is pending, whichever it is, with -ECANCELED. For the train this
is a command which has failed, not an entry of the cmd_sync queue which
never ran: a start which loses a command that way fails with
-ECONNABORTED and its set is removed. The controller may run the command
all the same, and its completion is not matched anymore. After an enable
command which has ended without an answer, the set or its train counts
as enabled, so the removal disables it first: the controller refuses to
remove a set which is enabled.

Suspend, power off and Set Low Energy off end the train before they go
on, from where they hold the cmd_sync lock: the socket gets an error
and the set is removed. If the controller refuses that, the train stays
without a socket, as after close(). Set Low Energy off leaves its
instance then, which it clears otherwise: without it, the power off
would clear the advertising sets with the train still enabled, which
the controller refuses. The close of a controller, as for a
reset after a hardware error, ends it as well and forgets the set, which
the controller loses. What is still queued for a train does nothing once
it runs: it belongs to a socket which has no train anymore, and
instance 1 may be one of MGMT by then.

Set Low Energy off is answered from the settings if the host feature
bit of the controller is clear already, which it can be with the
setting on: after Set Low Energy on before the controller was powered
and HCIDEVUP, or after the controller has refused Write LE Host
Supported. With a train it is queued all the same, so that the train
ends, and it clears the settings itself, as no command is sent there
which would.

As for a BIG, MGMT sends Advertising Removed for the instance when its
set is removed.

The sockets are an experimental feature, enabled over MGMT as the ISO
sockets are:

  8268b0a5-0073-4844-8342-88faa9d82204

The synchronization to the train of a remote device, connect() to its
address, is not supported. connect() checks the address type and the
SID as bind() does.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/bluetooth.h |  37 +-
 include/net/bluetooth/hci.h       |   1 +
 include/net/bluetooth/hci_core.h  |   1 +
 include/net/bluetooth/hci_sync.h  |   3 +
 include/net/bluetooth/pa.h        |  42 ++
 net/bluetooth/Makefile            |   2 +-
 net/bluetooth/af_bluetooth.c      |   4 +
 net/bluetooth/hci_sync.c          |  77 +++
 net/bluetooth/mgmt.c              | 109 +++-
 net/bluetooth/pa.c                | 804 ++++++++++++++++++++++++++++++
 10 files changed, 1074 insertions(+), 6 deletions(-)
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
index 3d69255a15a0..7d4cd23693b0 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -459,6 +459,7 @@ enum {
 	HCI_LE_ADV_0,
 	HCI_LE_PER_ADV,
 	HCI_LE_PER_ADV_0,
+	HCI_LE_PA_TRAIN,
 	HCI_LE_SCAN,
 	HCI_SSP_ENABLED,
 	HCI_SC_ENABLED,
diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 4ec623bbbdad..068a890ba0ab 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -2676,6 +2676,7 @@ void mgmt_new_conn_param(struct hci_dev *hdev, bdaddr_t *bdaddr,
 			 u16 max_interval, u16 latency, u16 timeout);
 void mgmt_smp_complete(struct hci_conn *conn, bool complete);
 bool mgmt_get_connectable(struct hci_dev *hdev);
+bool mgmt_adv_pending(struct hci_dev *hdev);
 u8 mgmt_get_adv_discov_flags(struct hci_dev *hdev);
 void mgmt_advertising_added(struct sock *sk, struct hci_dev *hdev,
 			    u8 instance);
diff --git a/include/net/bluetooth/hci_sync.h b/include/net/bluetooth/hci_sync.h
index eab827dfa829..9880092b6190 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -118,6 +118,9 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 			   u16 max_interval, u16 sync_interval);
 
 int hci_disable_per_advertising_sync(struct hci_dev *hdev, u8 instance);
+bool hci_cmd_result_unknown(int err);
+int hci_start_pa_train_sync(struct hci_dev *hdev, u8 instance,
+			    u16 min_interval, u16 max_interval);
 
 int hci_remove_advertising_sync(struct hci_dev *hdev, struct sock *sk,
 				u8 instance, bool force);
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
index b642a0a0a285..087453e3b684 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -2143,6 +2143,74 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 	return err;
 }
 
+/* A command which was cancelled or has timed out may still be run */
+bool hci_cmd_result_unknown(int err)
+{
+	return err == -ECANCELED || err == -EHOSTDOWN || err == -ETIMEDOUT ||
+	       err == -EINTR;
+}
+
+/* An enable command has failed with @err. If it was cancelled or has timed
+ * out, the controller may run it all the same, and its completion is not
+ * matched anymore: what it enables counts as enabled then, so that the
+ * removal of the advertising set disables it.
+ */
+static void hci_adv_enable_failed(struct hci_dev *hdev, u8 instance, int err,
+				  bool periodic)
+{
+	struct adv_info *adv;
+
+	if (!hci_cmd_result_unknown(err))
+		return;
+
+	hci_dev_lock(hdev);
+
+	adv = hci_find_adv_instance(hdev, instance);
+	if (adv && periodic)
+		adv->periodic_enabled = true;
+	else if (adv)
+		adv->enabled = true;
+
+	hci_dev_unlock(hdev);
+}
+
+/* Start the train of a PA socket on @instance, which has been added.
+ *
+ * Periodic advertising is enabled first and starts with the advertising set.
+ * Enabled after it, the first advertising packet may not point to the train
+ * yet, and a scanner which filters duplicates does not look at a later one.
+ */
+int hci_start_pa_train_sync(struct hci_dev *hdev, u8 instance,
+			    u16 min_interval, u16 max_interval)
+{
+	int err;
+
+	err = hci_setup_ext_adv_instance_sync(hdev, instance);
+	if (err)
+		return err;
+
+	err = hci_set_per_adv_params_sync(hdev, instance, min_interval,
+					  max_interval);
+	if (err)
+		return err;
+
+	err = hci_set_per_adv_data_sync(hdev, instance);
+	if (err)
+		return err;
+
+	err = hci_enable_per_advertising_sync(hdev, instance);
+	if (err) {
+		hci_adv_enable_failed(hdev, instance, err, true);
+		return err;
+	}
+
+	err = hci_enable_ext_advertising_sync(hdev, instance);
+	if (err)
+		hci_adv_enable_failed(hdev, instance, err, false);
+
+	return err;
+}
+
 static int hci_start_adv_sync(struct hci_dev *hdev, u8 instance)
 {
 	int err;
@@ -6396,6 +6464,9 @@ int hci_dev_close_sync(struct hci_dev *hdev)
 	 */
 	drain_workqueue(hdev->workqueue);
 
+	/* The train of a PA socket ends with the controller */
+	pa_train_drop(hdev);
+
 	hci_dev_lock(hdev);
 
 	hci_discovery_set_state(hdev, DISCOVERY_STOPPED);
@@ -6875,6 +6946,9 @@ static int hci_power_off_sync(struct hci_dev *hdev)
 			goto out;
 	}
 
+	/* The train of a PA socket ends before the sets are cleared */
+	pa_train_end_sync(hdev, HCI_ERROR_REMOTE_POWER_OFF);
+
 	err = hci_clear_adv_sync(hdev, NULL, false);
 	if (err)
 		goto out;
@@ -7346,6 +7420,9 @@ int hci_suspend_sync(struct hci_dev *hdev)
 	/* Mark device as suspended */
 	hdev->suspended = true;
 
+	/* The train of a PA socket ends before the controller sleeps */
+	pa_train_end_sync(hdev, HCI_ERROR_REMOTE_POWER_OFF);
+
 	/* Pause discovery if not already stopped */
 	hci_pause_discovery_sync(hdev);
 
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 51dea11b269f..3f908cede49f 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -1012,6 +1012,15 @@ bool mgmt_get_connectable(struct hci_dev *hdev)
 	return hci_dev_test_flag(hdev, HCI_CONNECTABLE);
 }
 
+/* Whether Set Advertising or Set Low Energy is pending: the settings do not
+ * tell yet what will advertise.
+ */
+bool mgmt_adv_pending(struct hci_dev *hdev)
+{
+	return pending_find(MGMT_OP_SET_ADVERTISING, hdev) ||
+	       pending_find(MGMT_OP_SET_LE, hdev);
+}
+
 static int service_cache_sync(struct hci_dev *hdev, void *data)
 {
 	hci_update_eir_sync(hdev);
@@ -2244,7 +2253,15 @@ static int set_le_sync(struct hci_dev *hdev, void *data)
 	mutex_unlock(&hdev->mgmt_pending_lock);
 
 	if (!val) {
-		hci_clear_adv_instance_sync(hdev, NULL, 0x00, true);
+		/* The train of a PA socket ends with Low Energy. One which
+		 * the controller refuses to end keeps its instance, the only
+		 * one there is next to a train: the power off has to disable
+		 * it before it clears the advertising sets.
+		 */
+		pa_train_end_sync(hdev, HCI_ERROR_LOCAL_HOST_TERM);
+
+		if (!hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN))
+			hci_clear_adv_instance_sync(hdev, NULL, 0x00, true);
 
 		if (hci_dev_test_flag(hdev, HCI_LE_ADV))
 			hci_disable_advertising_sync(hdev);
@@ -2257,6 +2274,14 @@ static int set_le_sync(struct hci_dev *hdev, void *data)
 
 	err = hci_write_le_host_supported_sync(hdev, val, 0);
 
+	/* No command is sent where the host feature bit is clear already,
+	 * and so nothing has cleared the settings.
+	 */
+	if (!err && !val) {
+		hci_dev_clear_flag(hdev, HCI_LE_ENABLED);
+		hci_dev_clear_flag(hdev, HCI_ADVERTISING);
+	}
+
 	/* Make sure the controller has a good default for
 	 * advertising data. Restrict the update to when LE
 	 * has actually been enabled. During power on, the
@@ -2780,7 +2805,14 @@ static int set_le(struct sock *sk, struct hci_dev *hdev, void *data, u16 len)
 	val = !!cp->val;
 	enabled = lmp_host_le_capable(hdev);
 
-	if (!hdev_is_powered(hdev) || val == enabled) {
+	/* Off is not answered from the settings while a PA socket has a
+	 * train, which set_le_sync() ends: the setting can be on with the
+	 * host feature bit clear, as after Set Low Energy on before the
+	 * controller was powered and HCIDEVUP.
+	 */
+	if (!hdev_is_powered(hdev) ||
+	    (val == enabled &&
+	     (val || !hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN)))) {
 		bool changed = false;
 
 		if (val != hci_dev_test_flag(hdev, HCI_LE_ENABLED)) {
@@ -4831,6 +4863,12 @@ static const u8 iso_socket_uuid[16] = {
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
@@ -4848,8 +4886,8 @@ static int read_exp_features_info(struct sock *sk, struct hci_dev *hdev,
 
 	bt_dev_dbg(hdev, "sock %p", sk);
 
-	/* Enough space for 7 features */
-	len = sizeof(*rp) + (sizeof(rp->features[0]) * 7);
+	/* Enough space for 8 features */
+	len = sizeof(*rp) + (sizeof(rp->features[0]) * 8);
 	rp = kzalloc(len, GFP_KERNEL);
 	if (!rp)
 		return -ENOMEM;
@@ -4903,6 +4941,13 @@ static int read_exp_features_info(struct sock *sk, struct hci_dev *hdev,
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
@@ -5320,6 +5365,61 @@ static int set_iso_socket_func(struct sock *sk, struct hci_dev *hdev,
 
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
@@ -5337,6 +5437,7 @@ static const struct mgmt_exp_feature {
 	EXP_FEAT(le_simultaneous_roles_uuid, set_le_simultaneous_roles_func),
 #ifdef CONFIG_BT_LE
 	EXP_FEAT(iso_socket_uuid, set_iso_socket_func),
+	EXP_FEAT(pa_socket_uuid, set_pa_socket_func),
 #endif
 
 	/* end with a null feature */
diff --git a/net/bluetooth/pa.c b/net/bluetooth/pa.c
new file mode 100644
index 000000000000..788e152b84d1
--- /dev/null
+++ b/net/bluetooth/pa.c
@@ -0,0 +1,804 @@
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
+
+	/* The controller of the train, set under hdev->lock with the train
+	 * and kept until release(): a connect() which fails leaves none.
+	 * pa_train_sk() reads it with the lock of another controller held.
+	 */
+	struct hci_dev		*hdev;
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
+		if (READ_ONCE(pa_pi(sk)->hdev) == hdev && pa_pi(sk)->train)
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
+/* The removal of the set of the train has ended with @err, with hdev->lock
+ * held. A set which it has left enabled stays, and with it the train, as when
+ * the removal cannot be queued: the next suspend or power off removes it.
+ */
+static void pa_train_removed(struct hci_dev *hdev, int err)
+{
+	struct adv_info *adv = hci_find_adv_instance(hdev, PA_INSTANCE);
+
+	if (err && adv && (adv->enabled || adv->periodic_enabled))
+		return;
+
+	pa_train_free(hdev, true);
+}
+
+/* The setup of a connection which is aborted cancels the command which is
+ * pending, whichever it is: the command has failed then, while -ECANCELED is
+ * what the completion of an entry gets which has not run.
+ */
+static int pa_cmd_err(int err)
+{
+	return err == -ECANCELED ? -ECONNABORTED : err;
+}
+
+static int pa_stop_sync(struct hci_dev *hdev, void *data)
+{
+	struct adv_info *adv = NULL;
+
+	/* Power off and Set Low Energy off have removed the set already, and
+	 * the instance is one of MGMT if the train has ended meanwhile.
+	 */
+	hci_dev_lock(hdev);
+	if (hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN))
+		adv = hci_find_adv_instance(hdev, PA_INSTANCE);
+	hci_dev_unlock(hdev);
+
+	if (!adv)
+		return 0;
+
+	/* Disables the advertising set and its train before removing it */
+	return pa_cmd_err(hci_remove_ext_adv_instance_sync(hdev, PA_INSTANCE,
+							   NULL));
+}
+
+static void pa_stop_complete(struct hci_dev *hdev, void *data, int err)
+{
+	/* Dequeued by pa_train_end(), which removes the set itself */
+	if (err == -ECANCELED)
+		return;
+
+	hci_dev_lock(hdev);
+
+	/* pa_train_end() has ended the train while this removal waited for
+	 * hci_req_sync_lock(), and the train of a new socket or an instance
+	 * of MGMT may be there now.
+	 */
+	if (!hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN) || pa_train_sk(hdev))
+		goto unlock;
+
+	pa_train_removed(hdev, err);
+
+unlock:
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
+	if (!has_set) {
+		pa_train_free(hdev, false);
+		return;
+	}
+
+	/* A controller which is down has lost the set already. If the removal
+	 * cannot be queued otherwise, the set stays and with it the train,
+	 * until suspend, power off or the close of the controller ends it.
+	 */
+	if (hci_cmd_sync_queue(hdev, pa_stop_sync, NULL,
+			       pa_stop_complete) == -ENETDOWN)
+		pa_train_free(hdev, true);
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
+	int err = 0;
+
+	hci_dev_lock(hdev);
+
+	if (!hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN)) {
+		hci_dev_unlock(hdev);
+		return;
+	}
+
+	/* The removal of the set of a train whose socket was closed. The
+	 * cmd_sync work takes an entry off the queue before it waits for
+	 * hci_req_sync_lock(), so the set is looked up instead: it stays
+	 * until it is removed, and that removal does nothing once it runs.
+	 */
+	hci_cmd_sync_dequeue(hdev, pa_stop_sync, NULL, NULL);
+	has_set = !!hci_find_adv_instance(hdev, PA_INSTANCE);
+
+	sk = pa_train_sk(hdev);
+	if (sk) {
+		bt_dev_dbg(hdev, "sk %p reason 0x%2.2x", sk, reason);
+
+		pa_pi(sk)->train = false;
+		pa_pi(sk)->has_set = false;
+		pa_sock_ended(sk, bt_to_errno(reason));
+	}
+
+	hci_dev_unlock(hdev);
+
+	if (has_set && remove)
+		err = pa_stop_sync(hdev, NULL);
+
+	hci_dev_lock(hdev);
+	pa_train_removed(hdev, err);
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
+ * Set Advertising, advertising instance, mesh transmission or BIG, and no
+ * advertising which is paused, as for Set Advertising. Neither does a train
+ * start once the suspend has ended the one before: it would run through the
+ * suspend.
+ */
+static int pa_adv_check(struct hci_dev *hdev)
+{
+	if (!hci_dev_test_flag(hdev, HCI_LE_ENABLED))
+		return -EOPNOTSUPP;
+
+	if (hci_dev_test_flag(hdev, HCI_ADVERTISING) ||
+	    hci_dev_test_flag(hdev, HCI_LE_ADV) ||
+	    hdev->adv_instance_cnt || !list_empty(&hdev->mesh_pending) ||
+	    pa_has_big(hdev) || hdev->advertising_paused || hdev->suspended)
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
+	/* Set Advertising is off, but Set Advertising off during a connection
+	 * only clears the setting: advertising set 0x00 is still enabled
+	 * then, unless the connection was made with it. Disable it as Set
+	 * Advertising off does. The controller refuses that if Set Low Energy
+	 * off has removed the set, and the flag goes all the same: once the
+	 * train ends, it would keep HCI_LE_ADV set and the next train off.
+	 * Without an answer the set may still be enabled: the flag stays, and
+	 * the next start disables the set.
+	 */
+	err = hci_disable_ext_adv_legacy_instance_sync(hdev);
+	if (hci_cmd_result_unknown(err))
+		return pa_cmd_err(err);
+
+	hci_dev_clear_flag(hdev, HCI_LE_ADV_0);
+
+	err = hci_start_pa_train_sync(hdev, PA_INSTANCE, params.min_interval,
+				      params.max_interval);
+	return pa_cmd_err(err);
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
+	/* Set Advertising is on only once it has run, and Set Low Energy
+	 * off ends what advertises. The train does not wait behind them:
+	 * it would keep off what they still do.
+	 */
+	if (mgmt_adv_pending(hdev)) {
+		err = -EBUSY;
+		goto unlock;
+	}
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
+	/* From here on nothing else starts to advertise. The socket keeps
+	 * the reference of connect() to the controller.
+	 */
+	hci_dev_set_flag(hdev, HCI_LE_PA_TRAIN);
+	WRITE_ONCE(pi->hdev, hdev);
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
+	if (!bdaddr_type_is_le(sa->pa_bdaddr_type) || sa->pa_sid > 0x0f)
+		return -EINVAL;
+
+	/* The synchronization to the train of a remote device is not
+	 * supported.
+	 */
+	if (bacmp(&sa->pa_bdaddr, BDADDR_ANY))
+		return -EOPNOTSUPP;
+
+	/* A train keeps all other advertising off, which MGMT allows only
+	 * to a trusted socket.
+	 */
+	if (!capable(CAP_NET_ADMIN))
+		return -EPERM;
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
+		release_sock(sk);
+
+		/* The last reference releases the controller, which takes
+		 * hdev->lock.
+		 */
+		hci_dev_put(hdev);
+		return err;
+	}
+
+	/* The start may have failed already, and another thread may have
+	 * read its error meanwhile.
+	 */
+	if (sk->sk_state == BT_CLOSED)
+		err = sock_error(sk) ? : -ECONNABORTED;
+	else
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
+/* Advertising data as MGMT takes it: each field within the data */
+static bool pa_adv_data_valid(const u8 *data, u8 len)
+{
+	u8 i;
+
+	for (i = 0; i < len; i += data[i] + 1) {
+		if (data[i] >= len - i)
+			return false;
+	}
+
+	return true;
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
+		/* Longer for fields added later, which are 0 then */
+		if (optlen < sizeof(params) || optlen > PAGE_SIZE) {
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
+		if (!pa_adv_data_valid(adv_data, optlen)) {
+			err = -EINVAL;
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

