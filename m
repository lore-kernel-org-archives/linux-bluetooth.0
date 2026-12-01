Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154775;
	b=4jAc2JxM1twboeXBv0cTbZxcylMqrvv2uH9HTnITkk7ld9Lf9rDQ/IGLkviZnD5m9V80
	 FUzJcWXr/1Jjj3Ot+jVywpjnnITOrI+OkwyNKdNo8tT72mPm/s01xKNY5cbK+EU/6JVhH
	 hHXf3Fz8ptT2E0Bv8Q0M9TGpzhByaguALyn1hg1ouyzVbrbq4gnP2v7SBFtCtyL3WYQ6b
	 +bvko0+sDUWL/CrPYvRH4Xhub/7Kvo+iUsZkkHCrO/NUIHkwDY3UdHMsXMheRpyviZbJs
	 W9T9oyWR+KdGXx3rXOo9Xnd0mtZjxJ4GmV7xn+NmuR9kE2MPV/1n2Gy6maz21Dt0YJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lM+TRhbaJtFPyJSrRw5lerxN5IU4Fm/MsLfjKKI7bBY=;
	b=tlkG7K9Bt7oPCzYeY03Kod573kBfGl6SkTDrN08Tp+NHOyKE6Wq/sygT/idgi25gxCHB
	 KtgygQFxnVJPtTdnkedcT49mtF1HmQZrsz5ROqnVJwHGsBd7j4FmCU/5qkfTR/sRDyYrn
	 1hjSawXjb+XEMwV+2bkhDUBFiotOHenhxRK1TxYZABn3L0u7Fo142L1rD4q2ZsWQXlNba
	 Edngs/5K2x14ZMl1BqImq1Tx2NA2MAj0NbsqTuiUimzRcc/kXaTKGAr9nLe9nknUYnzSt
	 IJBhQGrGyzMrtn6YmAvg9WlQ9zgd24G2jUwkV3YJ1EFfExplw4SHPojJv8/GBubjKug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=0Rs4eAG9;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53700606A330
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 19:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53700606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=0Rs4eAG9
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492690dd5daso9471352f8f.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 11:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796154774; x=1796759574; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lM+TRhbaJtFPyJSrRw5lerxN5IU4Fm/MsLfjKKI7bBY=;
        b=0Rs4eAG9DxfBSuin6G5yFQtRwF+KXk3ZciOIK0C9ud0Q8aXUxkoXf86GaatOzF4h9h
         NHNcmXg2kIUi8814ZQGPbttz+7cymrGMoesnY+hbcqAUwLdYqHqyqg0boK/YFtL6hnlB
         SqGx/tUAw/s0e44bbq2PPID9c9YOPTEYH/qyg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154774; x=1796759574;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lM+TRhbaJtFPyJSrRw5lerxN5IU4Fm/MsLfjKKI7bBY=;
        b=GP5XxdJ0Ai+lTy4RcnqWHKi7Vj7BgyxaBaZIgAj1XlNasMWlkxBWqM5MTt6rcmL2NM
         uDgcazPtDrpCSFRBM0RKTwtRtMar5tVP8g5b0+FuWNdPiB6Y65p2prDa8wWeySmPFLc9
         Unoa1wL7iLg5SJxlJWlDmXwkdesfrW2Q0yBvbmwRohrdLaelnak9ukGOsyIX/Cnvt7w9
         Y8S/cBAy7iiesbLRby+DWM5eMPVslxe5pwd+/Xtm7qI/XiVXybQzGgE6S/ki7vrJj/EC
         ZTPHD8gxTtAcydHULDYeQ5wGs6o7kNtuBMWrMfSTxNmALquFQFVR0ruiGPiJabKqyDbb
         9B3g==
X-Gm-Message-State: APuU4Z/5CrfHa0oqb/VlHqrhpwJPod/DyYnpLPiM5LhzJq0/yOE1OUxe
	eqlLnWattlnEw3X5ydxZu4/ZgLAlz981BEA2n/mBbSBK5ShfDvnavCnSgJBtUNO1BPKnCYyfsS0
	XRYwC
X-Gm-Gg: AZFdTZfYMsh+TCE5SnkDGg7RxrJ0r5Mpap5ltA9DXkDPDIjwdwGsRr7D89yMo3krtwy
	7vem8CPB7r0HXrjFfREveCNA48Z61m28LJd4ywYg3zIPyNkezBkloEqjCa2KXVltapkAAc3Yhpg
	G1MlyooofkuDbzRmBZ4IUbk7bZlgQMInSxadK9OmnWMoV2irgKpCRdsDWqaPVQMr6kQurDjc0Wx
	gUyup1BrNFu+3oFJnu60n+Ovf8Cwg1VKmPAHxcWZc+wg2J8ueezLvKL+EoORn8gVygl7JMy5FCg
	yw+xDibQ3b0ybURK1Ku/VRCFPXbE/AD+wC9xn7sbDw6pNm7KB01RAxMdGlp5IZrI+i/nhqTr7AO
	yQZMex58UeQfC19YJkZ7fANPvmvXRdoVn2bxN9cJvWGzugZ1QJlSkj8eWxxqhtfiX/GaL+NyHc8
	/YVSwu5elUsw2hbqDKr5cEImJDU9NRUCKeAEZoKqSZVLXV2elircvKsmXCSBBL+4Bb0vFeWZzjV
	80gpd6V9mrZhe1tJoO3vKMroP8SWzPTDkQaCK5vngX8RGywulVOFJFhAk39lqSmA7hOan5GpkLQ
	/Z8nA0PWGfiLN0sjL9xgtf7NL/YMthrY5MKDlLQwBzCQN4bAAmQgQ6KuWDZdLN5Ahg==
X-Received: by 2002:adf:e744:0:b0:4aa:2afc:e63c with SMTP id ffacd0b85a97d-4abb400a6bbmr60588554f8f.38.1796154773698;
        Tue, 01 Dec 2026 11:52:53 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:ee93:d613:741b:a9ba])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ad6403fdbbsm61239692f8f.15.2026.12.01.11.52.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:52:53 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v2 3/3] l2test: Add -k to open several enhanced credit based channels
Date: Tue,  1 Dec 2026 20:52:06 +0100
Message-ID: <20261201195206.3563930-4-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201195206.3563930-1-simon.mikuda@streamunlimited.com>
References: <20261201195206.3563930-1-simon.mikuda@streamunlimited.com>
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
 tools/l2test.c | 83 +++++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 79 insertions(+), 4 deletions(-)

diff --git a/tools/l2test.c b/tools/l2test.c
index 2738f4bb2..e44b4d68a 100644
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
@@ -1222,6 +1285,7 @@ static void reconnect_mode(char *svr)
 	while (1) {
 		int sk = do_connect(svr);
 		close(sk);
+		close_group();
 	}
 }
 
@@ -1486,6 +1550,8 @@ static void usage(void)
 		"\t[-I imtu] [-O omtu]\n"
 		"\t[-j] send -N frames for each line on stdin (or as many as\n"
 		"\t   the line says)\n"
+		"\t[-k num] num channels (ext-flowctl): connected in one\n"
+		"\t   request, or accepted; the mode runs on the last one\n"
 		"\t[-L seconds] enable SO_LINGER\n"
 		"\t[-W seconds] enable deferred setup\n"
 		"\t   0: don't enable (default)\n"
@@ -1524,7 +1590,7 @@ int main(int argc, char *argv[])
 
 	bacpy(&bdaddr, BDADDR_ANY);
 
-	while ((opt = getopt(argc, argv, "a:b:cde:f:g:i:jmnpqrstuwxyz"
+	while ((opt = getopt(argc, argv, "a:b:cde:f:g:i:jk:mnpqrstuwxyz"
 		"AB:C:D:EF:GH:I:J:K:L:MN:O:P:Q:RSTUV:W:X:Y:Z:")) != EOF) {
 		switch (opt) {
 		case 'r':
@@ -1599,6 +1665,15 @@ int main(int argc, char *argv[])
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

