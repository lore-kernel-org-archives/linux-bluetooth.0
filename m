Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713538;
	b=XXPZ4u04DtITqabk530bwv0DFzouvjjjcI7hofz4e9DhqZOdPU8neIWOE8JGyifwY7gK
	 CEvMG4++AJD4H929gVY+elUTExJ5tJFRudSlI+uela3ZwUvdphXjy+66TTOVYV8ipcItZ
	 DLDbr3Uoy5pvgU+wtW8DOPZxlzTV1iUVvKjk4FOKpjfpTyP+guKBnNU5jN+RivD8D+4co
	 rQNcdXxxMOqPpN6k0MQy316ptE93msTPrQ2m3HTWWUoieg5O8WY1wWDz8smLp8E39PVX0
	 gUS4VGDDhvWoPmW/rogUtXq4q7yRoLb4joWpQ5mxCa06GHdZMA3x45qGtG+U/qR/LFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DraQxpau4QbkEKuS7BJgme6digjtUABwqSzcKIWi52w=;
	b=aooPRf80YLrQYBXSqvcPeNcA7z2qu0ZNJEr9MfcsBoYjbqf8Wj9odEwzEDijy6bRlrJ0
	 tD50sLQikYuENHRoKkmFYbq/Giw1ACsQH8YKMF1q1s0HzduWOlD7n9t7ehc73EzJlpep2
	 dinxvaImDO6xkd5IRHaEz5T1PJwQlWCuB5wRHkHts8GG0LA/yjDAqJAZMZDyWJa28vLzs
	 q8jf6/shE/4uLO+6xYtfCIaGfR1XPLMQowqnJz3nz845S98U9HTXctd9jzajl0ZsvI4rc
	 rX8g4AceVB/4s9b7NOje+M9O5lLuYVInZMnjznYIca5XlaAbsiNmVHSsoYTOiuEGZEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nnd5GHI5;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9047606A68A
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 10:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9047606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nnd5GHI5
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ef19ad391bso812830f8f.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 02:38:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713536; x=1799318336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DraQxpau4QbkEKuS7BJgme6digjtUABwqSzcKIWi52w=;
        b=nnd5GHI5/wGx9bmOUgxxlbJmZSBaL34ZTCHgC/CyuasAGhKTOx45qybyKhgWdOj28C
         N3Q1RixUdno9Db8HfYGPpIxFpad6M9j59TqFLhBCjBPktol5uH7JpC3qdW5qYO2ybt/R
         iXBxXv/1jzMHFAYJFGjt+VlZ3SqYfm8X2a8XlWlzzjWfPdOFGG4tTqX7tu+rTpm+wx5p
         pS3utZ1OWZmqECrOjZQV/faFcHnA8qAnCJNnhMybrhr1bAUmZFCecmoRXl9DOq61G5jb
         f12f0zl4P8PqqSj5JpK+wZWDvBmn2iCKmsRw0JrzrO9xre1FM3BqPNcPBJI6oB7+jUPO
         11Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713536; x=1799318336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DraQxpau4QbkEKuS7BJgme6digjtUABwqSzcKIWi52w=;
        b=ZAcyijNJUF835/hoZI/F9vDTBSFG42vriCFlQyRt/8dvNTk63BAILXOqAwaNi7LTEL
         BhxPdBsFrm3SBwjFfA58V+bT7F8uMJ5LIT5qFufubj4y7+JIQTUsoXKQMZaptdNcbRDp
         CkM+8uUNNApJtNwDUtZgIyKSHhKC+0O6lk2RFFZXVBr05Fz2+M9hFiu5iqrBMDiOFQNN
         pFaaNtECgLbbHdlYO8cl+/tWK2gyKWxJEycswnMrBIYtgdVCjrfPS0pNq4ykdjnoCUK2
         VR95Z/js0RJOcbVwdW0FIQuJRoS8apbLcMiCh8PwyQ1vnXBACTlEbgbnfjdfKHrp6DyY
         pB8g==
X-Gm-Message-State: AB4q+uEEOF1KIsObGu/jPN0GTaijirYNWSF++6tXmq4v9XjsZur6yZFB
	EGxaV92kKGZCBZxBWDmjJuYGRQA0md6o/sKYFMJPZzfh4bdLFupilsesACkY0Zi6
X-Gm-Gg: AZFdTZcoXWzclukcA2Twao9wxUvuAKQfIEwEO/eGwQbA5d2cJo5OXQ+PLkuAE3K6QGX
	LWq2auwiOuWxYR735fB5I0PbZgl8VpsDdV1BHk+VoRJVfJL3f4yO7lwSXUFEqGLNUnJDoNTKQjV
	sNyjgx1KmnIpXcBSH/EdRlzHbepXPlPYVTfO8wcMKDTGI6BiMi+f1BUx/pnjDdrJL87UZbG1DD5
	Jp7fpJobyIJh+npXyBAodOaitEO/wnK2WxQvGQH18DDIqJCDx31j/K4/Glpz/gDIxzIxj2WgzTu
	tIe4SQWkznpOrbTkcB/vNWfy5R36xGojIIlZnmEMzLIhw9AGdO4R3otIWRl2qj/+CqNnyDu7iWM
	qWeCwVPzMQxsfGfU5TqfxtVX1IgzhncI1y3O8AlJJfPnnISdNUWY8prNB3h/DByq50acbGuHRjM
	g4xvZocYQDgzaARNwpPkxDnhspMrMOhQZDo65xnR5c0MQpYG48bln65mmG0ASIOibbXwWjtl+ST
	UWnSvHRd65mzEXsLCrKljsG0nRRt4WoMzU3Cz+vEiey+eLxSlQ8lPMgEkdRx4JzQuhgiMCCdNAW
	soWYSlSNvBocJdyy9fykz3VkafL3vBHQv/LTrifBB9urN9qR38ksAbQPMcGdkoonF2PdGhJQjlg
	=
X-Received: by 2002:a05:600c:e558:10b0:4bd:d38b:41f3 with SMTP id 5b1f17b1804b1-4bdd38b4648mr276623775e9.0.1798713535996;
        Thu, 31 Dec 2026 02:38:55 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b38e:bf00:260d:f00f:b858:8c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm401134555e9.1.2026.12.31.02.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:38:55 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v2 08/10] lib: Add BTPROTO_PA and PA socket definitions
Date: Thu, 31 Dec 2026 11:38:37 +0100
Message-ID: <20261231103839.1924720-9-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231103839.1924720-1-rolandschober1968@gmail.com>
References: <20261231103839.1924720-1-rolandschober1968@gmail.com>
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

