Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154775;
	b=ynvC5TIi6j10WfoCUlBJ0zdCjQVAaTfHoDXdXa2gLHnpzl3z3x796il73htz9IKArd55
	 /vPhaCXSzek5zJuTLZRPOqUh+eJqmzSuH8qQeoyIKDz/p8ZFN8G7XMftApM7VgX6hOnTQ
	 itqGG9y4AeKF4qfSwzsckesU/nLAWK3jDWP3ADrhP97mXuvBQb5/aTZcavDJDoSq5gSN+
	 /kp6GhzJ/hZdky8LAvtlFXZcdmY1AQAcLZK16Lm472co42JoTh/+wXiRSTjndk4hHG+Cm
	 XzHtpLPdVaeaFCVCnu+AjiNL1+RHmVf2S0tk7hDxy04ARJrfPPkftpZ87LHPELTWxog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EK5JmhQviKxpVih+FqQdY1CHqDC+P8HMHyhFN7P1A4A=;
	b=sTbEAy2GmwXvIY/wYfNG3Oj1DtZrUTyQ+9kJOpYeT3V5fuvNKsknwBoGDk3TGhamComG
	 T8H7rxTxM/APqtDHO5TeswxHLGD+6vaD1t/dyKDhiu5EMYkqMfHFjsj32WAj4zlzN9/ha
	 xFpiDbM03nGXj0at64EP9I/B9hqo6doFUWxqZai+N3LAZEoyYXG/FVLksDR7thxNskEHn
	 dUcZ9lUssKBMnUotMw355CuG26ffLdhYe5I1A+xU0EV1rvrYG6o7QDCsOWLvWwSG+yQVh
	 gns/TtQFoSEpAe93rdZqw/aq/8CkdxJvzcB4T/eFkhqxB1Rer9/rVT/pyltWFfm5MDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b="mPi/rgBy";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF85606A322
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 19:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABF85606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=mPi/rgBy
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso7259515e9.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 11:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796154773; x=1796759573; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EK5JmhQviKxpVih+FqQdY1CHqDC+P8HMHyhFN7P1A4A=;
        b=mPi/rgByP5afn27gOUqE4AfVQshJVVOdHAo53JHmN4u6ATh5RpkiM+kcChaUcaLh9Q
         PdVekkD3vQu0204miCADMljGR/xuvj5u3yWsVKzms+mcaD6WctxO9B5pCV+HRHRAKEW/
         urZFljT8myuYcTa814KDiewerhzaEhgO4HyOY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154773; x=1796759573;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EK5JmhQviKxpVih+FqQdY1CHqDC+P8HMHyhFN7P1A4A=;
        b=oIW8nCx4QxJ1d12He+0vAWUxekWOOzbJoGiBUv4QtM27u5GmxAFbi2El/HKsMX0DbS
         95Ya4Ixwon5RvGxMo8pLFMs7EWD2B80d0q/y+6USq3nxOs1ByYAL1/zkGW2Tab+LiMwQ
         DE2mZLv9pSeqRrrlfJ3WeoC1UQ42ZiPAILdc5T1/BJT3xBU4yrwHho4qVeChTNZyxiwb
         ALUm9cY0leqZ8OZSxn/OzXgcA5Nzgj9SGFI1+y6cCFMqwWTAJIk+aV+4OJ4FjIdcfnc2
         RBR5l5wqZF/zeSFOw0UtGmAb8dmwlHxFgatuHQSNYNHcIk8tohYnIMG9n3ljpmZFY7aP
         DFhg==
X-Gm-Message-State: APuU4Z+f5RXphIJAnOsYM33xEZFgu8ZlhcpcwwBgycpm482ZQsi3CQ7E
	O1pxGnfYaGA2OPrnGgvOXbXyNA8Jl6NI0iEHf1phAH0hhCKBg+Vez+4HfWjlbcOR/eOTjwkxp5p
	NluVv
X-Gm-Gg: AZFdTZedq09ngbd4+s1Bols3jR5N3SwtTQSIzgBCvBvtBN/tliFS4hPUCSc/uOdreea
	2Tkw2pS0JkQQ3chGerVPemshw5TWd5WTeg19s6/u/Wbmgr6kyBYi66ITK4Etgn8z4axHLSVqB9S
	eJYxzWXdbPqUlsWBU8LvShi6Cqlg2Mx01IhBpVN7JfSAsYuxlnftVDjOBaDoJtFvkbxNN8+3V55
	Om4fbIe30FdfMMv1+T72Hv+wdjyxFXpwYOnh8px9oT7WF2BNp14dw48m/E/7kwAHOPUwMgiF7ns
	mNRQJTl+JG4ERgFiiBwmqRasCIwkxfiq1bAZ4JV3HCAmscXr2omH1nJLpFD9pnQepcs0ps32EAR
	sVmUImQODngYZH57Zfn6ibipv2JCAMJdB1omqfMZJeizo+lFrtl6ZlglxIAaExJX7Ru2E/5wi5H
	CyyXgcUZFLifIIcUbLk7khlqi34syLgf8xuFW8wmQ60sj/h/17JZB8X5KMN4AzjhyyyUgarAoNO
	sg8ZrEgmZ8o2ag68iiA/aRBxNiqjjQSbE87Yq6wLdJztHkVxtqyZdyDaVb5fY8hF1h2PAJmX+JU
	8P1KsKNlrdFJIWYumfPUsATIz8j5dIizTqErRy5Wm3eerxJNLocD+uqL/ZZaaEMruA==
X-Received: by 2002:a05:600c:4fc1:b0:4bb:53e4:a7cc with SMTP id 5b1f17b1804b1-4bb88820741mr817475935e9.30.1796154773211;
        Tue, 01 Dec 2026 11:52:53 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:ee93:d613:741b:a9ba])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ad6403fdbbsm61239692f8f.15.2026.12.01.11.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:52:52 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v2 2/3] l2test: Add -j to send a burst for each line on stdin
Date: Tue,  1 Dec 2026 20:52:05 +0100
Message-ID: <20261201195206.3563930-3-simon.mikuda@streamunlimited.com>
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

With -j, a sending mode waits for a line on stdin before each burst
and sends as many frames as the line says, or -N's when it has no
number. A tester can then ask for data when it is ready for it, for
example after it reconfigured the channel:

    echo 2 | l2test -w -X ext-flowctl -V le_public -j

Assisted-by: Claude:claude-opus-5-5
---
 tools/l2test.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/tools/l2test.c b/tools/l2test.c
index ff89bd838..2738f4bb2 100644
--- a/tools/l2test.c
+++ b/tools/l2test.c
@@ -120,6 +120,7 @@ static int linger = 0;
 static int reliable = 0;
 static int timestamp = 0;
 static int defer_setup = 0;
+static bool stdin_frames;
 static int priority = -1;
 static int rcvbuf = 0;
 static int32_t phy = -1;
@@ -1090,7 +1091,7 @@ static void do_send(int sk)
 	/* Without -b each frame is as large as the channel's MTU */
 	bool follow_mtu = data_size < 0;
 	uint32_t seq;
-	int i, fd, len, buflen, size, sent;
+	int i, fd, len, buflen, size, sent, burst;
 
 	syslog(LOG_INFO, "Sending ...");
 
@@ -1132,6 +1133,19 @@ static void do_send(int sk)
 		usleep(send_delay);
 
 	seq = seq_start;
+	burst = num_frames;
+
+next_burst:
+	/* With -j, a burst for each line: its number of frames, -N's without */
+	if (stdin_frames) {
+		char line[16];
+
+		if (!fgets(line, sizeof(line), stdin))
+			return;
+
+		num_frames = atoi(line) > 0 ? atoi(line) : burst;
+	}
+
 	while ((num_frames == -1) || (num_frames-- > 0)) {
 		if (follow_mtu)
 			data_size = omtu = current_omtu(sk);
@@ -1161,6 +1175,9 @@ static void do_send(int sk)
 						!(seq % (count + seq_start)))
 			usleep(send_delay);
 	}
+
+	if (stdin_frames)
+		goto next_burst;
 }
 
 static void send_mode(int sk)
@@ -1467,6 +1484,8 @@ static void usage(void)
 	printf("Options:\n"
 		"\t[-b bytes] [-i device] [-P psm] [-J cid]\n"
 		"\t[-I imtu] [-O omtu]\n"
+		"\t[-j] send -N frames for each line on stdin (or as many as\n"
+		"\t   the line says)\n"
 		"\t[-L seconds] enable SO_LINGER\n"
 		"\t[-W seconds] enable deferred setup\n"
 		"\t   0: don't enable (default)\n"
@@ -1505,7 +1524,7 @@ int main(int argc, char *argv[])
 
 	bacpy(&bdaddr, BDADDR_ANY);
 
-	while ((opt = getopt(argc, argv, "a:b:cde:f:g:i:mnpqrstuwxyz"
+	while ((opt = getopt(argc, argv, "a:b:cde:f:g:i:jmnpqrstuwxyz"
 		"AB:C:D:EF:GH:I:J:K:L:MN:O:P:Q:RSTUV:W:X:Y:Z:")) != EOF) {
 		switch (opt) {
 		case 'r':
@@ -1576,6 +1595,10 @@ int main(int argc, char *argv[])
 			data_size = atoi(optarg);
 			break;
 
+		case 'j':
+			stdin_frames = true;
+			break;
+
 		case 'i':
 			if (!strncasecmp(optarg, "hci", 3))
 				hci_devba(atoi(optarg + 3), &bdaddr);
-- 
2.43.0

