Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737294;
	b=ACNQK3dXW1+0rrLM+54wg9Yyb621qwE4PerVULPlMwpCgiT0+dVAuTGZtzJv8y2xLdza
	 mxoYDch1QlUGDVONg5rf/U5DqJhcDgRbZqNtMJWtvjGq1rn0tWAVMn5ksy4GIbmLcnB2G
	 7u32zjC7/eEvqMq/jYF/CChro9MTZKnDk/rQlXlIP6Y9vxf+ltcXJp3mSgh19foLE0DJD
	 n2fRaABZoRyl64Hb2sCoJyUnKz2rt9dHFCldcWGbUaK+SWruWYZNvXovlCb06ZjDcAPwi
	 2zUkE9LDIVheXhEPRNr2kpvnBPk9WV2cPkBMLNG2TIf7DkDFkITjFi1qnLDYqkdxT2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oXZ/sjO5Op4JtbvVwDpf7NCOqS0N2R6UFzU4RNFE3NQ=;
	b=TqwsS6SOeWWCtxxoLpRCMiZl58OZGmnu0hdP6jxZ9eimVfV4HMQ/hCcAjLl3s3isbFuc
	 ESF/3As712r/rUyIL65NXVnQA9/B1L0VFjW81ZnhdQ5Fz1BExHNJIhu1BLIRnNwMQ/ZCq
	 GiPvK4CJHROguSKIUMB7NhzfJ4z/1DpQTtuVzzhXXVFcsz2HhWKKkeHSmWb5mpoFG9e8m
	 j19GPOT71oTwZohm35o7W1DFWl3dPDYmDox3xHKF5hrP+cd3AE/mxyPCG81NqkZoPrwpf
	 jXK/WL7i8Z49jYzEUgolGBmSW9ZoYus0myXSEccn0W7wz+LR4V+zl9dXXvM+lIKbKzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b="l47eoxe/";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B67606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43B67606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=l47eoxe/
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so554603f8f.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:41:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796737292; x=1797342092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oXZ/sjO5Op4JtbvVwDpf7NCOqS0N2R6UFzU4RNFE3NQ=;
        b=l47eoxe/8+nX7G9hcPl3ZB2aLaRJEmuB6SSsItlK2DF2ipoVNdSqOanskZsdk91pIM
         gM3b7caitCcY4YnWueZhZnkvIpGp4adgjxxyeq8t+pVOQEYCc8Q7pE7iM7fvFfgef/cH
         DLl8m9YHNeJw+wI7JP7HJ2ORvmQLqD4isv+i4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737292; x=1797342092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oXZ/sjO5Op4JtbvVwDpf7NCOqS0N2R6UFzU4RNFE3NQ=;
        b=EBrGKcGqzD6opRHiMDCZrdK70RMcN/vmkU0knDa9BBel9lJ1CRmpdB57ZLJ1CdZLRv
         U+24JPh8wNtUj2FpUU/5hNfvSfHxM4Ts0TnefRZFYq3Nr2KP6kuaHu3IErvdYnksCgqE
         lovQi/bEwQnq9b+/M3C83QnxO1/hFcWcHA/X3ky3HbemSrESTDcjRUIBn+Fjx9j2xFqp
         LX67zMAzPnIhvPQhYk96hAReD/R3AwPTwnCkt6lZMI6iMcSb1h98XB4quj7NTwVmTPlM
         9kJtbkhjo4g543XbVppBclys+YyZaQL82dhun0GaMvXXCEP3KFsBo8WBc5D4FuBzvF87
         GGiQ==
X-Gm-Message-State: AB4q+uGi3VcIk31Oj5Th/bQIJwaWiQC/iQ7ki+s8jpvMFt5+QSqudGNY
	t9xffKYfEY3nkkQYnMRduPz6iTE6fXLRC6a09E7lsvIjMcw6BuK5zhFSBBzoODtyfgHapsFFLdp
	xLDLdQyc=
X-Gm-Gg: AZFdTZeyHfAjNoJvpJ19Kv3ysxD45rY5e28ySIdq1eJE9Nh5E3qjpTi41rBF63YUhBz
	Ka9gJxpiyLs9fVXFaIIysKP6WKu82sLL0mKH5BDUHyDBXLnvUoxNI7DjrDG3Nrkk3hfzM6tOgmY
	A+Rf+/54ihakxL7x44fgTkwkQF10distVDP1kcm2cHSmtLgYqrTvkMigLNaUauXCV6WBb091nDd
	yWZmbIETCPntArJglI4n8G9zGQNHQfG51sd8bD34Uj8v4jdJbgWbJNzVL5zhPQkbrYmVYrDQFg+
	eK8C9/2c2CBELpGuDy5w1yzROsR8edTPKC2TX2aJtVL2UXHKjAsxgFuGxW427KpBULE6dUW61N5
	Z1BJttSpnc37u5TbeoRl83DkIaYzSA78ZvAUY6+NXSUK78XPviL0UC0nl083Ls1vB46OloaZOaJ
	KZ6+KYbHVvw6H82JjKvVs38CIE2g1feicNmLTwUyRu8onKWJvNHmJe4mrhQAtVYK0dfxRWOu1eZ
	2dK5LMh4wIah3EhkJOtbTccTpZ8E4VkuGu7pIm9T2KK/yfx09b7ZAJdJ64yplrtM6eDi5bi+Q++
	iz3wzH3NPAwb3SMGO2gnr5AP6PqN5F4X4ULsQkoVxAMd+1S/S+a2MIOL7P8l96g29A==
X-Received: by 2002:a05:6000:4710:b0:4a7:ed95:7c95 with SMTP id ffacd0b85a97d-4d1eb7d82d2mr29232321f8f.51.1796737292472;
        Tue, 08 Dec 2026 05:41:32 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:c938:714f:97dd:e93e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm32813753f8f.53.2026.12.08.05.41.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:41:32 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v3 4/4] l2test: Add -k to open several enhanced credit based channels
Date: Tue,  8 Dec 2026 14:41:24 +0100
Message-ID: <20261208134124.2073685-5-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208134124.2073685-1-simon.mikuda@streamunlimited.com>
References: <20261208134124.2073685-1-simon.mikuda@streamunlimited.com>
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

With -k num, l2test connects num channels in one
L2CAP_ECRED_CONN_REQ, or accepts num channels on one listener. The
first ones are connected with deferred setup, so the kernel puts them
into the request of the last one. The mode runs on the last channel and
the others stay open while it does.

Separate l2test processes cannot do this: the kernel only bundles the
deferred channels of one process.

    l2test -n -X ext-flowctl -V le_public -P 0x80 -k 2 <bdaddr>

Assisted-by: Claude:claude-opus-5-5
---
 tools/l2test.c | 104 +++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 92 insertions(+), 12 deletions(-)

diff --git a/tools/l2test.c b/tools/l2test.c
index 99f852734..2e08cfcbc 100644
--- a/tools/l2test.c
+++ b/tools/l2test.c
@@ -121,6 +121,13 @@ static int reliable = 0;
 static int timestamp = 0;
 static int defer_setup = 0;
 static bool stdin_frames;
+
+/* An enhanced credit based connection request carries up to 5 channels */
+#define MAX_CHANS 5
+static int num_chans = 1;
+/* The other channels of the group the mode runs on, closed with it */
+static int group_sk[MAX_CHANS - 1];
+static int group_len;
 static int priority = -1;
 static int rcvbuf = 0;
 static int32_t phy = -1;
@@ -530,7 +537,13 @@ static int print_info(int sk, struct l2cap_options *opts)
 	return 0;
 }
 
-static int do_connect(char *svr)
+static void close_group(void)
+{
+	while (group_len > 0)
+		close(group_sk[--group_len]);
+}
+
+static int connect_chan(char *svr, bool defer)
 {
 	struct sockaddr_l2 addr;
 	struct l2cap_options opts;
@@ -655,12 +668,29 @@ static int do_connect(char *svr)
 	else
 		goto error;
 
-	if (connect(sk, (struct sockaddr *) &addr, sizeof(addr)) < 0 ) {
+	if (defer) {
+		opt = 1;
+		if (setsockopt(sk, SOL_BLUETOOTH, BT_DEFER_SETUP, &opt,
+							sizeof(opt)) < 0) {
+			syslog(LOG_ERR, "Can't enable deferred setup: %s (%d)",
+							strerror(errno), errno);
+			goto error;
+		}
+
+		/* Or connect() waits for a request that is not sent yet */
+		fcntl(sk, F_SETFL, fcntl(sk, F_GETFL) | O_NONBLOCK);
+	}
+
+	if (connect(sk, (struct sockaddr *) &addr, sizeof(addr)) < 0 &&
+				!(defer && errno == EINPROGRESS)) {
 		syslog(LOG_ERR, "Can't connect: %s (%d)",
 							strerror(errno), errno);
 		goto error;
 	}
 
+	if (defer)
+		return sk;
+
 	/* Get current options */
 	if (getopts(sk, &opts, true) < 0) {
 		syslog(LOG_ERR, "Can't get L2CAP options: %s (%d)",
@@ -681,6 +711,31 @@ error:
 	return -1;
 }
 
+/* All but the last of -k channels are deferred: the kernel puts them into the
+ * connection request of the last one (enhanced credit based mode), and they
+ * stay open while its mode runs.
+ */
+static int do_connect(char *svr)
+{
+	int sk;
+
+	while (group_len < num_chans - 1) {
+		sk = connect_chan(svr, true);
+		if (sk < 0) {
+			close_group();
+			return -1;
+		}
+
+		group_sk[group_len++] = sk;
+	}
+
+	sk = connect_chan(svr, false);
+	if (sk < 0)
+		close_group();
+
+	return sk;
+}
+
 static void do_listen(void (*handler)(int sk))
 {
 	struct sockaddr_l2 addr;
@@ -807,9 +862,17 @@ static void do_listen(void (*handler)(int sk))
 							strerror(errno), errno);
 			goto error;
 		}
+
+		/* The first -k channels stay open, the mode runs on the last */
+		if (group_len < num_chans - 1) {
+			group_sk[group_len++] = nsk;
+			continue;
+		}
+
 		if (fork()) {
-			/* Parent */
+			/* Parent: the child has the group now */
 			close(nsk);
+			close_group();
 			continue;
 		}
 		/* Child */
@@ -873,9 +936,9 @@ static void do_listen(void (*handler)(int sk))
 			}
 		}
 
-		/* Handle deferred setup */
+		/* Handle deferred setup, of each channel of a -k group */
 		if (defer_setup) {
-			int len;
+			int len, i;
 
 			syslog(LOG_INFO, "Waiting for %d seconds",
 							abs(defer_setup) - 1);
@@ -886,12 +949,17 @@ static void do_listen(void (*handler)(int sk))
 				goto error;
 			}
 
-			len = read(nsk, buf, buffer_size);
-			if (len < 0)
-				syslog(LOG_ERR, "Initial read error: %s (%d)",
-							strerror(errno), errno);
-			else
-				syslog(LOG_INFO, "Initial bytes %d", len);
+			for (i = 0; i <= group_len; i++) {
+				len = read(i < group_len ? group_sk[i] : nsk,
+							buf, buffer_size);
+				if (len < 0)
+					syslog(LOG_ERR,
+						"Initial read error: %s (%d)",
+						strerror(errno), errno);
+				else
+					syslog(LOG_INFO, "Initial bytes %d",
+									len);
+			}
 		}
 
 		handler(nsk);
@@ -1229,6 +1297,7 @@ static void reconnect_mode(char *svr)
 	while (1) {
 		int sk = do_connect(svr);
 		close(sk);
+		close_group();
 	}
 }
 
@@ -1493,6 +1562,8 @@ static void usage(void)
 		"\t[-I imtu] [-O omtu]\n"
 		"\t[-j] send -N frames for each line on stdin (or as many as\n"
 		"\t   the line says)\n"
+		"\t[-k num] num channels (ext-flowctl): connected in one\n"
+		"\t   request, or accepted; the mode runs on the last one\n"
 		"\t[-L seconds] enable SO_LINGER\n"
 		"\t[-W seconds] enable deferred setup\n"
 		"\t   0: don't enable (default)\n"
@@ -1531,7 +1602,7 @@ int main(int argc, char *argv[])
 
 	bacpy(&bdaddr, BDADDR_ANY);
 
-	while ((opt = getopt(argc, argv, "a:b:cde:f:g:i:jmnpqrstuwxyz"
+	while ((opt = getopt(argc, argv, "a:b:cde:f:g:i:jk:mnpqrstuwxyz"
 		"AB:C:D:EF:GH:I:J:K:L:MN:O:P:Q:RSTUV:W:X:Y:Z:")) != EOF) {
 		switch (opt) {
 		case 'r':
@@ -1606,6 +1677,15 @@ int main(int argc, char *argv[])
 			stdin_frames = true;
 			break;
 
+		case 'k':
+			num_chans = atoi(optarg);
+			if (num_chans < 1 || num_chans > MAX_CHANS) {
+				fprintf(stderr, "-k takes 1 to %d channels\n",
+								MAX_CHANS);
+				exit(1);
+			}
+			break;
+
 		case 'i':
 			if (!strncasecmp(optarg, "hci", 3))
 				hci_devba(atoi(optarg + 3), &bdaddr);
-- 
2.43.0

