Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620880;
	b=CrUs5Ll0I2ZvH998nvvzYkUqg655UaCfySopGny6f9hDrAGYNv/8TzWWLFN1uNnwTbcK
	 4L5XSzOh6WEo6DDSfuVcT2w36ruJlYQrwF0iVCJhsnRZ74AwIeqzAQET0wG4nzpzREyAr
	 Iqv+YZeu3oWL8ZzC4u6tp+W7YGuZyHUrkzJUSEkxo4Uqy+RlNN0n8oAVjOBXVc738MXNU
	 M8qSBehytJHYWmR2xs8zXcK4vrgP5mpyVqDBr0pe/+G6Ibt8BD7fJ1ITVuVCrJSycGd1J
	 3MXh5tUTHK9vgyKOrZlW2S2QiTBv71tsvdWen2sRyXMa19WUGQGspJ8DItinNKI5OOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JWN/tm8MIubmz0qVloe/a/Z6SWUQ4m9Qx0BabdEHtoo=;
	b=nWX0L+9LPT9keBuK/UB7AYgb/sX7ZZxTN1tgrdmhDV2vZSHBWRph51EV3JNOyPq/wgsy
	 78mdk0/Pgdbp+KnGEaiZin7TIuBFbfB8ayY36h4PBVhGWnwiGOuCA1yD2nglBPg6mQT2V
	 STJpzRroLLoiRKf7CoTBaCuHHgHzWFHwj+zjIoeXafY53DAH8zVINmGcTs1yYiGutfhlb
	 ZKSUEVGStPXiPesmAKG514sVW6db4aOYZE6xOJO9iqZlhajTMWZRexgkk5KldNWbwOlrH
	 Xgrlq6QgMi4hiTluQr/vzHFsnoskNO1a/5tRS6u1G4+q4jKq//YOaFVIDq3/s8gV6uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4y+nilL;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C2C606A68A
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 08:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4C2C606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4y+nilL
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a5348aaba5so10523125e9.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 00:54:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798620877; x=1799225677; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JWN/tm8MIubmz0qVloe/a/Z6SWUQ4m9Qx0BabdEHtoo=;
        b=h4y+nilLDcw15et1yOESwxE6LZ0E9zCGz6089VJ9fAJsfr/0mvkUgdlt8VMHAkY9Hd
         PQ5r7ajg5tIKXfm44av8L5uzFznPQShSCDo0sQMLpq6MuX3G2g7S4uvlotn+BYStwa+e
         DM6CTG2Pd7QbRT9hGtr9fQymfunufaDBRh04PcV1MrKYNDz64U2grgFkzp/Z0BsXhOzp
         NqiKj7YpTG7nC3WAXTsqV2ubgJ8mO4Zsc4HAYjhUBVGVWL+X5GqfgUQi6ffwVHxuG5gn
         boxthaoQdwocVwR/c3rLfESbDRahLhtdEKSfwQt5BovMIpZfjlNn5xjMbx0wJoK+Ic8k
         Gh4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620877; x=1799225677;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JWN/tm8MIubmz0qVloe/a/Z6SWUQ4m9Qx0BabdEHtoo=;
        b=TUSH3e1ry+VQqEs79+HdTkcke0EH6Ohky4mlxxKNgffYXiTzd5/0kkJ9H23wjPIcTM
         2NZX4lotSLZjk6vvGjn/pSIyk6ZQ/5BYNoYDEmoHeJO5DN7u3zY7/lgEKyVsLkmcxYzS
         ZvIMzPbOqPDjMiHO0NYE2fP9z6kY001J8FsGlxnZT4PWipCIvHkKgk6tsne7AROPHkDJ
         Nwjy+bp6orsYfTqoURuZ7Mes2ekkUbHLyAbwbBp8CPanwuadeNrem1ZJnCxDQjREgtco
         IVL/4wW7PBgJIw5IJHz0+1uPDec+/URvI4sJvLVcC4SIL51S70ZTSGDdQ84qaBxuqjJb
         rz5w==
X-Gm-Message-State: AB4q+uF0a/WeYdkLjMUF4hNHDacjiSEGhq98ZUJ5zYZdYVlVN6gVhvu5
	pCUPEmh3HPqe7t46FFoFVt+pErVUQtG52ugcXEAjZNS1F+VDP8XAEc1oaO6sqQ==
X-Gm-Gg: AZFdTZe+uak6vNqP3oN4Qu6iBeXhk/c9WIL1HeJ6O5zGKQZyQejzwWJzwFnPvgN1l6D
	XbAH9CnMn5P3fwcqr/LeegZJx4cJlOyhvbe6uoX7IN5U6GpMVW4+Ql0XbamWVCXqbjNQNA2gxGT
	Rq7oP0vaDBmax9algmK4OhjlfqJYrO70RaB5CfNASkC3Gjz3ywayIAGVUx++V5/BqNBD5jnXpjO
	F6SuYKHxQTUCQct8iVFO3FovsnnLsoUprIQWhYqmUva2Dq9YdCNNSWorh3qyHZK92PXkAg90TrC
	dbl51W1a6Rg6zAVAQcr/mIwm2M3mw88Bb9NZvq6i1aTb3PyR8i+D2P2IYRRQQoMjGtaWrrV77Rl
	nMfandPamClm109MKhu7v7bgazgW70ptie2454RHwsE6WwOpFheRUCoLRRa7Ja+nTBmlspwJQnM
	9whYMkllBEF8Jqmm+fUbSLfPZ2pJhgPS3U6D9IAX4a84OSipFGmt0ckzR7RSQjrPQAo8aCYFmhq
	AIeZOyhirY9Y4Wck7y5XjETnHIhNoQ5qWP18vo0mKPVKHanUy5wMhfkn6yhywAEWo5pZq3bzbpp
	C5OoULLtKSMtcu/3OM8E+GwOCbCDiTATI6fiDYfLk5rfQOgxwoeqsZ9LuisiJZbBhosPa02i6/g
	=
X-Received: by 2002:a05:6000:186c:b0:4f1:7343:dba with SMTP id ffacd0b85a97d-4f173430e71mr7988261f8f.3.1798620876744;
        Wed, 30 Dec 2026 00:54:36 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3bc:7f00:2919:6681:3446:5e6e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm52831309f8f.13.2026.12.30.00.54.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:54:36 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v9 2/6] Bluetooth: PA: Add periodic advertising sockets
Date: Wed, 30 Dec 2026 09:54:18 +0100
Message-ID: <20261230085422.1462650-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230085422.1462650-1-rolandschober1968@gmail.com>
References: <20261230085422.1462650-1-rolandschober1968@gmail.com>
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

A socket is one train, a controller has one train, and nothing else
advertises while it runs. connect() fails with -EBUSY while there is a
train, an advertising instance, Set Advertising, directed advertising, a
mesh transmission or a BIG, while advertising is paused or the
controller is suspended, and while Set Advertising or Set Low Energy off
is pending. HCI_LE_PA_TRAIN is set from connect() until the set of the
train is removed, for the checks the other way round, which the next
patch adds. socket() and connect() need CAP_NET_ADMIN, as a train has
the advertising of the controller for itself.

It has that also if there are free sets: every path which pauses,
rotates or restarts advertising would otherwise have to handle a train
next to other instances. This can be relaxed later without a change of
the interface.

BT_PA_PARAMS takes the periodic advertising interval and the parameters
of Periodic Advertising with Responses, which are refused until a later
patch adds it. Its struct starts with a version and has no padding, so
that fields can be added at its end. BT_PA_ADV_DATA takes the data of
the advertising set which announces the train. The advertising is
neither connectable nor scannable, on the LE 1M PHY and without a
timeout.

connect() queues one function, which checks the above again, adds the
set as advertising instance 1 and enables the train, then the set. If a
step fails, connect() fails with that error and the set is removed
again. A signal ends the wait with -EINTR, also without a timeout of the
socket: after that or -EINPROGRESS an application waits with poll() and
reads SO_ERROR, as a second connect() fails with -EBADFD.

Three points of the start are not obvious:

 - The train is enabled before the set (Core Specification, Vol 4,
   Part E, 7.8.63), so that the first advertising packet points to it.
   With the order of a BIG an ESP32-C6 missed 13 of 40 trains of an
   nRF52840, and none with this one. A BIG is left as it is.
 - All advertising sets are disabled first, as a power off does: the
   controller may have one enabled which the settings do not show, as
   set 0x00 after Set Advertising off during a connection.
 - A command which the abort of a CIS cancels has failed for the train:
   the start fails with -ECONNABORTED. The controller may run the
   command all the same, so a set or a train whose enable command got
   no answer counts as enabled, and is disabled before the set is
   removed. Not after a reset, in which the controller has lost the
   set: HCI_LE_PA_TRAIN_LOST is set from the reset until the train is
   freed, and a removal which fails frees the train then.

close() or a reset may end the train while its start runs. The start does
not go on without a socket.

The instance of the train is not one of MGMT: Read Advertising Features
does not list it, and no Advertising Removed is sent for it.

close() queues the end of the train: the periodic advertising is
disabled first, as the controller refuses to remove the set otherwise.
Suspend, power off, Set Low Energy off, a reset and the close of the
controller end the train as well, and the socket gets an error. If the
controller refuses to end it, or the command for that is cancelled, the
train stays without a socket until one of these ends it. Set Low Energy
off is queued while there is a train even where the settings say that it
is off already, so that the train ends. The train also ends if the
controller terminates its set by itself, as the periodic advertising goes
on without the set.

No socket can be created yet: the last patch of the series enables the
sockets, as an experimental feature, once the advertising commands of
MGMT and the BIG keep off a train.

The synchronization to the train of a remote device, connect() to its
address, is not supported.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/bluetooth.h |  59 +-
 include/net/bluetooth/hci.h       |   2 +
 include/net/bluetooth/hci_core.h  |   1 +
 include/net/bluetooth/hci_sync.h  |   2 +
 include/net/bluetooth/pa.h        |  52 ++
 net/bluetooth/Makefile            |   2 +-
 net/bluetooth/af_bluetooth.c      |   4 +
 net/bluetooth/hci_event.c         |  11 +-
 net/bluetooth/hci_sync.c          | 105 ++++
 net/bluetooth/mgmt.c              |  49 +-
 net/bluetooth/pa.c                | 926 ++++++++++++++++++++++++++++++
 11 files changed, 1207 insertions(+), 6 deletions(-)
 create mode 100644 include/net/bluetooth/pa.h
 create mode 100644 net/bluetooth/pa.c

diff --git a/include/net/bluetooth/bluetooth.h b/include/net/bluetooth/bluetooth.h
index 777bc1a0336b..e5938aba1ec4 100644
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
@@ -775,6 +779,59 @@ static inline bool iso_inited(void)
 }
 #endif
 
+/* The advertising instance of the train. A controller has one train, which
+ * starts only while nothing else advertises, so this one is free.
+ */
+#define PA_INSTANCE	0x01
+
+#if IS_ENABLED(CONFIG_BT_LE)
+int pa_init(void);
+int pa_exit(void);
+bool pa_inited(void);
+void pa_train_end_sync(struct hci_dev *hdev, u8 reason);
+void pa_train_drop(struct hci_dev *hdev);
+void pa_train_reset(struct hci_dev *hdev);
+bool pa_train_terminated(struct hci_dev *hdev, u8 instance);
+bool pa_train_has_sock(struct hci_dev *hdev);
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
+
+static inline void pa_train_reset(struct hci_dev *hdev)
+{
+}
+
+static inline bool pa_train_terminated(struct hci_dev *hdev, u8 instance)
+{
+	return false;
+}
+
+static inline bool pa_train_has_sock(struct hci_dev *hdev)
+{
+	return false;
+}
+#endif
+
 int mgmt_init(void);
 void mgmt_exit(void);
 void mgmt_cleanup(struct sock *sk);
diff --git a/include/net/bluetooth/hci.h b/include/net/bluetooth/hci.h
index 762c9d052cba..d8f73d309770 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -458,6 +458,8 @@ enum {
 	HCI_LE_ADV,
 	HCI_LE_ADV_0,
 	HCI_LE_PER_ADV,
+	HCI_LE_PA_TRAIN,
+	HCI_LE_PA_TRAIN_LOST,
 	HCI_LE_SCAN,
 	HCI_SSP_ENABLED,
 	HCI_SC_ENABLED,
diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 00f310265bcf..4f176b0ec522 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -2675,6 +2675,7 @@ void mgmt_new_conn_param(struct hci_dev *hdev, bdaddr_t *bdaddr,
 			 u16 max_interval, u16 latency, u16 timeout);
 void mgmt_smp_complete(struct hci_conn *conn, bool complete);
 bool mgmt_get_connectable(struct hci_dev *hdev);
+bool mgmt_adv_pending(struct hci_dev *hdev);
 u8 mgmt_get_adv_discov_flags(struct hci_dev *hdev);
 void mgmt_advertising_added(struct sock *sk, struct hci_dev *hdev,
 			    u8 instance);
diff --git a/include/net/bluetooth/hci_sync.h b/include/net/bluetooth/hci_sync.h
index eab827dfa829..363f562de15d 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -118,6 +118,8 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 			   u16 max_interval, u16 sync_interval);
 
 int hci_disable_per_advertising_sync(struct hci_dev *hdev, u8 instance);
+int hci_start_pa_train_sync(struct hci_dev *hdev, u8 instance,
+			    u16 min_interval, u16 max_interval);
 
 int hci_remove_advertising_sync(struct hci_dev *hdev, struct sock *sk,
 				u8 instance, bool force);
diff --git a/include/net/bluetooth/pa.h b/include/net/bluetooth/pa.h
new file mode 100644
index 000000000000..a6f4e4a583ef
--- /dev/null
+++ b/include/net/bluetooth/pa.h
@@ -0,0 +1,52 @@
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
+ * BDADDR_ANY starts the train on that controller and does not use pa_sid.
+ * After -EINPROGRESS or -EINTR the train still starts: wait with poll() and
+ * read SO_ERROR, a second connect() fails with -EBADFD.
+ *
+ * close() queues the end of the train. Until that has run, connect() of
+ * another socket fails with -EBUSY.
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
+/* BT_PA_ADV_DATA is the data of the advertising set which announces the train,
+ * up to 251 octets. While BR/EDR is disabled, a Flags field of 3 octets is sent
+ * in front of data which has none, if it fits.
+ */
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
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 31cbb4031b91..69a41ad96543 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -300,6 +300,9 @@ static u8 hci_cc_reset(struct hci_dev *hdev, void *data, struct sk_buff *skb)
 	hci_dev_lock(hdev);
 	hci_bdaddr_list_clear(&hdev->le_accept_list);
 	hci_bdaddr_list_clear(&hdev->le_resolv_list);
+
+	/* The train of a PA socket ends with the advertising sets */
+	pa_train_reset(hdev);
 	hci_dev_unlock(hdev);
 
 	return rp->status;
@@ -6752,8 +6755,14 @@ static void hci_le_ext_adv_term_evt(struct hci_dev *hdev, void *data,
 		if (!adv)
 			goto unlock;
 
-		/* Remove advertising as it has been terminated */
 		instance = adv->instance;
+		adv->enabled = false;
+
+		/* The train of a PA socket ends, which removes its set */
+		if (pa_train_terminated(hdev, instance))
+			goto unlock;
+
+		/* Remove advertising as it has been terminated */
 		hci_free_adv_instance(hdev, adv);
 		mgmt_advertising_removed(NULL, hdev, instance);
 
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 1213df28abd8..35067cf39088 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -2124,6 +2124,100 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 	return err;
 }
 
+/* A command which was cancelled or has timed out may still be run */
+static bool hci_cmd_result_unknown(int err)
+{
+	return err == -ECANCELED || err == -EHOSTDOWN || err == -ETIMEDOUT ||
+	       err == -EINTR;
+}
+
+/* An enable command has failed with @err. If it was cancelled or has timed
+ * out, the controller may run it all the same, and its completion may come
+ * too late: what it enables counts as enabled then, so that the end of the
+ * train disables it, and what runs before that pauses the advertising.
+ * Not after a reset, in which the controller has lost the set.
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
+	if (hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN_LOST))
+		adv = NULL;
+
+	if (adv && periodic) {
+		adv->periodic_enabled = true;
+	} else if (adv) {
+		adv->enabled = true;
+		hci_dev_set_flag(hdev, HCI_LE_ADV);
+	}
+
+	hci_dev_unlock(hdev);
+}
+
+/* Start the train of a PA socket on @instance, which has been added.
+ *
+ * Nothing else advertises by the settings, but an advertising set may be
+ * enabled all the same: set 0x00 after Set Advertising was turned off during
+ * a connection or a discovery, which only clears the setting, or after a
+ * restart of the advertising which has run just before, or the set of an
+ * instance which MGMT has dropped without a command. All sets are disabled
+ * first. HCI_LE_ADV_0 would keep HCI_LE_ADV set once the train ends.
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
+	err = hci_disable_ext_adv_instance_sync(hdev, 0x00);
+	if (err)
+		return err;
+
+	hci_dev_clear_flag(hdev, HCI_LE_ADV_0);
+
+	err = hci_setup_ext_adv_instance_sync(hdev, instance);
+	if (err)
+		return err;
+
+	/* close() or a reset has ended the train meanwhile, and its removal is
+	 * queued. If close() comes later, that disables what is enabled here,
+	 * and after a reset the controller refuses the next command.
+	 */
+	if (!pa_train_has_sock(hdev))
+		return -ECANCELED;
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
@@ -6331,6 +6425,9 @@ int hci_dev_close_sync(struct hci_dev *hdev)
 	 */
 	drain_workqueue(hdev->workqueue);
 
+	/* The train of a PA socket ends with the controller */
+	pa_train_drop(hdev);
+
 	hci_dev_lock(hdev);
 
 	hci_discovery_set_state(hdev, DISCOVERY_STOPPED);
@@ -6778,6 +6875,7 @@ static int hci_disconnect_all_sync(struct hci_dev *hdev, u8 reason)
 
 /* This function perform power off HCI command sequence as follows:
  *
+ * End the train of a PA socket
  * Clear Advertising
  * Stop Discovery
  * Disconnect all connections
@@ -6800,6 +6898,9 @@ static int hci_power_off_sync(struct hci_dev *hdev)
 			goto out;
 	}
 
+	/* The train of a PA socket ends before the sets are cleared */
+	pa_train_end_sync(hdev, HCI_ERROR_REMOTE_POWER_OFF);
+
 	err = hci_clear_adv_sync(hdev, NULL, false);
 	if (err)
 		goto out;
@@ -7249,6 +7350,7 @@ static int hci_pause_scan_sync(struct hci_dev *hdev)
 
 /* This function performs the HCI suspend procedures in the follow order:
  *
+ * End the train of a PA socket
  * Pause discovery (active scanning/inquiry)
  * Pause Directed Advertising/Advertising
  * Pause Scanning (passive scanning in case discovery was not active)
@@ -7271,6 +7373,9 @@ int hci_suspend_sync(struct hci_dev *hdev)
 	/* Mark device as suspended */
 	hdev->suspended = true;
 
+	/* The train of a PA socket ends before the controller sleeps */
+	pa_train_end_sync(hdev, HCI_ERROR_REMOTE_POWER_OFF);
+
 	/* Pause discovery if not already stopped */
 	hci_pause_discovery_sync(hdev);
 
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 51dea11b269f..713e76a6380e 100644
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
@@ -1381,11 +1390,21 @@ void mgmt_advertising_added(struct sock *sk, struct hci_dev *hdev, u8 instance)
 	mgmt_event(MGMT_EV_ADVERTISING_ADDED, hdev, &ev, sizeof(ev), sk);
 }
 
+/* The instance of the train of a PA socket is not one of MGMT */
+static bool mgmt_pa_instance(struct hci_dev *hdev, u8 instance)
+{
+	return instance == PA_INSTANCE &&
+	       hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN);
+}
+
 void mgmt_advertising_removed(struct sock *sk, struct hci_dev *hdev,
 			      u8 instance)
 {
 	struct mgmt_ev_advertising_removed ev;
 
+	if (mgmt_pa_instance(hdev, instance))
+		return;
+
 	ev.instance = instance;
 
 	mgmt_event(MGMT_EV_ADVERTISING_REMOVED, hdev, &ev, sizeof(ev), sk);
@@ -2244,7 +2263,15 @@ static int set_le_sync(struct hci_dev *hdev, void *data)
 	mutex_unlock(&hdev->mgmt_pending_lock);
 
 	if (!val) {
-		hci_clear_adv_instance_sync(hdev, NULL, 0x00, true);
+		/* The train of a PA socket ends with Low Energy. If the
+		 * controller refuses to end it, the instances stay: the power
+		 * off has to disable the train before it clears the
+		 * advertising sets.
+		 */
+		pa_train_end_sync(hdev, HCI_ERROR_LOCAL_HOST_TERM);
+
+		if (!hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN))
+			hci_clear_adv_instance_sync(hdev, NULL, 0x00, true);
 
 		if (hci_dev_test_flag(hdev, HCI_LE_ADV))
 			hci_disable_advertising_sync(hdev);
@@ -2257,6 +2284,14 @@ static int set_le_sync(struct hci_dev *hdev, void *data)
 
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
@@ -2780,7 +2815,14 @@ static int set_le(struct sock *sk, struct hci_dev *hdev, void *data, u16 len)
 	val = !!cp->val;
 	enabled = lmp_host_le_capable(hdev);
 
-	if (!hdev_is_powered(hdev) || val == enabled) {
+	/* Off is not answered from the settings while a PA socket has a
+	 * train, which set_le_sync() ends: the setting can be on with the
+	 * host feature bit clear, as after Set Low Energy on and HCIDEVUP
+	 * while the controller was still up from its setup.
+	 */
+	if (!hdev_is_powered(hdev) ||
+	    (val == enabled &&
+	     (val || !hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN)))) {
 		bool changed = false;
 
 		if (val != hci_dev_test_flag(hdev, HCI_LE_ENABLED)) {
@@ -9077,7 +9119,8 @@ static int read_adv_features(struct sock *sk, struct hci_dev *hdev,
 	instance = rp->instance;
 	list_for_each_entry(adv_instance, &hdev->adv_instances, list) {
 		/* Only instances 1-le_num_of_adv_sets are externally visible */
-		if (adv_instance->instance <= hdev->le_num_of_adv_sets) {
+		if (adv_instance->instance <= hdev->le_num_of_adv_sets &&
+		    !mgmt_pa_instance(hdev, adv_instance->instance)) {
 			*instance = adv_instance->instance;
 			instance++;
 		} else {
diff --git a/net/bluetooth/pa.c b/net/bluetooth/pa.c
new file mode 100644
index 000000000000..071f9c9945d5
--- /dev/null
+++ b/net/bluetooth/pa.c
@@ -0,0 +1,926 @@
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
+	 * and kept until release(), also if the start then fails.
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
+	hci_dev_clear_flag(hdev, HCI_LE_PA_TRAIN_LOST);
+}
+
+/* The removal of the set of the train has ended with @err, with hdev->lock
+ * held. A set which it has left enabled stays, and with it the train, as when
+ * the removal cannot be queued: the next suspend, power off or Set Low Energy
+ * off removes it. After a reset the controller has no set to leave enabled.
+ */
+static void pa_train_removed(struct hci_dev *hdev, int err)
+{
+	struct adv_info *adv = hci_find_adv_instance(hdev, PA_INSTANCE);
+
+	if (err && adv && (adv->enabled || adv->periodic_enabled) &&
+	    !hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN_LOST))
+		return;
+
+	pa_train_free(hdev, true);
+}
+
+/* The abort of a CIS which is still being created cancels the command which
+ * is pending, whichever it is: the command has failed then, while -ECANCELED
+ * is what the completion of an entry gets which has not run.
+ */
+static int pa_cmd_err(int err)
+{
+	return err == -ECANCELED ? -ECONNABORTED : err;
+}
+
+static int pa_stop_sync(struct hci_dev *hdev, void *data)
+{
+	struct adv_info *adv = NULL;
+	int err;
+
+	/* The train may have ended while this waited for hci_req_sync_lock(),
+	 * at a suspend, a power off or the close of the controller: the set is
+	 * gone then, and the instance may be one of MGMT.
+	 */
+	hci_dev_lock(hdev);
+	if (hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN))
+		adv = hci_find_adv_instance(hdev, PA_INSTANCE);
+	hci_dev_unlock(hdev);
+
+	if (!adv)
+		return 0;
+
+	/* The controller refuses to remove an advertising set which has
+	 * periodic advertising enabled, so that goes first.
+	 */
+	err = hci_disable_per_advertising_sync(hdev, PA_INSTANCE);
+	if (!err)
+		err = hci_remove_ext_adv_instance_sync(hdev, PA_INSTANCE,
+						       NULL);
+
+	return pa_cmd_err(err);
+}
+
+static void pa_stop_complete(struct hci_dev *hdev, void *data, int err)
+{
+	/* Dequeued by pa_train_end(), which ends the train itself, or the
+	 * controller is unregistered, and its close ends the train.
+	 */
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
+	/* A controller which is down: pa_train_drop() has forgotten the set
+	 * already. If the removal cannot be queued otherwise, the set stays
+	 * and with it the train, until suspend, power off, Set Low Energy off,
+	 * a reset or the close of the controller ends it.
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
+
+	WRITE_ONCE(sk->sk_err, err);
+	/* poll() and SO_ERROR do not take the lock: the error is there before
+	 * the end is seen.
+	 */
+	smp_wmb();
+	sk->sk_state = BT_CLOSED;
+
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
+ * What is queued for the train does nothing once it runs: the start and the
+ * removal of the set, which is dequeued here.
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
+/* The controller is closed without power off before: the set is gone with the
+ * reset, which may follow only when it is opened again.
+ */
+void pa_train_drop(struct hci_dev *hdev)
+{
+	pa_train_end(hdev, HCI_ERROR_LOCAL_HOST_TERM, false);
+}
+
+/* A reset of the controller has completed, with hdev->lock held: at the end
+ * of the device under test mode, from a raw HCI socket or from the driver.
+ * The set of the train is gone, so nothing is left to disable. The train ends
+ * as with close(): the removal of the set, which the controller refuses,
+ * frees it. Without a socket, that may have run and failed already, and is
+ * queued again. HCI_LE_PA_TRAIN_LOST tells an enable command which was
+ * pending and fails after the reset that the set is not enabled. One which has
+ * failed just before may have set HCI_LE_ADV again.
+ */
+void pa_train_reset(struct hci_dev *hdev)
+{
+	struct adv_info *adv;
+	struct sock *sk;
+
+	if (!hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN))
+		return;
+
+	hci_dev_set_flag(hdev, HCI_LE_PA_TRAIN_LOST);
+	hci_dev_clear_flag(hdev, HCI_LE_ADV);
+
+	adv = hci_find_adv_instance(hdev, PA_INSTANCE);
+	if (adv) {
+		adv->enabled = false;
+		adv->periodic_enabled = false;
+	}
+
+	sk = pa_train_sk(hdev);
+	if (sk) {
+		pa_train_stop(sk);
+		pa_sock_ended(sk, bt_to_errno(HCI_ERROR_LOCAL_HOST_TERM));
+	} else {
+		hci_cmd_sync_queue_once(hdev, pa_stop_sync, NULL,
+					pa_stop_complete);
+	}
+}
+
+/* The controller has terminated the advertising set of @instance by itself,
+ * with hdev->lock held. If that is the set of the train, its periodic
+ * advertising goes on. So the train ends as with close(), and the removal of
+ * the set disables it. Without a socket, that is queued or was tried already.
+ */
+bool pa_train_terminated(struct hci_dev *hdev, u8 instance)
+{
+	struct sock *sk;
+
+	if (instance != PA_INSTANCE || !hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN))
+		return false;
+
+	hci_dev_clear_flag(hdev, HCI_LE_ADV);
+
+	sk = pa_train_sk(hdev);
+	if (sk) {
+		pa_train_stop(sk);
+		pa_sock_ended(sk, bt_to_errno(HCI_ERROR_LOCAL_HOST_TERM));
+	}
+
+	return true;
+}
+
+/* Whether the train still has its socket: not after close() or a reset, which
+ * may end it while its start runs.
+ */
+bool pa_train_has_sock(struct hci_dev *hdev)
+{
+	bool has_sock;
+
+	hci_dev_lock(hdev);
+	has_sock = !!pa_train_sk(hdev);
+	hci_dev_unlock(hdev);
+
+	return has_sock;
+}
+
+/* A connection for which the controller advertises: a BIS of a BIG which it
+ * sends, in any state, as a BIG takes its advertising set when it is set up,
+ * not when it is bound, or an LE connection which is attempted as peripheral,
+ * with directed advertising. Its timeout disables all sets, also after Set
+ * Low Energy off, which clears HCI_LE_ADV while the attempt goes on.
+ */
+static bool pa_conn_advertises(struct hci_dev *hdev)
+{
+	struct hci_conn *c;
+	bool found = false;
+
+	rcu_read_lock();
+
+	list_for_each_entry_rcu(c, &hdev->conn_hash.list, list) {
+		if ((c->type == BIS_LINK && c->role == HCI_ROLE_MASTER) ||
+		    (c->type == LE_LINK && c->role == HCI_ROLE_SLAVE &&
+		     c->state == BT_CONNECT)) {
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
+ * Set Advertising, advertising instance, mesh transmission, BIG or directed
+ * advertising, and no advertising which is paused, as for Set Advertising.
+ * Neither does a train start once the suspend has ended the one before: it
+ * would run through the suspend.
+ */
+static int pa_adv_check(struct hci_dev *hdev)
+{
+	if (!hci_dev_test_flag(hdev, HCI_LE_ENABLED))
+		return -EOPNOTSUPP;
+
+	if (hci_dev_test_flag(hdev, HCI_ADVERTISING) ||
+	    hdev->adv_instance_cnt || !list_empty(&hdev->mesh_pending) ||
+	    pa_conn_advertises(hdev) || hdev->advertising_paused ||
+	    hdev->suspended)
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
+	 * Set Advertising too, which leaves its data in it. Its scan response
+	 * data stays: a set which is not scannable may hold it, and does not
+	 * send it.
+	 */
+	adv->adv_data_changed = true;
+	pi->has_set = true;
+
+	/* Not changed anymore once connect() was called */
+	params = pi->params;
+
+	hci_dev_unlock(hdev);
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
+	 * off ends what advertises. The train does not wait behind them: its
+	 * start would fail, or the train would end at once.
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
+	/* The controller has a train from here on. The socket keeps the
+	 * reference of connect() to the controller.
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
+/* connect() waits for the start of the train, with the lock of the socket
+ * held. As bt_sock_wait_state(), which would wait for its whole timeout if
+ * another thread has read the error of a start which has failed: the state
+ * of the socket tells here, also if the start has failed before the wait.
+ */
+static int pa_sock_wait_started(struct sock *sk, long timeo)
+{
+	DECLARE_WAITQUEUE(wait, current);
+	int err = 0;
+
+	add_wait_queue(sk_sleep(sk), &wait);
+	set_current_state(TASK_INTERRUPTIBLE);
+
+	while (sk->sk_state != BT_CONNECTED) {
+		if (sk->sk_state == BT_CLOSED) {
+			err = sock_error(sk) ? : -ECONNABORTED;
+			break;
+		}
+
+		if (!timeo) {
+			err = -EINPROGRESS;
+			break;
+		}
+
+		/* Not restarted: the socket is not bound anymore, and the
+		 * train starts all the same.
+		 */
+		if (signal_pending(current)) {
+			err = -EINTR;
+			break;
+		}
+
+		release_sock(sk);
+		timeo = schedule_timeout(timeo);
+		lock_sock(sk);
+		set_current_state(TASK_INTERRUPTIBLE);
+	}
+
+	__set_current_state(TASK_RUNNING);
+	remove_wait_queue(sk_sleep(sk), &wait);
+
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
+	/* A train has the advertising of the controller for itself, which
+	 * MGMT allows only to a trusted socket.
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
+	err = pa_sock_wait_started(sk, sock_sndtimeo(sk, flags & O_NONBLOCK));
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
+	/* Without subevents the fields of the subevents are 0. A train has up
+	 * to 128 subevents, and the controller checks the other fields.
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
+	/* A socket is of no use without it, see pa_sock_connect(), but makes
+	 * the list longer in which the socket of a train is looked up.
+	 */
+	if (!kern && !capable(CAP_NET_ADMIN))
+		return -EPERM;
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

