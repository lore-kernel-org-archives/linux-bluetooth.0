Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948455;
	b=iO54bIi7FogZBFF7t57Phfu1GwbIDT4zAw/LMzB30OFcWERGRfx0W89x1KbyZRxxDUDD
	 30zwT9p4Qw7ca1JZJrvGbSU0okbS7RENABx1a+RY8G7VRV56uyC7PczgBa5Wa0neF74Pk
	 HYImy1lRM1UAwW8g2S8ynUEy6CxkCuvoykizsP3GaVSG04cJU2GXd5xpK/7IOt5y8yDcD
	 B+ktdPNb3yee4kbqhUk/5L9MK5Yk5t5InAGaJu0Ko9KYAvaSDDp6xbrjRZg453g3Gvv95
	 YMmX22dYAcv1ImOC1okYgJjk1XB96J0Atpm8HpoX4xtXl0I0AK6Nae09KM2Xmzvhzew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aEjlAPAmh+YdFJu/MzX1Vnwg19B4pAFiBgt6q/cywjQ=;
	b=o6Jtue9Vz9pCMmsnjbiRuRgWVnmAZSv2HRj+djEuHby5tPShpYjh+CnxP8jES8PIYSxX
	 O2vldFknyJYTIAN4HVP4yXbN3dpmIcEy7MjmK7eJorB/9v+HjoVjZSUGxNFsPoHhVaxae
	 IHOolES4DZytd8OcIXTSf1A/iH6l8tUmzFhosWcXwCvuMff957maQPzrC+l45pJYbwpD9
	 +vfJh8rJuoTZMzVPilxkzDbQ9Hd3U6nG4+uC5sicb5e0Y/+hSNuAYfvnnc5+wQURTreMY
	 IXOkhP0H+HYjRiJx0QShIY+5F7ldVYrrJ0iEHSbTUCe4/yF89CzsV1vWyaiW5a82tZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=giop+D79;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD27606A338
	for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 14:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BD27606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=giop+D79
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efa726c156so84564f8f.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 06:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797948453; x=1798553253; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aEjlAPAmh+YdFJu/MzX1Vnwg19B4pAFiBgt6q/cywjQ=;
        b=giop+D79NlubGSUOl1rRJAHJv0rsoZMRwJKBJtKibdDr2hyTYavOzdYoLo+DTDg9CS
         2OKCW17eXnc8Loc6cjJlC0Xglconldo6yFr3OcPTBHTPcGpf+Z93ELzr6xcF8keqaSyb
         /sbTnHqLXyaHfVWQ2JCAeJit3Vr4Yhl92ozmHj+sP6SWKFP5FNvG4hbiaA3nfdcFtyC6
         Fi1Vo+KIuqP0YRMD066AtYDHBv3D5GBzRL5B0anicjLHnkleU71h6af4cry/EdxLHu7S
         6390ZIadV1tluk93zY1dA2yW7Ox8/1YHPrfd7pIvkJ+Xfpnazjcl3mMC4Ms8hNEHgjmW
         2Faw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948453; x=1798553253;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aEjlAPAmh+YdFJu/MzX1Vnwg19B4pAFiBgt6q/cywjQ=;
        b=AP0TAqUGXsCfl0rW00FO4NNZWtMwWWHiUpaCkIxvvWFjs/0Z24NQJoDJR3yH7RNhXm
         oDIIcrBuuPM++8CFdCG8QW2xGjTvztLmzu+b53RT8gTCuYSNlRgVPRht5AsMbx1oJ55j
         IaYkJQOSZuSGqI6+eAb/r/g5V3gtlxuYRnALH+cmfak/h7stmW2SLWmWpI3QrCiLwMyb
         1rjBBgOEGyLuYjhZPd7fh93IcRVo0aq5nijUz2tCiGZkLlrQtTT9Jb+4yczYUkIloy24
         3vmywNvJJS8woWKTuAhOk2iZteGKp3Few5jTT15apIOvZUyUmobedB60n7kspgsdJ60A
         AgvQ==
X-Gm-Message-State: AB4q+uG3LCmu8+RsPZx+STqROqghdURdjSkpmRY0V8WnaxXZudk2X8ri
	G2WQDubRISb1cM7INmRHSZS8yujYlCm/GTc3kWaQIR9qt25WmTADWD6bMUGPMq5i
X-Gm-Gg: AZFdTZcBFawSn6FBXGGaVLOb0W3/aULPMbuxmB36T65LABnxBpuJe4gue70RlPtzKhZ
	14BAwweVxiiPIEntZM6NKcFvyNpxCfXk+lGrQ2kuqSNfVPdl8jfOlgDbdVztE9DYAzkqT+/yqRR
	qQKdfikHoFQJTo7YDx25MvvdizmqMMp0Js7oauPmkGpGtqcPVz5ZUxah9G+dwraXft5d/LvInkx
	Y7p2taqV/P/io6Q1gUXhk0ctU5gcpUnCZjPXqsAA/hjpd7DoK64mp7H4cWOd/U4U16boelXOOmx
	vqYZh3xaanEI+vFtegzOjGRljysoX9KCCFcQ0Td6s8EdsKyIX5ifACCCEmq5ThwTk/sXhVrZJ7b
	3pg0mjjP+r3JdorCnyEltwczck8QdGrYEgWMGpWB9esPj5nskIW7GkUQiivgngaN/vNXRIxOSiA
	Gvxyq0YY3vVMH+2vtW89PDZQWrwwFllj1fbbydFNanYg6TR9sKkjWHTa2cTpXD37Frs6qb/5cX8
	3GOHDcCPltyabMNb/1c3NgrW0MeXHyAxkboQVh03iRS57iZcDVG7uRJ1j/8zU6c4UqqzKIA5dEF
	HZkgeZa/NVk8/MT/c/8QEqdX5QTo2mnv37t8d+85YdO4BTyple1wwpkWr84TLEb52ABDyJr0onO
	EYxZoSSuEmI5zbhfjIt/n
X-Received: by 2002:a05:600c:2188:b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bdcf80d573mr30887915e9.0.1797948452435;
        Tue, 22 Dec 2026 06:07:32 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3a5:7b00:6edb:a554:bdbe:1b26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm301629175e9.7.2026.12.22.06.07.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:07:32 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH 4/7] Bluetooth: PA: Add periodic advertising sockets
Date: Tue, 22 Dec 2026 15:07:15 +0100
Message-ID: <20261222140718.653612-5-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222140718.653612-1-rolandschober1968@gmail.com>
References: <20261222140718.653612-1-rolandschober1968@gmail.com>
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
patch adds it. Its struct starts with a version, as struct
bt_iso_qos_ext does, so that fields can be added at its end.
BT_PA_ADV_DATA takes the data of the advertising set which announces
the train. The advertising is neither connectable nor scannable, on the
LE 1M PHY and without a timeout.

connect() queues one function which sets up the advertising set and
its train and enables both. If a step fails, connect() fails with that
error and the set is removed again. Nothing is kept for a second try,
and nothing of a train exists before connect() or after close().

The train has a connection of type PA_LINK, in the role of the central,
as the BIS of a broadcaster has one. Power off, suspend and the removal
of the controller end connections, and the socket gets the error from
there, without a hook in any of them. A started train is not reported
to the other protocols: ISO takes a PA_LINK which is reported as
connected for the synchronization to a train and hands it to a
listening socket.

Set Low Energy off has no connections to end, and it forgets the
advertising instances without removing their sets from the controller.
The train is ended there by a call, before that.

A controller has one train, and none while something else advertises:
connect() fails with -EBUSY while there is a train, an advertising
instance, Set Advertising, or a BIG which the controller sends. The
train uses advertising instance 1, which is free then. HCI_LE_PA_TRAIN
is set from connect() until the set is removed, for the checks the
other way round, which the next patch adds.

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
 include/net/bluetooth/bluetooth.h |  32 +-
 include/net/bluetooth/hci.h       |   1 +
 include/net/bluetooth/hci_core.h  |   1 +
 include/net/bluetooth/pa.h        |  40 ++
 net/bluetooth/Makefile            |   2 +-
 net/bluetooth/af_bluetooth.c      |   4 +
 net/bluetooth/mgmt.c              |  70 +++-
 net/bluetooth/pa.c                | 640 ++++++++++++++++++++++++++++++
 8 files changed, 786 insertions(+), 4 deletions(-)
 create mode 100644 include/net/bluetooth/pa.h
 create mode 100644 net/bluetooth/pa.c

diff --git a/include/net/bluetooth/bluetooth.h b/include/net/bluetooth/bluetooth.h
index 777bc1a0336b..08453a5f015c 100644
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
@@ -775,6 +779,32 @@ static inline bool iso_inited(void)
 }
 #endif
 
+#if IS_ENABLED(CONFIG_BT_LE)
+int pa_init(void);
+int pa_exit(void);
+bool pa_inited(void);
+void pa_train_abort_sync(struct hci_dev *hdev);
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
+static inline void pa_train_abort_sync(struct hci_dev *hdev)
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
diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 00f310265bcf..eba40e705b90 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -846,6 +846,7 @@ struct hci_conn {
 	void		*l2cap_data __guarded_by(&proto_lock, &hdev->lock);
 	void		*sco_data;
 	void		*iso_data __guarded_by(&proto_lock);
+	void		*pa_data;
 
 	struct list_head link_list;
 	struct hci_conn	*parent;
diff --git a/include/net/bluetooth/pa.h b/include/net/bluetooth/pa.h
new file mode 100644
index 000000000000..23d88ec64dba
--- /dev/null
+++ b/include/net/bluetooth/pa.h
@@ -0,0 +1,40 @@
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
+ * num_subevents 0 the train is plain periodic advertising, otherwise
+ * Periodic Advertising with Responses.
+ *
+ * New fields are added at the end of this struct, as for struct
+ * bt_iso_qos_ext: version tells which fields are valid.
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
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 51dea11b269f..881a507a95d4 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -2244,6 +2244,9 @@ static int set_le_sync(struct hci_dev *hdev, void *data)
 	mutex_unlock(&hdev->mgmt_pending_lock);
 
 	if (!val) {
+		/* The train of a PA socket ends with Low Energy */
+		pa_train_abort_sync(hdev);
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
@@ -5320,6 +5336,55 @@ static int set_iso_socket_func(struct sock *sk, struct hci_dev *hdev,
 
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
@@ -5337,6 +5402,7 @@ static const struct mgmt_exp_feature {
 	EXP_FEAT(le_simultaneous_roles_uuid, set_le_simultaneous_roles_func),
 #ifdef CONFIG_BT_LE
 	EXP_FEAT(iso_socket_uuid, set_iso_socket_func),
+	EXP_FEAT(pa_socket_uuid, set_pa_socket_func),
 #endif
 
 	/* end with a null feature */
diff --git a/net/bluetooth/pa.c b/net/bluetooth/pa.c
new file mode 100644
index 000000000000..8bd3a1598c45
--- /dev/null
+++ b/net/bluetooth/pa.c
@@ -0,0 +1,640 @@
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
+struct pa_pinfo {
+	struct bt_sock		bt;
+	bdaddr_t		src;
+	__u8			src_type;
+	__u8			sid;
+	struct bt_pa_params	params;
+	__u8			adv_data[HCI_MAX_EXT_AD_LENGTH];
+	__u8			adv_data_len;
+	struct hci_dev		*hdev;	/* From connect() to release() */
+	struct hci_conn		*hcon;	/* Under hdev->lock, holds a reference */
+};
+
+#define pa_pi(sk) ((struct pa_pinfo *)sk)
+
+/* The controller has no train anymore: the next one may be started */
+static void pa_train_free(struct hci_dev *hdev)
+{
+	hci_remove_adv_instance(hdev, PA_INSTANCE);
+	hci_dev_clear_flag(hdev, HCI_LE_PA_TRAIN);
+}
+
+static void pa_stop_complete(struct hci_dev *hdev, void *data, int err)
+{
+	hci_dev_lock(hdev);
+	pa_train_free(hdev);
+	hci_dev_unlock(hdev);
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
+/* Stop a train which has lost its connection, with hdev->lock held */
+static void pa_stop(struct hci_dev *hdev)
+{
+	/* A controller which is down has lost the train already */
+	if (hci_cmd_sync_queue(hdev, pa_stop_sync, NULL, pa_stop_complete))
+		pa_train_free(hdev);
+}
+
+static int pa_start_sync(struct hci_dev *hdev, void *data)
+{
+	struct hci_conn *hcon = data;
+	struct bt_pa_params params;
+	struct sock *sk;
+	u8 sid;
+
+	hci_dev_lock(hdev);
+
+	/* The socket was closed or the train was ended meanwhile */
+	sk = hci_conn_valid(hdev, hcon) ? hcon->pa_data : NULL;
+	if (!sk) {
+		hci_dev_unlock(hdev);
+		return -ECANCELED;
+	}
+
+	/* Set Low Energy off ran before, after connect() had checked it */
+	if (!hci_dev_test_flag(hdev, HCI_LE_ENABLED)) {
+		hci_dev_unlock(hdev);
+		return -EOPNOTSUPP;
+	}
+
+	/* Set Advertising was queued before the train was accepted */
+	if (hci_dev_test_flag(hdev, HCI_ADVERTISING)) {
+		hci_dev_unlock(hdev);
+		return -EBUSY;
+	}
+
+	/* Not changed anymore once connect() was called */
+	params = pa_pi(sk)->params;
+	sid = pa_pi(sk)->sid;
+
+	hci_dev_unlock(hdev);
+
+	return hci_start_per_adv_sync(hdev, PA_INSTANCE, sid, 0, NULL,
+				      MGMT_ADV_FLAG_SEC_1M,
+				      params.min_interval,
+				      params.max_interval, 0);
+}
+
+static void pa_start_complete(struct hci_dev *hdev, void *data, int err)
+{
+	struct hci_conn *hcon = data;
+	struct sock *sk;
+
+	bt_dev_dbg(hdev, "hcon %p err %d", hcon, err);
+
+	/* The connection was deleted while the start was queued. That
+	 * cancels the entry with hdev->lock held, and whoever deleted the
+	 * connection ends the train.
+	 */
+	if (err == -ECANCELED)
+		goto put;
+
+	hci_dev_lock(hdev);
+
+	if (!hci_conn_valid(hdev, hcon))
+		goto unlock;
+
+	if (err) {
+		/* Ends in pa_connect_cfm(), which undoes what was started */
+		hci_conn_failed(hcon, bt_status(err));
+		goto unlock;
+	}
+
+	/* The other protocols are not told: the train is not theirs */
+	hcon->state = BT_CONNECTED;
+
+	sk = hcon->pa_data;
+	if (sk) {
+		lock_sock(sk);
+		sk->sk_state = BT_CONNECTED;
+		sk->sk_state_change(sk);
+		release_sock(sk);
+	}
+
+unlock:
+	hci_dev_unlock(hdev);
+put:
+	hci_conn_put(hcon);
+}
+
+/* The train has lost its connection, with hdev->lock held: the socket gets
+ * the error and what the controller still has of the train is removed.
+ */
+static void pa_conn_del(struct hci_conn *hcon, int err)
+{
+	struct sock *sk = hcon->pa_data;
+
+	if (!sk)
+		return;
+
+	bt_dev_dbg(hcon->hdev, "hcon %p sk %p err %d", hcon, sk, err);
+
+	hcon->pa_data = NULL;
+	pa_pi(sk)->hcon = NULL;
+
+	pa_stop(hcon->hdev);
+
+	lock_sock(sk);
+	sk->sk_state = BT_CLOSED;
+	sk->sk_err = err;
+	sk->sk_state_change(sk);
+	sk_error_report(sk);
+	release_sock(sk);
+
+	hci_conn_put(hcon);
+	sock_put(sk);
+}
+
+/* A train which could not be started, or was ended before it was */
+static void pa_connect_cfm(struct hci_conn *hcon, __u8 status)
+{
+	if (status)
+		pa_conn_del(hcon, bt_to_errno(status));
+}
+
+/* Power off, suspend and a controller which is removed end the train */
+static void pa_disconn_cfm(struct hci_conn *hcon, __u8 reason)
+{
+	pa_conn_del(hcon, bt_to_errno(reason));
+}
+
+/* Set Low Energy off ends the train of a controller. It forgets the
+ * advertising instances and leaves their sets to the controller, so the
+ * set of the train is removed here, before that.
+ */
+void pa_train_abort_sync(struct hci_dev *hdev)
+{
+	struct hci_conn *hcon;
+
+	if (!hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN))
+		return;
+
+	hci_dev_lock(hdev);
+
+	hcon = hci_conn_hash_lookup_role(hdev, PA_LINK, HCI_ROLE_MASTER,
+					 BDADDR_ANY);
+	if (hcon)
+		hci_conn_failed(hcon, HCI_ERROR_LOCAL_HOST_TERM);
+
+	hci_dev_unlock(hdev);
+
+	pa_stop_sync(hdev, NULL);
+}
+
+static struct hci_cb pa_cb = {
+	.name		= "PA",
+	.connect_cfm	= pa_connect_cfm,
+	.disconn_cfm	= pa_disconn_cfm,
+};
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
+static int pa_start(struct sock *sk, struct hci_dev *hdev)
+{
+	struct pa_pinfo *pi = pa_pi(sk);
+	struct hci_conn *hcon;
+	struct adv_info *adv;
+	int err;
+
+	hci_dev_lock(hdev);
+
+	if (!hdev_is_powered(hdev)) {
+		err = -ENETDOWN;
+		goto unlock;
+	}
+
+	if (!hci_dev_test_flag(hdev, HCI_LE_ENABLED) ||
+	    !ext_adv_capable(hdev) || !per_adv_capable(hdev)) {
+		err = -EOPNOTSUPP;
+		goto unlock;
+	}
+
+	/* One train on a controller, and nothing else which advertises */
+	if (hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN) ||
+	    hci_dev_test_flag(hdev, HCI_ADVERTISING) ||
+	    hdev->adv_instance_cnt || pa_has_big(hdev)) {
+		err = -EBUSY;
+		goto unlock;
+	}
+
+	/* The connection ends with the controller, at power off, suspend or
+	 * its removal, which is how the socket gets to know of it.
+	 */
+	hcon = hci_conn_add_unset(hdev, PA_LINK, BDADDR_ANY, 0,
+				  HCI_ROLE_MASTER);
+	if (IS_ERR(hcon)) {
+		err = PTR_ERR(hcon);
+		goto unlock;
+	}
+
+	/* Not the periodic advertising of a BIG */
+	hcon->iso_qos.bcast.big = BT_ISO_QOS_BIG_UNSET;
+	hcon->state = BT_CONNECT;
+
+	adv = hci_add_per_instance(hdev, PA_INSTANCE, pi->sid,
+				   MGMT_ADV_FLAG_SEC_1M, 0, NULL,
+				   hdev->le_adv_min_interval,
+				   hdev->le_adv_max_interval);
+	if (IS_ERR(adv)) {
+		err = PTR_ERR(adv);
+		goto del;
+	}
+
+	adv->pending = false;
+	hci_set_adv_instance_data(hdev, PA_INSTANCE, pi->adv_data_len,
+				  pi->adv_data, 0, NULL);
+
+	err = hci_cmd_sync_queue(hdev, pa_start_sync, hci_conn_get(hcon),
+				 pa_start_complete);
+	if (err) {
+		hci_conn_put(hcon);
+		hci_remove_adv_instance(hdev, PA_INSTANCE);
+		goto del;
+	}
+
+	hci_dev_set_flag(hdev, HCI_LE_PA_TRAIN);
+
+	sock_hold(sk);
+	hcon->pa_data = sk;
+	pi->hcon = hci_conn_get(hcon);
+
+	hci_dev_unlock(hdev);
+
+	return 0;
+
+del:
+	hci_conn_del(hcon);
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
+static int pa_sock_setsockopt(struct socket *sock, int level, int optname,
+			      sockptr_t optval, unsigned int optlen)
+{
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
+		if (params.version != BT_PA_PARAMS_VERSION_1 ||
+		    params.min_interval < 0x0006 ||
+		    params.min_interval > params.max_interval) {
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
+		if (optlen > sizeof(pa_pi(sk)->adv_data)) {
+			err = -EINVAL;
+			break;
+		}
+
+		if (copy_from_sockptr(pa_pi(sk)->adv_data, optval, optlen)) {
+			err = -EFAULT;
+			break;
+		}
+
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
+	struct hci_conn *hcon;
+
+	if (!sk)
+		return 0;
+
+	hdev = pa_pi(sk)->hdev;
+	if (hdev) {
+		hci_dev_lock(hdev);
+
+		/* The train ends with its socket. Its connection is gone
+		 * already if it ended while the sockets were switched off.
+		 */
+		hcon = pa_pi(sk)->hcon;
+		if (hcon) {
+			pa_pi(sk)->hcon = NULL;
+
+			if (hci_conn_valid(hdev, hcon)) {
+				hcon->pa_data = NULL;
+				hci_conn_del(hcon);
+			}
+
+			hci_conn_put(hcon);
+			pa_stop(hdev);
+			sock_put(sk);
+		}
+
+		hci_dev_unlock(hdev);
+		hci_dev_put(hdev);
+	}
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
+	sk->sk_sndtimeo = PA_CONN_TIMEOUT;
+
+	pa_pi(sk)->src_type = BDADDR_LE_PUBLIC;
+	pa_pi(sk)->params.version = BT_PA_PARAMS_VERSION_1;
+	pa_pi(sk)->params.min_interval = 0x0050;	/* 100 ms */
+	pa_pi(sk)->params.max_interval = 0x0050;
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
+	hci_register_cb(&pa_cb);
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
+	hci_unregister_cb(&pa_cb);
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

