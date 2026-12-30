Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632476;
	b=KeIafZA12XYq8V9tP16E1qlWlPndk8Ls2xnK7oLMGfcupXJkGD6SpAAkV2h2+cqXyQcK
	 FcUz15eUph5z499/ifGm79NuLsGlbi/q/0+ZOKmtCT7Fg92WJg4yuLDOp6RXzWi/kVix2
	 WxCCfUkHfalm8JqQ/b9ijwMal17H20jWvtKVt11vlzDMI5I1bQ9aQfgvOW2gXgvUw2RdJ
	 DYGnQqckpaBA5HzFVC4ZqXHIk6QLPv49ibbKoLYZ9/Ic6iY7P7/YZzxsxIqJd/qMpAhVk
	 guG3T6WgVS0LI+PmorY5BOsWWEXiGF9wTFunSTI5vkwBPGQ+a2Am10pZNsKezJFh9oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DraQxpau4QbkEKuS7BJgme6digjtUABwqSzcKIWi52w=;
	b=4sfqyHWEwm1z/5qnQ9JmpSdtNLY74pguLa+IIifQe5xfGt4ytr/G8OjPq4Qr/oWhednJ
	 QtMhb5G3iS5aKHIJx+6K7p1K+FDxaKdnU1p3USBovBmikB1ptl0wbJLlr38DP5X7V+EDH
	 aRsrFxqoq0spizJ7gJ3nokpGOTMdxs1cPRCA64z1vekFEbX/qsAcMuCM5z7dBV9mvXvjp
	 Jq3hDeVHUsHGHTL1bTziDohqcUBqrKsy5bJ9OCkn6LkpOY8MDZpwTJaMYlQWzVUiVblxH
	 VqUgPqFIlUwycb/DPRkCQ0fz7j1pOHi3KCBka6r1aXE/OIH2Pc4sd1Rvbjc9tbP5azw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OwJVs6/7";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D128B606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 12:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D128B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OwJVs6/7
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef47a892afso801576f8f.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 04:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798632474; x=1799237274; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DraQxpau4QbkEKuS7BJgme6digjtUABwqSzcKIWi52w=;
        b=OwJVs6/7QjEk69AGfMvRIMUtrgPn8uV+W24mkXzzLwjHbc+1JW2qhBz9XCsoaXqbz4
         Xl7Nb+YxTRHKXVFxRn5jvard3uC9e6mDbAlkHvb3bh1iuafg/13QrgbsKD6UE+UT29o3
         0o9pXI7RZ7BQgPLX5eAlsYy56hlv/7iBj0lEhUQZr15WMaT1CMTf4Kr1XMHV0Dnexyr0
         vrWcOnAvvcXWvA8v7iEiANYMRJa/E1NCVBPLlQOYcXuICnHsllg16IR4xTDQWS/Nr17e
         3esVlAlcS1x8GaGkRk+/174+RQTsunix3BM5kg5DHGhDZx0CwO8X8T8tmTfEvWI7QLfd
         9d4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632474; x=1799237274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DraQxpau4QbkEKuS7BJgme6digjtUABwqSzcKIWi52w=;
        b=igVfq0eqa8gPEZdzuQdtKRfIXqfTrZGtIAltI/YxGh44fXtM1TQF6eubDIE7+0EgPh
         O/t8WtmKVM6XwVBbN80zYAZuQPO0YYG53jlDdL8XL3mSf2HPQShETnXqN4BGtOkoqCSM
         yzJFHzACYwEvRcLIK6l86ciWxyXDFe2aKF9CEcf5W0Zgr7ddLn6ARkw+gn8hWKSJV1ER
         ZaqpL7mJ0w9oCnkE1Qas9gbpxQwtG7Kl2ybzyayQLplvxwKkgEmTviAlxMu5OW9AcVUj
         PwPFTM0eTTYJfCMO7DP4rU+fTsk14D0FTCZc2CBUGqdrnUW+dzaZp3iS8oogCrgda+jk
         5Ymg==
X-Gm-Message-State: AB4q+uHfaNG7w9qOnuN13vsg9WAXPYicjFAHi5lhWBy+gwo5fOW/VACv
	PIjbw3ZNkhquoBOV5RmCqxPfc/pZQmypjymopSPfcyAD8/3MyYIO5BeHIsYJ/w==
X-Gm-Gg: AZFdTZfp+iax9yen2w3ula6mOkx8DKcMTsnZ+0zbhZc459S9PoJedZsUl02tKWJVExk
	yQysW6NTiYDQK9ja15IIiVe5qE/zV5KcUv7YBsr+21vlbbPsCbsv2pmOtzPj/mSvEqnW6b/mTIj
	bSskQghfk8IPDSYKQ14zoTyaftARn7Gi/VylkfcEeE1gvEoETHpOeLKUVMH1lLGv5aCjL6x5ZA/
	43WQS8Qe8WRWQ4MOzh/Fh30mnawIbBNk7QeFnuDwPkU3mqIFa5wU36Ycg1gsmdE8R9GH1fX5tI3
	iH+5smxsle3Sr6HAijdQIGk+Sd2PQbwLgKjL7dRpPX7eoZbEDAN3NV2hT3tMWIJ+ZrZ1odmpJYQ
	81+y8FEb6ZyRJ7qw3oIh1+igRZSTSZoBue3pts53eYV2mH1qN984LI+2yA67ClF8tcm08P2E0Iv
	zwLNo+nlOhnVLXx8hX7jgCJri8zpv8A5s27RAi3lF6YtQLb9NpudhxSNR2gsG8iPbnFvXOgNxSA
	xiuvkCyf+H0hVXl/pwBfS54VHWttYDEQ0j/BmO6galRrcZVGks8Teqehk8D4Ox0NaozK5aZjn5S
	/YB8WmPSh/G0gSiLoH+H5radDlHI55IUv/xsFrlmW/J1qo8VnCMeoT1hHCTuuJLyxvTLjw6PaUE
	=
X-Received: by 2002:a05:6000:610:b0:4f1:5817:ae39 with SMTP id ffacd0b85a97d-4f15817affcmr33989724f8f.5.1798632474268;
        Wed, 30 Dec 2026 04:07:54 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3bc:7f00:2919:6681:3446:5e6e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm50194183f8f.41.2026.12.30.04.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:07:54 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ 08/10] lib: Add BTPROTO_PA and PA socket definitions
Date: Wed, 30 Dec 2026 13:07:35 +0100
Message-ID: <20261230120737.1566024-9-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230120737.1566024-1-rolandschober1968@gmail.com>
References: <20261230120737.1566024-1-rolandschober1968@gmail.com>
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

Add the protocol number, the socket address, the two socket options
and the message types of the periodic advertising socket.

A socket is one periodic advertising train of the local controller,
plain or with responses (PAwR): bind() takes the address of the
controller and the advertising SID, connect() to BDADDR_ANY starts
the train and close() ends it.

Assisted-by: Claude:claude-opus-5-5
---
 Makefile.am               |  3 +-
 lib/bluetooth/bluetooth.h |  4 ++
 lib/bluetooth/pa.h        | 91 +++++++++++++++++++++++++++++++++++++++
 3 files changed, 97 insertions(+), 1 deletion(-)
 create mode 100644 lib/bluetooth/pa.h

diff --git a/Makefile.am b/Makefile.am
index fe435bba2..9b1d6ae7a 100644
--- a/Makefile.am
+++ b/Makefile.am
@@ -78,7 +78,8 @@ lib_headers = lib/bluetooth/bluetooth.h lib/bluetooth/hci.h lib/bluetooth/hci_li
 		lib/bluetooth/sco.h lib/bluetooth/l2cap.h lib/bluetooth/sdp.h lib/bluetooth/sdp_lib.h \
 		lib/bluetooth/rfcomm.h lib/bluetooth/bnep.h lib/bluetooth/cmtp.h lib/bluetooth/hidp.h
 
-extra_headers = lib/bluetooth/mgmt.h lib/bluetooth/uuid.h lib/bluetooth/iso.h
+extra_headers = lib/bluetooth/mgmt.h lib/bluetooth/uuid.h lib/bluetooth/iso.h \
+		lib/bluetooth/pa.h
 extra_sources = lib/bluetooth/uuid.c
 
 BUILT_SOURCES = $(ell_built_sources) src/builtin.h
diff --git a/lib/bluetooth/bluetooth.h b/lib/bluetooth/bluetooth.h
index 58bb65d7b..119612090 100644
--- a/lib/bluetooth/bluetooth.h
+++ b/lib/bluetooth/bluetooth.h
@@ -39,6 +39,7 @@ extern "C" {
 #define BTPROTO_HIDP	6
 #define BTPROTO_AVDTP	7
 #define BTPROTO_ISO	8
+#define BTPROTO_PA	9
 
 #define SOL_HCI		0
 #define SOL_L2CAP	6
@@ -374,6 +375,9 @@ enum {
 
 #define BT_PKT_SEQNUM		22
 
+#define BT_PA_PARAMS		23
+#define BT_PA_ADV_DATA		24
+
 #define BT_SCM_PKT_SEQNUM	0x05
 
 /* Byte order conversions */
diff --git a/lib/bluetooth/pa.h b/lib/bluetooth/pa.h
new file mode 100644
index 000000000..b11bf811a
--- /dev/null
+++ b/lib/bluetooth/pa.h
@@ -0,0 +1,91 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ *
+ *  BlueZ - Bluetooth protocol stack for Linux
+ *
+ */
+
+#ifndef __PA_H
+#define __PA_H
+
+#ifdef __cplusplus
+extern "C" {
+#endif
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
+	uint8_t		pa_bdaddr_type;
+	uint8_t		pa_sid;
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
+	uint16_t	version;
+	uint16_t	min_interval;		/* 1.25 ms */
+	uint16_t	max_interval;		/* 1.25 ms */
+	uint8_t		num_subevents;
+	uint8_t		subevent_interval;	/* 1.25 ms */
+	uint8_t		response_slot_delay;	/* 1.25 ms */
+	uint8_t		response_slot_spacing;	/* 0.125 ms */
+	uint8_t		num_response_slots;
+	uint8_t		reserved;
+};
+
+/* BT_PA_ADV_DATA is the data of the advertising set which announces the train,
+ * up to 251 octets. While BR/EDR is disabled, a Flags field of 3 octets is sent
+ * in front of data which has none, if it fits.
+ */
+
+/* sendmsg() sets the periodic advertising data of a train without subevents,
+ * up to 252 octets. An empty message removes the data.
+ *
+ * sendmsg() returns once the message is queued: an error of the controller is
+ * not reported, and close() drops a message which is still queued. The next
+ * sendmsg() waits until the message was sent. It fails with -EAGAIN on a
+ * socket which does not block, or after the send timeout (SO_SNDTIMEO, 20
+ * seconds by default).
+ */
+
+/* A train with subevents exchanges messages with its controller. Without
+ * subevents, recvmsg() fails with -EOPNOTSUPP.
+ *
+ * recvmsg() returns one event of the controller, as its parameters with a
+ * type in the place of the advertising handle:
+ */
+#define BT_PA_SUBEVENT_DATA_REQ	0x01	/* subevent_start,
+					 * subevent_data_count
+					 */
+#define BT_PA_RESPONSE_REPORT	0x02	/* subevent, tx_status, num_responses,
+					 * and the responses
+					 */
+
+/* sendmsg() takes the answer to BT_PA_SUBEVENT_DATA_REQ, as the parameters of
+ * LE Set Periodic Advertising Subevent Data without the advertising handle:
+ * num_subevents, and for each of them subevent, response_slot_start,
+ * response_slot_count, data_len and the data.
+ */
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* __PA_H */
-- 
2.47.3

